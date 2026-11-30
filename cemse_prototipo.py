"""CEMSE: prototipo local Tkinter + MariaDB, en un solo archivo.
Primera cuenta: py cemse_prototipo.py --crear-admin
Uso habitual: py cemse_prototipo.py
Usa PyMySQL, las once tablas existentes y contraseñas PBKDF2.
No crea datos de ejemplo. No es una arquitectura de seguridad de producción.
"""

from collections import OrderedDict, Counter
from contextlib import contextmanager
from hmac import compare_digest
from hashlib import pbkdf2_hmac
from secrets import token_bytes
from os import environ
from getpass import getpass
import sys
from datetime import date, datetime
from pathlib import Path
from urllib.parse import urlparse
import tkinter as tk
from tkinter import ttk, messagebox, filedialog
import csv
import base64
import re

ROOT = Path(__file__).resolve().parent

# CATÁLOGO DE LAS OCHO TABLAS
# campo: (etiqueta, tipo, longitud, requerido, lista de opciones / nombre tabla FK)
def F(label, kind='text', max_len=None, required=False, extra=None):
    return dict(label=label, type=kind, max_len=max_len, required=required, extra=extra)

SCHEMAS = OrderedDict([
    ('instituciones', dict(title='Instituciones', singular='Institución', icon='building-2', pk='id_institucion', subtitle='Centros de formación vinculados con los pasantes.', fields=OrderedDict([
        ('nombre', F('Nombre de la institución', 'name', 150, True)),
        ('sigla', F('Sigla', 'text', 30)),
    ]))),
    ('encargados', dict(title='Encargados', singular='Encargado', icon='user-round-check', pk='id_encargado', subtitle='Personas responsables de supervisar los talleres.', fields=OrderedDict([
        ('nombres', F('Nombres', 'name', 80, True)),
        ('apellido_paterno', F('Apellido paterno', 'name', 60, True)),
        ('apellido_materno', F('Apellido materno', 'name', 60)),
        ('ci', F('Carnet de identidad (CI)', 'ci', 20, True)),
        ('cargo', F('Cargo', 'text', 80)),
        ('telefono', F('Teléfono', 'phone', 20)),
        ('correo', F('Correo electrónico', 'email', 120)),
    ]))),
    ('pasantes', dict(title='Pasantes', singular='Pasante', icon='graduation-cap', pk='id_pasante', subtitle='Personal de apoyo asignado a las sesiones.', fields=OrderedDict([
        ('nombres', F('Nombres', 'name', 80, True)),
        ('apellido_paterno', F('Apellido paterno', 'name', 60, True)),
        ('apellido_materno', F('Apellido materno', 'name', 60)),
        ('ci', F('Carnet de identidad (CI)', 'ci', 20, True)),
        ('id_institucion', F('Institución de procedencia', 'fk', None, True, 'instituciones')),
        ('telefono', F('Teléfono', 'phone', 20)),
        ('fecha_inicio', F('Fecha de inicio', 'date', None, True)),
        ('fecha_fin', F('Fecha de finalización', 'date')),
        ('estado', F('Estado del pasante', 'enum', None, True, ['ACTIVO', 'FINALIZADO', 'RETIRADO'])),
    ]))),
    ('participantes', dict(title='Participantes', singular='Participante', icon='users-round', pk='id_participante', subtitle='Personas registradas para los talleres.', fields=OrderedDict([
        ('nombres', F('Nombres', 'name', 80, True)),
        ('apellido_paterno', F('Apellido paterno', 'name', 60, True)),
        ('apellido_materno', F('Apellido materno', 'name', 60)),
        ('ci', F('Carnet de identidad (CI)', 'ci', 20, True)),
        ('telefono', F('Teléfono', 'phone', 20)),
        ('estado', F('Estado del participante', 'enum', None, True, ['ACTIVO', 'INACTIVO'])),
    ]))),
    ('talleres', dict(title='Talleres', singular='Taller', icon='book-open-check', pk='id_taller', subtitle='Actividades de formación coordinadas por el CEMSE.', fields=OrderedDict([
        ('nombre', F('Nombre del taller', 'text', 120, True)),
        ('descripcion', F('Descripción', 'textarea', 2000)),
        ('id_encargado', F('Encargado del taller', 'fk', None, True, 'encargados')),
        ('fecha_inicio', F('Fecha de inicio', 'date', None, True)),
        ('fecha_fin', F('Fecha de finalización', 'date', None, True)),
        ('cupo_maximo', F('Cupo máximo', 'integer')),
        ('estado', F('Estado del taller', 'enum', None, True, ['PLANIFICADO', 'ACTIVO', 'FINALIZADO', 'CANCELADO'])),
    ]))),
    ('sesiones', dict(title='Sesiones', singular='Sesión', icon='calendar-days', pk='id_sesion', subtitle='Clases con horario, modalidad y pasante asignado.', fields=OrderedDict([
        ('id_taller', F('Taller', 'fk', None, True, 'talleres')),
        ('id_pasante', F('Pasante responsable', 'fk', None, True, 'pasantes')),
        ('fecha', F('Fecha de la sesión', 'date', None, True)),
        ('hora_inicio', F('Hora de inicio', 'time', None, True)),
        ('hora_fin', F('Hora de finalización', 'time', None, True)),
        ('modalidad', F('Modalidad', 'enum', None, True, ['PRESENCIAL', 'VIRTUAL', 'HIBRIDA'])),
        ('lugar', F('Lugar o aula', 'text', 150)),
        ('enlace_virtual', F('Enlace de reunión (https://...)', 'url', 255)),
        ('estado', F('Estado de la sesión', 'enum', None, True, ['PROGRAMADA', 'REALIZADA', 'CANCELADA'])),
    ]))),
    ('inscripciones', dict(title='Inscripciones', singular='Inscripción', icon='notebook-tabs', pk='id_inscripcion', subtitle='Vínculos entre participantes y talleres.', fields=OrderedDict([
        ('id_participante', F('Participante', 'fk', None, True, 'participantes')),
        ('id_taller', F('Taller', 'fk', None, True, 'talleres')),
        ('estado', F('Estado de inscripción', 'enum', None, True, ['INSCRITO', 'CANCELADO', 'FINALIZADO'])),
    ]))),
    ('asistencias', dict(title='Asistencias', singular='Asistencia', icon='clipboard-check', pk='id_asistencia', subtitle='Entrada, salida y verificación por cada sesión.', fields=OrderedDict([
        ('id_inscripcion', F('Inscripción', 'fk', None, True, 'inscripciones')),
        ('id_sesion', F('Sesión', 'fk', None, True, 'sesiones')),
        ('hora_entrada', F('Hora de entrada', 'datetime')),
        ('hora_salida', F('Hora de salida', 'datetime')),
        ('estado', F('Estado de asistencia', 'enum', None, True, ['PENDIENTE', 'PRESENTE', 'AUSENTE', 'OBSERVADO'])),
        ('observaciones', F('Observaciones', 'textarea', 255)),
    ]))),
])

DEFAULTS = dict(pasantes='ACTIVO', participantes='ACTIVO', talleres='PLANIFICADO',
                sesiones='PROGRAMADA', inscripciones='INSCRITO', asistencias='PENDIENTE')

FKS = {table: {k: v['extra'] for k, v in s['fields'].items() if v['type'] == 'fk'}
       for table, s in SCHEMAS.items()}

def label_row(table, row):
    """Texto legible para combos y tablas."""
    if table in ('encargados', 'participantes', 'pasantes'):
        return ' '.join(str(row[k]).strip() for k in ('nombres','apellido_paterno','apellido_materno') if row.get(k) and str(row[k]).strip())
    if table in ('instituciones', 'talleres'):
        return str(row.get('nombre') or '')
    if table == 'sesiones':
        return f"Sesión · {row.get('fecha', '')}"
    if table == 'inscripciones':
        return "Inscripción"
    return "Asistencia"

def opciones_sin_ids(opciones):
    """Mantiene las claves internas y evita colisiones de etiquetas visibles.
    Los ordinales distinguen opciones iguales; no representan claves de la BD.
    """
    opciones=list(opciones)
    totales=Counter(texto for _,texto in opciones)
    usados=set(texto for _,texto in opciones)
    salida=[]
    vistos=Counter()
    for clave,texto in opciones:
        if totales[texto]>1:
            vistos[texto]+=1
            etiqueta=f'{texto} (opción {vistos[texto]})'
            while etiqueta in usados:
                vistos[texto]+=1
                etiqueta=f'{texto} (opción {vistos[texto]})'
            usados.add(etiqueta)
        else:
            etiqueta=texto
        salida.append((clave,etiqueta))
    return salida


def hora_corta(valor):
    partes=str(valor).split(':')
    try: return f'{int(partes[0]):02d}:{int(partes[1]):02d}'
    except (IndexError,ValueError): return str(valor or '')


def etiqueta_sesion(fila):
    return ' · '.join(str(v) for v in (fila.get('taller'),fila.get('fecha'),
        hora_corta(fila.get('hora_inicio'))+'–'+hora_corta(fila.get('hora_fin')),
        fila.get('modalidad'),fila.get('lugar'),fila.get('pasante')) if v)


def etiqueta_referencia(tabla, fila):
    nombre=label_row(tabla,fila)
    if tabla in ('encargados','pasantes','participantes'):
        return nombre or 'Persona sin nombre'
    if tabla=='instituciones':
        return nombre + (f" ({fila['sigla']})" if fila.get('sigla') else '')
    if tabla=='talleres':
        fechas=' – '.join(str(fila[k]) for k in ('fecha_inicio','fecha_fin') if fila.get(k))
        return nombre+(' · '+fechas if fechas else '')
    return nombre


# VALIDACIONES DE FORMULARIOS


def texto_nombre(valor, etiqueta, largo=80):
    valor = ' '.join(valor.strip().split())
    if not valor or len(valor) < 2 or len(valor) > largo:
        raise ValueError(f'{etiqueta}: escribe entre 2 y {largo} caracteres.')
    if not all(letra.isalpha() or letra in " -'’" for letra in valor):
        raise ValueError(f'{etiqueta}: solo se permiten letras, espacios, guiones y apóstrofes.')
    if not any(letra.isalpha() for letra in valor):
        raise ValueError(f'{etiqueta}: introduce un nombre válido.')
    return valor


def validar_campo(campo, definicion, original):
    nombre = definicion['label']
    tipo = definicion['type']
    maximo = definicion.get('max_len')
    requerido = definicion.get('required', False)
    valor = original.strip() if isinstance(original, str) else original
    if valor is None or valor == '':
        if requerido: raise ValueError(f'{nombre}: este campo es obligatorio.')
        return None
    if tipo == 'fk':
        try: n = int(valor)
        except (ValueError, TypeError): raise ValueError(f'{nombre}: selecciona un registro.')
        if n < 1: raise ValueError(f'{nombre}: selecciona un registro.')
        return n
    if tipo == 'enum':
        if valor not in definicion['extra']:
            raise ValueError(f'{nombre}: elige una de las opciones disponibles.')
        return valor
    if tipo == 'name': return texto_nombre(valor, nombre, maximo or 80)
    if maximo and len(valor) > maximo:
        raise ValueError(f'{nombre}: máximo {maximo} caracteres.')
    if tipo == 'ci':
        valor = valor.upper().replace(' ', '')
        if not re.fullmatch(r'[A-Z0-9-]{4,20}', valor) or not any(c.isdigit() for c in valor):
            raise ValueError(f'{nombre}: utiliza 4 a 20 caracteres (números, letras o guiones).')
        return valor
    if tipo == 'phone':
        if not re.fullmatch(r'\+?[0-9\s\-]{6,20}', valor) or sum(c.isdigit() for c in valor) < 6:
            raise ValueError(f'{nombre}: introduce un teléfono válido.')
        return valor
    if tipo == 'email':
        if not re.fullmatch(r'[^\s@]+@[^\s@.]+(?:\.[^\s@.]+)+', valor):
            raise ValueError(f'{nombre}: introduce un correo válido.')
        return valor
    if tipo == 'date':
        try: return datetime.strptime(valor, '%Y-%m-%d').date().isoformat()
        except ValueError: raise ValueError(f'{nombre}: usa AAAA-MM-DD (ej. 2026-12-14).')
    if tipo == 'time':
        try: return datetime.strptime(valor, '%H:%M').strftime('%H:%M:%S')
        except ValueError: raise ValueError(f'{nombre}: usa HH:MM (ej. 09:30).')
    if tipo == 'datetime':
        try: return datetime.strptime(valor, '%Y-%m-%d %H:%M:%S')
        except ValueError: raise ValueError(f'{nombre}: usa AAAA-MM-DD HH:MM:SS.')
    if tipo == 'integer':
        if not re.fullmatch(r'[0-9]{1,6}', valor) or int(valor) < 1:
            raise ValueError(f'{nombre}: introduce un número entero positivo.')
        return int(valor)
    if tipo == 'url':
        p = urlparse(valor)
        if p.scheme != 'https' or not p.hostname or '.' not in p.hostname or p.username or p.password:
            raise ValueError(f'{nombre}: se requiere una dirección https:// válida.')
        return valor
    if tipo in ('text','textarea'):
        if any(ord(c) < 32 and c not in '\n\t' for c in valor):
            raise ValueError(f'{nombre}: contiene caracteres no permitidos.')
        return valor
    return valor


def validar_registro(tabla, datos):
    if tabla not in SCHEMAS: raise ValueError('Tabla desconocida.')
    definiciones = SCHEMAS[tabla]['fields']
    limpio = {k: validar_campo(k, d, datos.get(k)) for k,d in definiciones.items()}
    if tabla in ('talleres','pasantes') and limpio.get('fecha_fin') and limpio['fecha_fin'] < limpio['fecha_inicio']:
        raise ValueError('La fecha de finalización no puede ser anterior a la de inicio.')
    if tabla == 'sesiones':
        if limpio['hora_fin'] <= limpio['hora_inicio']:
            raise ValueError('La hora de finalización debe ser posterior a la de inicio.')
        if limpio['modalidad'] == 'VIRTUAL' and not limpio['enlace_virtual']:
            raise ValueError('La sesión virtual necesita un enlace HTTPS.')
        if limpio['modalidad'] == 'PRESENCIAL' and not limpio['lugar']:
            raise ValueError('La sesión presencial necesita un lugar o aula.')
        if limpio['modalidad'] == 'HIBRIDA' and (not limpio['lugar'] or not limpio['enlace_virtual']):
            raise ValueError('La sesión híbrida necesita lugar y enlace virtual.')
    if tabla == 'asistencias':
        e, s = limpio['hora_entrada'], limpio['hora_salida']
        if s and not e: raise ValueError('No puede haber salida sin una entrada.')
        if e and s and s < e: raise ValueError('La salida no puede ser anterior a la entrada.')
        if limpio['estado'] == 'PRESENTE' and (not e or not s):
            raise ValueError('Para confirmar PRESENTE se requieren entrada y salida verificadas.')
    return limpio


def formato_fecha_hora(valor):
    if isinstance(valor, datetime): return valor.strftime('%Y-%m-%d %H:%M:%S')
    if isinstance(valor, date): return valor.isoformat()
    return '' if valor is None else str(valor)

# CONEXIÓN CON MARiADB DE XAMPP

try:
    import pymysql
    from pymysql.cursors import DictCursor
except ImportError:
    pymysql = None
    DictCursor = None


class BaseDatos:
    def __init__(self):
        self.conn = None
        self.config = None
        self.actor = None
        self._en_transaccion = False

    def conectar(self, host='127.0.0.1', puerto=3306, usuario='cemse_app', contrasena=None, base='cemse_asistencias_prototipo'):
        if contrasena is None:
            contrasena = environ.get('CEMSE_DB_PASSWORD')
        if not contrasena:
            raise RuntimeError('Falta configurar CEMSE_DB_PASSWORD en la terminal antes de iniciar el prototipo.')
        if pymysql is None:
            raise RuntimeError('Falta el conector PyMySQL. En la terminal de VS Code ejecuta una sola vez: py -m pip install pymysql')
        if self.conn:
            self.cerrar()
        self.conn = pymysql.connect(host=host, port=int(puerto), user=usuario, password=contrasena,
                                    database=base, charset='utf8mb4', cursorclass=DictCursor,
                                    connect_timeout=5, read_timeout=10, write_timeout=10,
                                    autocommit=True)
        self.config = dict(host=host, puerto=puerto, usuario=usuario, base=base)
        try:
            self.comprobar_estructura()
        except Exception:
            self.cerrar()
            raise

    def cerrar(self):
        if self.conn:
            try: self.conn.close()
            except Exception: pass
            self.conn = None
        self.actor = None

    def consulta(self, sql, valores=()):
        if self.conn is None: raise RuntimeError('No existe conexión a MariaDB.')
        if not self._en_transaccion: self.conn.ping(reconnect=True)
        with self.conn.cursor() as cur:
            cur.execute(sql, valores)
            return cur.fetchall()

    def uno(self, sql, valores=()):
        r = self.consulta(sql, valores)
        return r[0] if r else None

    def ejecutar(self, sql, valores=()):
        if not self.conn: raise RuntimeError('No existe conexión a MariaDB.')
        if not self._en_transaccion: self.conn.ping(reconnect=True)
        try:
            with self.conn.cursor() as cur:
                cur.execute(sql, valores)
                inserted = cur.lastrowid
            if not self._en_transaccion: self.conn.commit()
            return inserted
        except Exception:
            if not self._en_transaccion: self.conn.rollback()
            raise

    @contextmanager
    def transaccion(self):
        # Las operaciones relacionadas y su auditoría se guardan juntas.
        if self._en_transaccion:
            yield
            return
        if not self.conn: raise RuntimeError('No existe conexión a MariaDB.')
        self.conn.ping(reconnect=True)
        self.conn.begin()
        self._en_transaccion = True
        try:
            yield
            self.conn.commit()
        except Exception:
            self.conn.rollback()
            raise
        finally:
            self._en_transaccion = False

    def auditar(self, accion, modulo, id_registro=None, descripcion=None,
                resultado='EXITOSO', actor=None):
        a = self.actor if actor is None else actor
        a = a or {}
        correo = str(a.get('correo') or '')[:120] or None
        rol = str(a.get('rol') or '')[:30] or None
        return self.ejecutar("""INSERT INTO auditoria
            (id_usuario,correo,rol,accion,modulo,id_registro,descripcion,resultado)
            VALUES (%s,%s,%s,%s,%s,%s,%s,%s)""",
            (a.get('id_usuario'),correo,rol,accion,modulo,id_registro,
             (descripcion or '')[:255] or None,resultado))

    def auditar_fallo(self, accion, modulo, id_registro=None, descripcion='Operación no completada'):
        # No guardar excepciones SQL, datos personales de formularios ni contraseñas.
        try:
            self.auditar(accion,modulo,id_registro,descripcion,'FALLIDO')
        except Exception:
            print('No fue posible escribir el registro de auditoría.',file=sys.stderr)

    def historial_auditoria(self, texto='', rol='', accion='', fecha='', resultado=''):
        if not self.actor or self.actor.get('rol')!='administrador':
            raise ValueError('Consulta de auditoría no autorizada.')
        filtros=[]; args=[]
        if texto.strip():
            filtros.append(self._coincide_busqueda(['correo','rol','accion','modulo','descripcion']))
            args.append(texto.strip())
        for columna,valor in [('rol',rol),('accion',accion),('resultado',resultado)]:
            if valor and valor!='Todos':
                filtros.append(columna+'=%s');args.append(valor)
        if fecha.strip():
            dia=validar_campo('fecha',F('Fecha','date',None,True),fecha)
            filtros.append('DATE(fecha_creacion)=%s');args.append(dia)
        sql='SELECT * FROM auditoria'+(' WHERE '+' AND '.join(filtros) if filtros else '')
        return self.consulta(sql+' ORDER BY fecha_creacion DESC,id_auditoria DESC LIMIT 1000',tuple(args))

    def comprobar_estructura(self):
        base = self.config['base']
        r = self.consulta('''SELECT TABLE_NAME AS tabla, COLUMN_NAME AS columna
                    FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=%s''', (base,))
        presentes = {}
        for fila in r:
            presentes.setdefault(fila['tabla'], set()).add(fila['columna'])
        errores = []
        for tabla, esquema in SCHEMAS.items():
            if tabla not in presentes:
                errores.append(f'Falta la tabla {tabla}')
                continue
            faltan = set(esquema['fields']) | {esquema['pk']}
            faltan -= presentes[tabla]
            if faltan: errores.append(f'{tabla}: faltan {", ".join(sorted(faltan))}')
        adicionales = {'roles': {'id_rol','nombre'}, 'usuarios': {'id_usuario','id_rol','correo','contrasena_hash','id_encargado','id_pasante','id_participante','activo','fecha_creacion','fecha_actualizacion','observaciones'},
                      'auditoria': {'id_auditoria','id_usuario','correo','rol','accion','modulo','id_registro','descripcion','resultado','fecha_creacion'}}
        for tabla, campos in adicionales.items():
            faltan = campos - presentes.get(tabla, set())
            if faltan: errores.append(f'{tabla}: faltan {", ".join(sorted(faltan))}')
        if errores:
            raise RuntimeError('La estructura no coincide con las 11 tablas del sistema:\n' + '\n'.join(errores) +
                               '\n\nComprueba las tablas y columnas en phpMyAdmin; no se modificará tu base automáticamente.')
        # Confirma que hay una UNIQUE compuesta en ambas tablas críticas.
        indices = self.consulta('''SELECT TABLE_NAME AS tabla, INDEX_NAME AS idx, GROUP_CONCAT(COLUMN_NAME ORDER BY SEQ_IN_INDEX) AS columnas
                  FROM information_schema.STATISTICS
                  WHERE TABLE_SCHEMA=%s AND NON_UNIQUE=0 AND TABLE_NAME IN ('inscripciones','asistencias')
                  GROUP BY TABLE_NAME,INDEX_NAME''', (base,))
        specs = {(r['tabla'],r['columnas']) for r in indices}
        if ('inscripciones','id_participante,id_taller') not in specs or ('asistencias','id_inscripcion,id_sesion') not in specs:
            raise RuntimeError('Faltan índices UNIQUE compuestos en inscripciones y/o asistencias.\nRevisa el diagrama antes de registrar datos.')

    def contar(self, tabla):
        self._permitida(tabla)
        return self.uno(f'SELECT COUNT(*) AS n FROM `{tabla}`')['n']

    @staticmethod
    def _permitida(tabla):
        if tabla not in SCHEMAS: raise ValueError('Tabla no permitida.')

    @staticmethod
    def _coincide_busqueda(campos):
        """Busca texto literal, sin distinguir mayúsculas ni tildes, en los campos indicados."""
        return ("LOCATE(CONVERT(%s USING utf8mb4) COLLATE utf8mb4_unicode_ci, CONVERT(CONCAT_WS(' ', " + ', '.join(campos) +
                ") USING utf8mb4) COLLATE utf8mb4_unicode_ci) > 0")

    def registros(self, tabla, texto='', limite=600):
        self._permitida(tabla)
        esquema = SCHEMAS[tabla]
        keys = [esquema['pk']] + list(esquema['fields'])
        sql = 'SELECT ' + ', '.join(f'r.`{k}`' for k in keys) + f' FROM `{tabla}` r'
        args = []
        texto = ' '.join(texto.split())
        if texto:
            # Las FK se buscan por sus nombres visibles, no por sus números internos.
            campos = [f'r.`{k}`' for k,d in esquema['fields'].items() if d['type'] != 'fk']
            nombre = lambda alias: f"CONCAT_WS(' ', {alias}.nombres, {alias}.apellido_paterno, {alias}.apellido_materno)"
            if tabla == 'participantes':
                campos.append(nombre('r'))
            elif tabla == 'talleres':
                sql += ' LEFT JOIN encargados e ON e.id_encargado=r.id_encargado'
                campos.append(nombre('e'))
            elif tabla == 'sesiones':
                sql += (' LEFT JOIN talleres t ON t.id_taller=r.id_taller'
                        ' LEFT JOIN pasantes p ON p.id_pasante=r.id_pasante')
                campos += ['t.nombre', nombre('p')]
            elif tabla == 'inscripciones':
                sql += (' LEFT JOIN participantes p ON p.id_participante=r.id_participante'
                        ' LEFT JOIN talleres t ON t.id_taller=r.id_taller')
                campos += [nombre('p'), 't.nombre', 't.fecha_inicio', 't.fecha_fin']
            elif tabla == 'asistencias':
                sql += (' LEFT JOIN inscripciones i ON i.id_inscripcion=r.id_inscripcion'
                        ' LEFT JOIN participantes p ON p.id_participante=i.id_participante'
                        ' LEFT JOIN talleres t ON t.id_taller=i.id_taller'
                        ' LEFT JOIN sesiones s ON s.id_sesion=r.id_sesion'
                        ' LEFT JOIN talleres ts ON ts.id_taller=s.id_taller'
                        ' LEFT JOIN pasantes pa ON pa.id_pasante=s.id_pasante')
                campos += [nombre('p'), 't.nombre', 'ts.nombre', 's.fecha',
                           's.hora_inicio', 's.hora_fin', 's.modalidad', 's.lugar', nombre('pa')]
            elif tabla == 'pasantes':
                sql += ' LEFT JOIN instituciones inst ON inst.id_institucion=r.id_institucion'
                campos += [nombre('r'), 'inst.nombre', 'inst.sigla']
            elif tabla == 'encargados':
                campos.append(nombre('r'))
            # Cada palabra debe encontrarse; pueden pertenecer a diferentes columnas.
            condicion = self._coincide_busqueda(campos)
            args = texto.split()
            sql += ' WHERE ' + ' AND '.join([condicion] * len(args))
        sql += f' ORDER BY r.`{esquema["pk"]}` DESC LIMIT %s'
        args.append(int(limite))
        return self.consulta(sql, tuple(args))

    def registros_talleres(self, texto='', limite=600):
        """Cupos de lectura: cuenta las inscripciones activas sin cambiar la BD."""
        filas = self.registros('talleres', texto, limite)
        if not filas:
            return []
        ids = tuple(fila['id_taller'] for fila in filas)
        marcadores = ', '.join(['%s'] * len(ids))
        conteos = self.consulta(
            "SELECT id_taller, COUNT(*) AS inscritos FROM inscripciones "
            "WHERE estado='INSCRITO' AND id_taller IN (" + marcadores + ") "
            "GROUP BY id_taller", ids)
        inscritos = {r['id_taller']: int(r['inscritos']) for r in conteos}
        resultado = []
        for fila in filas:
            n = inscritos.get(fila['id_taller'], 0)
            cupo = fila.get('cupo_maximo')
            if fila.get('estado') in ('FINALIZADO', 'CANCELADO'):
                disponibles = 'Cerrado'
            elif not cupo:
                disponibles = 'Sin límite'
            elif n > cupo:
                disponibles = f'0 (exceso: {n-cupo})'
            elif n == cupo:
                disponibles = '0 (Completo)'
            else:
                disponibles = str(cupo-n)
            resultado.append(dict(fila, inscritos=n, cupos_disponibles=disponibles))
        return resultado

    def registros_personal(self, tabla, texto='', limite=600):
        """Vista administrativa: añade talleres de lectura sin cambiar SCHEMAS."""
        if tabla not in ('pasantes', 'encargados'):
            raise ValueError('Vista de personal no válida.')
        pk = SCHEMAS[tabla]['pk']
        es_pasante = tabla == 'pasantes'
        union = (' FROM pasantes p LEFT JOIN instituciones inst '
                 'ON inst.id_institucion=p.id_institucion') if es_pasante else ' FROM encargados p'
        origen = ('sesiones s JOIN talleres t ON t.id_taller=s.id_taller'
                  if es_pasante else 'talleres t')
        vinculo = ('s.id_pasante' if es_pasante else 't.id_encargado')
        # Las sesiones realizadas cuentan; las canceladas no son asignaciones vigentes.
        activos = "t.estado<>'CANCELADO'" + (" AND s.estado<>'CANCELADA'" if es_pasante else '')
        sql = 'SELECT p.*' + union
        args = []
        palabras = texto.split()
        if palabras:
            campos = [f'p.`{k}`' for k,d in SCHEMAS[tabla]['fields'].items() if d['type'] != 'fk']
            campos.append("CONCAT_WS(' ',p.nombres,p.apellido_paterno,p.apellido_materno)")
            if es_pasante:
                campos += ['inst.nombre', 'inst.sigla']
            condicion = self._coincide_busqueda(campos)
            taller_condicion = self._coincide_busqueda(['t.nombre'])
            por_palabra = (f'({condicion} OR EXISTS (SELECT 1 FROM {origen} '
                           f'WHERE {vinculo}=p.`{pk}` AND {activos} AND {taller_condicion}))')
            sql += ' WHERE ' + ' AND '.join([por_palabra] * len(palabras))
            args = [palabra for palabra in palabras for _ in range(2)]
        sql += f' ORDER BY p.`{pk}` DESC LIMIT %s'
        args.append(int(limite))
        filas = self.consulta(sql, tuple(args))
        if not filas:
            return []
        ids = tuple(fila[pk] for fila in filas)
        marcadores = ', '.join(['%s'] * len(ids))
        asignaciones = self.consulta(
            f'SELECT DISTINCT {vinculo} AS persona, t.nombre AS taller FROM {origen} '
            f'WHERE {vinculo} IN ({marcadores}) AND {activos} '
            'ORDER BY persona, taller', ids)
        grupos = {}
        for asignacion in asignaciones:
            grupos.setdefault(asignacion['persona'], set()).add(asignacion['taller'])
        return [dict(fila, talleres_asignados=', '.join(sorted(grupos.get(fila[pk], set()), key=str.casefold))
                     or 'Sin asignación') for fila in filas]

    def horarios_personal(self, tabla, identidad):
        """Consulta de las sesiones de un único pasante o encargado."""
        if tabla not in ('pasantes', 'encargados'):
            raise ValueError('Vista de personal no válida.')
        campo = 's.id_pasante' if tabla == 'pasantes' else 't.id_encargado'
        return self.consulta(
            """SELECT t.nombre AS taller, s.fecha, s.hora_inicio, s.hora_fin,
                      s.modalidad, s.lugar, s.estado,
                      CONCAT_WS(' ',p.nombres,p.apellido_paterno,p.apellido_materno) AS pasante
               FROM sesiones s JOIN talleres t ON t.id_taller=s.id_taller
               JOIN pasantes p ON p.id_pasante=s.id_pasante
               WHERE """ + campo + """=%s AND s.estado<>'CANCELADA' AND t.estado<>'CANCELADO'
               ORDER BY s.fecha, s.hora_inicio, t.nombre, s.id_sesion""", (identidad,))

    def registro(self, tabla, identidad):
        self._permitida(tabla)
        pk = SCHEMAS[tabla]['pk']
        return self.uno(f'SELECT * FROM `{tabla}` WHERE `{pk}`=%s', (identidad,))

    def guardar(self, tabla, datos, identidad=None):
        self._permitida(tabla)
        accion='CREAR' if identidad is None else 'EDITAR'
        externa=self._en_transaccion
        try:
            with self.transaccion():
                self.validar_relaciones(tabla,datos,identidad)
                campos = list(SCHEMAS[tabla]['fields'])
                vals = tuple(datos[k] for k in campos)
                pk = SCHEMAS[tabla]['pk']
                if identidad is None:
                    sql = f'INSERT INTO `{tabla}` ({", ".join("`"+c+"`" for c in campos)}) VALUES ({", ".join(["%s"]*len(campos))})'
                    codigo=self.ejecutar(sql,vals)
                else:
                    anterior=self.uno(f'SELECT * FROM `{tabla}` WHERE `{pk}`=%s FOR UPDATE',(identidad,))
                    if not anterior: raise ValueError('El registro ya no existe.')
                    if tabla=='talleres':
                        if anterior['estado']!='CANCELADO' and datos['estado']=='CANCELADO': accion='CANCELAR_TALLER'
                        elif anterior['estado']=='CANCELADO' and datos['estado']!='CANCELADO': accion='REACTIVAR_TALLER'
                    sql=f'UPDATE `{tabla}` SET {", ".join("`"+c+"`=%s" for c in campos)} WHERE `{pk}`=%s'
                    self.ejecutar(sql,vals+(identidad,));codigo=identidad
                self.auditar(accion,tabla,codigo,'Registro guardado correctamente')
                return codigo
        except Exception:
            if not externa: self.auditar_fallo(accion,tabla,identidad)
            raise

    def estado_taller(self, identidad, estado):
        if estado not in ('CANCELADO','ACTIVO'): raise ValueError('Estado no permitido.')
        accion='CANCELAR_TALLER' if estado=='CANCELADO' else 'REACTIVAR_TALLER'
        try:
            with self.transaccion():
                fila=self.uno('SELECT estado FROM talleres WHERE id_taller=%s FOR UPDATE',(identidad,))
                if not fila: raise ValueError('El taller ya no existe.')
                if estado=='CANCELADO' and fila['estado']=='CANCELADO': raise ValueError('El taller ya está cancelado.')
                if estado=='ACTIVO' and fila['estado']!='CANCELADO': raise ValueError('Solo se reactivan talleres cancelados.')
                self.ejecutar('UPDATE talleres SET estado=%s WHERE id_taller=%s',(estado,identidad))
                self.auditar(accion,'talleres',identidad,f"Estado: {fila['estado']} → {estado}")
        except Exception:
            self.auditar_fallo(accion,'talleres',identidad)
            raise

    def eliminar(self, tabla, identidad):
        self._permitida(tabla)
        if tabla=='talleres':
            self.estado_taller(identidad,'CANCELADO')
            return
        pk = SCHEMAS[tabla]['pk']
        try:
            with self.transaccion():
                with self.conn.cursor() as cur:
                    cur.execute(f'DELETE FROM `{tabla}` WHERE `{pk}`=%s', (identidad,))
                    afectados=cur.rowcount
                if afectados != 1:
                    raise ValueError('El registro ya no existe. Actualiza el listado.')
                self.auditar('ELIMINAR',tabla,identidad,'Registro eliminado')
        except Exception as e:
            self.auditar_fallo('ELIMINAR',tabla,identidad)
            if getattr(e,'args',()) and e.args[0] in (1451,1217):
                raise ValueError('No se puede eliminar: existen registros relacionados. Revisa esos vínculos o usa Editar. No se borró ningún dato.') from None
            raise

    def referencias(self, tabla, identidades=None):
        """Etiquetas legibles; el valor almacenado sigue siendo la clave primaria.
        Con identidades, consulta solo las referencias de las filas visibles.
        """
        self._permitida(tabla)
        pk = SCHEMAS[tabla]['pk']
        args = tuple(sorted({int(x) for x in identidades if x is not None})) if identidades is not None else ()
        if identidades is not None and not args:
            return []
        def filtro(campo):
            return (' WHERE '+campo+' IN ('+', '.join(['%s']*len(args))+')') if args else ''
        limite = '' if identidades is not None else ' LIMIT 1000'
        if tabla == 'inscripciones':
            r = self.consulta("""SELECT i.id_inscripcion, p.nombres, p.apellido_paterno,
                             p.apellido_materno, p.ci, t.nombre AS taller
                             FROM inscripciones i JOIN participantes p ON p.id_participante=i.id_participante
                             JOIN talleres t ON t.id_taller=i.id_taller"""+filtro('i.id_inscripcion')+
                             ' ORDER BY i.id_inscripcion DESC'+limite,args)
            etiquetas=[f"{label_row('participantes',x)} · {x['taller']}" for x in r]
            repetidas=Counter(etiquetas)
            return opciones_sin_ids((str(x[pk]), texto+(f" · CI {x['ci']}" if repetidas[texto]>1 and x.get('ci') else '')) for x,texto in zip(r,etiquetas))
        if tabla == 'sesiones':
            r = self.consulta("""SELECT s.id_sesion, s.fecha, s.hora_inicio, s.hora_fin, s.modalidad, s.lugar, t.nombre AS taller,
                                   CONCAT_WS(' ',p.nombres,p.apellido_paterno,p.apellido_materno) AS pasante
                           FROM sesiones s JOIN talleres t ON t.id_taller=s.id_taller
                            JOIN pasantes p ON p.id_pasante=s.id_pasante"""+filtro('s.id_sesion')+
                           ' ORDER BY s.fecha DESC, s.id_sesion DESC'+limite,args)
            return opciones_sin_ids((str(x[pk]),etiqueta_sesion(x)) for x in r)
        if identidades is None:
            r = self.registros(tabla, limite=1000)
        else:
            r = self.consulta(f'SELECT * FROM `{tabla}`'+filtro(f'`{pk}`')+f' ORDER BY `{pk}` DESC',args)
        etiquetas=[etiqueta_referencia(tabla,x) for x in r]
        repetidas=Counter(etiquetas)
        return opciones_sin_ids((str(x[pk]),texto+(f" · CI {x['ci']}" if repetidas[texto]>1 and x.get('ci') else '')) for x,texto in zip(r,etiquetas))

    def etiquetas_visibles(self, tabla, filas):
        """Consulta en bloque los nombres de las FK sin modificar las filas originales."""
        return {campo: dict(self.referencias(ref,{fila.get(campo) for fila in filas}))
                for campo,ref in FKS[tabla].items() if campo in VISIBLE[tabla]}

    def validar_relaciones(self, tabla, datos, identidad=None):
        """Reglas que no garantizan por sí solas las dos FK individuales."""
        if tabla == 'asistencias':
            a = self.registro('inscripciones', datos['id_inscripcion'])
            s = self.registro('sesiones', datos['id_sesion'])
            if not a or not s: raise ValueError('Selecciona inscripción y sesión existentes.')
            if a['id_taller'] != s['id_taller']:
                raise ValueError('La inscripción y la sesión deben pertenecer al mismo taller.')
            anterior=self.registro('asistencias',identidad) if identidad else None
            nuevo_vinculo=not anterior or anterior['id_inscripcion']!=datos['id_inscripcion'] or anterior['id_sesion']!=datos['id_sesion']
            if nuevo_vinculo:
                t=self.uno('SELECT estado FROM talleres WHERE id_taller=%s'+(' FOR UPDATE' if self._en_transaccion else ''),(a['id_taller'],))
                if not t or t['estado']=='CANCELADO' or s['estado']=='CANCELADA':
                    raise ValueError('No se permiten nuevas asistencias en talleres o sesiones cancelados.')
        if tabla in ('sesiones','inscripciones'):
            # Bloquea el taller durante la operación para no registrar tras cancelarlo.
            bloqueo=' FOR UPDATE' if self._en_transaccion else ''
            t=self.uno('SELECT * FROM talleres WHERE id_taller=%s'+bloqueo,(datos['id_taller'],))
            if not t: raise ValueError('El taller seleccionado no existe.')
            anterior=self.registro(tabla,identidad) if identidad else None
            nuevo_vinculo=not anterior or anterior['id_taller']!=datos['id_taller']
            if tabla=='inscripciones' and anterior:
                nuevo_vinculo=nuevo_vinculo or anterior['id_participante']!=datos['id_participante'] or (anterior['estado']!='INSCRITO' and datos['estado']=='INSCRITO')
            if nuevo_vinculo and t['estado']=='CANCELADO':
                raise ValueError('No se permiten nuevos registros en talleres cancelados.')
            if tabla=='sesiones' and not str(t['fecha_inicio']) <= datos['fecha'] <= str(t['fecha_fin']):
                raise ValueError('La fecha de la sesión debe estar dentro de las fechas del taller.')
            # El cupo es referencial: no bloquea nuevas inscripciones.
        return True

    def sesiones_disponibles(self):
        return self.consulta('''SELECT s.id_sesion, s.fecha, s.hora_inicio, s.hora_fin, s.modalidad, s.estado,
                              t.nombre AS taller, t.id_taller, s.lugar,
                              CONCAT_WS(' ',p.nombres,p.apellido_paterno,p.apellido_materno) AS pasante
                        FROM sesiones s JOIN talleres t ON t.id_taller=s.id_taller
                        JOIN pasantes p ON p.id_pasante=s.id_pasante
                        WHERE t.estado<>'CANCELADO' AND s.estado<>'CANCELADA'
                        ORDER BY s.fecha DESC, s.hora_inicio DESC, s.id_sesion DESC LIMIT 400''')

    def alumnos_sesion(self, id_sesion):
        return self.consulta('''SELECT i.id_inscripcion, p.id_participante,
                       CONCAT_WS(' ',p.nombres,p.apellido_paterno,p.apellido_materno) AS participante,
                       p.ci, a.id_asistencia, a.estado,
                       a.hora_entrada, a.hora_salida, a.observaciones
                    FROM sesiones s JOIN inscripciones i ON s.id_taller=i.id_taller AND i.estado='INSCRITO'
                    JOIN participantes p ON p.id_participante=i.id_participante
                    LEFT JOIN asistencias a ON a.id_inscripcion=i.id_inscripcion AND a.id_sesion=s.id_sesion
                    WHERE s.id_sesion=%s ORDER BY p.apellido_paterno,p.nombres''', (id_sesion,))

    def accion_asistencia(self, id_sesion, id_inscripcion, accion):
        nombre='ASISTENCIA_'+accion.upper()
        try:
            with self.transaccion():
                self._accion_asistencia(id_sesion,id_inscripcion,accion)
                fila=self.uno('SELECT id_asistencia FROM asistencias WHERE id_inscripcion=%s AND id_sesion=%s',(id_inscripcion,id_sesion))
                self.auditar(nombre,'control',fila['id_asistencia'],f'Sesión {id_sesion}; inscripción {id_inscripcion}')
        except Exception:
            self.auditar_fallo(nombre,'control',descripcion=f'Sesión {id_sesion}; inscripción {id_inscripcion}')
            raise

    def _accion_asistencia(self, id_sesion, id_inscripcion, accion):
        if accion not in ('entrada','salida','presente','ausente','observado'):
            raise ValueError('Acción no válida.')
        ses = self.registro('sesiones',id_sesion)
        ins = self.registro('inscripciones',id_inscripcion)
        if not ses or not ins or ses['id_taller'] != ins['id_taller'] or ins['estado'] != 'INSCRITO':
            raise ValueError('La inscripción no corresponde a esta sesión o no está activa.')
        t=self.uno('SELECT estado FROM talleres WHERE id_taller=%s FOR UPDATE',(ses['id_taller'],))
        if not t or t['estado']=='CANCELADO':
            raise ValueError('No puedes registrar asistencia de un taller cancelado.')
        if ses['estado'] == 'CANCELADA':
            raise ValueError('No puedes registrar asistencia a una sesión cancelada.')
        fila = self.uno('SELECT * FROM asistencias WHERE id_inscripcion=%s AND id_sesion=%s', (id_inscripcion,id_sesion))
        if accion in ('entrada','salida') and str(ses['fecha']) != datetime.now().date().isoformat():
            raise ValueError('La entrada/salida automática solo funciona el día de la sesión.\nPara fechas anteriores, edita el registro manualmente.')
        if accion == 'entrada':
            if fila and fila['hora_entrada']: raise ValueError('Ya se registró la entrada de esta persona.')
            if fila and fila['estado'] in ('AUSENTE','PRESENTE'):
                raise ValueError('Ya se evaluó esta asistencia. Corrígela desde el formulario.')
            if fila:
                self.ejecutar("UPDATE asistencias SET hora_entrada=NOW(), estado='PENDIENTE' WHERE id_asistencia=%s", (fila['id_asistencia'],))
            else:
                self.ejecutar('''INSERT INTO asistencias (id_inscripcion,id_sesion,hora_entrada,estado)
                                  VALUES (%s,%s,NOW(),'PENDIENTE')''',(id_inscripcion,id_sesion))
        elif accion == 'salida':
            if not fila or not fila['hora_entrada']: raise ValueError('Primero debes registrar la entrada.')
            if fila['hora_salida']: raise ValueError('La salida ya está registrada.')
            self.ejecutar('UPDATE asistencias SET hora_salida=NOW() WHERE id_asistencia=%s',(fila['id_asistencia'],))
        elif accion == 'presente':
            if not fila or not fila['hora_entrada'] or not fila['hora_salida']:
                raise ValueError('Para validar PRESENTE, registra y revisa entrada y salida.')
            if fila['hora_salida'] < fila['hora_entrada']:
                raise ValueError('El horario de salida es anterior al de entrada.')
            self.ejecutar("UPDATE asistencias SET estado='PRESENTE' WHERE id_asistencia=%s", (fila['id_asistencia'],))
        elif accion == 'ausente':
            if fila and fila['hora_entrada']:
                raise ValueError('Hay una entrada registrada. Usa OBSERVADO si requiere revisión.')
            if fila:
                self.ejecutar("UPDATE asistencias SET estado='AUSENTE' WHERE id_asistencia=%s", (fila['id_asistencia'],))
            else:
                self.ejecutar("INSERT INTO asistencias (id_inscripcion,id_sesion,estado) VALUES (%s,%s,'AUSENTE')",(id_inscripcion,id_sesion))
        else:
            if fila:
                self.ejecutar("UPDATE asistencias SET estado='OBSERVADO' WHERE id_asistencia=%s",(fila['id_asistencia'],))
            else:
                self.ejecutar("INSERT INTO asistencias (id_inscripcion,id_sesion,estado) VALUES (%s,%s,'OBSERVADO')",(id_inscripcion,id_sesion))

    def informe(self, taller=None, desde=None, hasta=None):
        clausulas = ["i.estado='INSCRITO'", "s.estado<>'CANCELADA'"]
        args = []
        if taller:
            clausulas.append('t.id_taller=%s'); args.append(int(taller))
        if desde:
            clausulas.append('s.fecha>=%s'); args.append(desde)
        if hasta:
            clausulas.append('s.fecha<=%s'); args.append(hasta)
        return self.consulta('''SELECT t.nombre AS taller, s.fecha AS fecha, s.modalidad,
                      CONCAT_WS(' ',p.nombres,p.apellido_paterno,p.apellido_materno) AS participante,
                      COALESCE(a.estado,'SIN REGISTRAR') AS estado, a.hora_entrada, a.hora_salida,
                      a.observaciones
                    FROM sesiones s JOIN talleres t ON t.id_taller=s.id_taller
                    JOIN inscripciones i ON i.id_taller=t.id_taller
                    JOIN participantes p ON p.id_participante=i.id_participante
                    LEFT JOIN asistencias a ON a.id_inscripcion=i.id_inscripcion AND a.id_sesion=s.id_sesion
                    WHERE ''' + ' AND '.join(clausulas) + ' ORDER BY s.fecha DESC,t.nombre,p.apellido_paterno LIMIT 10000',tuple(args))

# INTERFAZ TKINTER Y LOGOTIPO INTEGRADO
LOGO_INTEGRADO = (
    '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'
    'AElFTkSuQmCC'
)

C = {
    'navy':'#E6F0FA', 'navy2':'#D5E5F5', 'royal':'#285D9A', 'royal_light':'#DEEBFC',
    'mint':'#236D58', 'mint_light':'#DDF3E8', 'purple':'#6C4D9E', 'purple_light':'#EEE4F8',
    'yellow':'#8A591C', 'yellow_light':'#FCEBCD', 'red':'#A4384D', 'red_light':'#FBE1E6',
    'bg':'#F5F8FC', 'surface':'#FFFFFF', 'ink':'#24384B', 'sub':'#52667A',
    'line':'#D6DFE9', 'soft':'#F4F7FA', 'side_text':'#354C64',
    'accent':'#285D9A', 'accent_light':'#DEEBFC', 'accent_bg':'#F5F8FC',
    'ok':'#236D58', 'ok_light':'#DDF3E8', 'error':'#A4384D', 'error_light':'#FBE1E6',
}

# (color de texto, pastel de énfasis, fondo claro)
TEMAS_ROL = {
    'administrador': ('#285D9A','#DEEBFC','#F3F7FD'),
    'encargado': ('#87501D','#FCE8D2','#FFF9F2'),
    'pasante': ('#694B95','#EEE3F9','#FAF6FD'),
    'participante': ('#236D58','#DDF3E8','#F3FAF6'),
}
TEMAS_MODULO = {
    'instituciones': ('#286C79','#DDF2F5','#F3FAFB'),
    'encargados': ('#87501D','#FCE8D2','#FFF9F2'),
    'pasantes': ('#694B95','#EEE3F9','#FAF6FD'),
    'participantes': ('#236D58','#DDF3E8','#F3FAF6'),
    'talleres': ('#285D9A','#DCEBFC','#F3F7FD'),
    'sesiones': ('#475B9D','#E4E9FB','#F5F7FE'),
    'inscripciones': ('#856220','#FAEECF','#FFFBF1'),
    'asistencias': ('#963D60','#F8E0EA','#FFF6FA'),
    'control': ('#24736B','#D8F0EB','#F1FAF8'),
    'reportes': ('#52623B','#E9F0D9','#F8FAF2'),
    'config': ('#52637A','#E5EAF2','#F5F7FA'),
    'usuarios': ('#85477E','#F3E0F1','#FCF6FC'),
    'auditoria': ('#694B95','#EEE3F9','#FAF6FD'),
}
MODULOS_EQUIVALENTES = {'mis_talleres':'talleres','mis_sesiones':'sesiones',
    'mis_inscritos':'participantes','mis_pasantes':'pasantes','mis_reportes':'reportes',
    'mis_inscripciones':'inscripciones','mis_asistencias':'asistencias'}

def tema_modulo(pagina, rol):
    return TEMAS_MODULO.get(MODULOS_EQUIVALENTES.get(pagina,pagina),
                            TEMAS_ROL.get(rol,TEMAS_ROL['administrador']))


VISIBLE = {
    'instituciones':['nombre','sigla'],
    'encargados':['nombres','apellido_paterno','apellido_materno','talleres_asignados','cargo','ci','telefono'],
    'pasantes':['nombres','apellido_paterno','apellido_materno','id_institucion','talleres_asignados','estado','ci'],
    'participantes':['nombres','apellido_paterno','apellido_materno','ci','estado'],
    'talleres':['nombre','cupo_maximo','inscritos','cupos_disponibles','estado','id_encargado','fecha_inicio','fecha_fin'],
    'sesiones':['id_taller','id_pasante','fecha','hora_inicio','modalidad','estado'],
    'inscripciones':['id_participante','id_taller','estado'],
    'asistencias':['id_inscripcion','id_sesion','hora_entrada','hora_salida','estado'],
}

NAV = [
    ('Inicio','inicio','▦'), ('Instituciones','instituciones','▤'), ('Encargados','encargados','♙'),
    ('Pasantes','pasantes','♧'), ('Participantes','participantes','♙'), ('Talleres','talleres','▣'),
    ('Sesiones','sesiones','▦'), ('Inscripciones','inscripciones','☷'),
    ('Asistencias','asistencias','✓'), ('Control de asistencia','control','◷'),
    ('Reportes','reportes','▥'), ('Auditoría','auditoria','◉'), ('Configuración','config','⚙')
]


# Perfiles disponibles; las cuentas se consultan en MariaDB.
PERFILES = OrderedDict([
    ('administrador', dict(nombre='Administrador', color='royal', icono='◆', descripcion='Administración general del sistema.')),
    ('encargado', dict(nombre='Encargado del taller', color='yellow', icono='▣', descripcion='Supervisión de talleres y asistencias.')),
    ('pasante', dict(nombre='Pasante', color='purple', icono='▦', descripcion='Sesiones asignadas y control de permanencia.')),
    ('participante', dict(nombre='Participante', color='mint', icono='●', descripcion='Consulta de talleres, horarios y asistencias.')),
])

NAV_PERFIL = {
    'administrador': NAV,
    'encargado': [('Inicio','inicio','▦'), ('Mis talleres','mis_talleres','▣'), ('Sesiones del taller','mis_sesiones','▦'), ('Participantes inscritos','mis_inscritos','♙'), ('Pasantes asignados','mis_pasantes','♧'), ('Control de asistencia','control','◷'), ('Reportes de mis talleres','mis_reportes','▥'), ('Mi perfil','mi_perfil','♙')],
    'pasante': [('Inicio','inicio','▦'), ('Mis sesiones','mis_sesiones','▦'), ('Participantes de sesión','mis_inscritos','♙'), ('Control de asistencia','control','◷'), ('Mi perfil','mi_perfil','♧')],
    'participante': [('Inicio','inicio','▦'), ('Mis talleres','mis_talleres','▣'), ('Mis inscripciones','mis_inscripciones','☷'), ('Horarios y sesiones','mis_sesiones','▦'), ('Mis asistencias','mis_asistencias','✓'), ('Mi perfil','mi_perfil','♙')],
}

VISTAS_PERFIL = {
    'mis_talleres': ('Talleres vinculados a tu cuenta.', ['taller','encargado','fecha_inicio','fecha_fin','estado']),
    'mis_sesiones': ('Consulta horarios, modalidad y enlaces de las sesiones correspondientes.', ['taller','fecha','hora_inicio','hora_fin','modalidad','lugar','enlace_virtual','estado']),
    'mis_inscritos': ('Participantes de los talleres o sesiones que te corresponden.', ['participante','taller','estado']),
    'mis_pasantes': ('Pasantes asignados a las sesiones de tus talleres.', ['pasante','taller','fecha','estado']),
    'mis_reportes': ('Resumen de asistencias de tus talleres.', ['taller','sesion','participante','estado','hora_entrada','hora_salida']),
    'mis_inscripciones': ('Consulta únicamente tus propias inscripciones.', ['taller','estado']),
    'mis_asistencias': ('Historial personal de entrada, salida y estado de asistencia.', ['taller','fecha','hora_entrada','hora_salida','estado','observaciones']),
    'mi_perfil': ('Información de la cuenta y vínculo con tu registro personal.', []),
}


VINCULOS = {'encargado': ('encargados','id_encargado'), 'pasante': ('pasantes','id_pasante'), 'participante': ('participantes','id_participante')}

def generar_hash(clave):
    sal = token_bytes(16)
    digest = pbkdf2_hmac('sha256', clave.encode('utf-8'), sal, 600000)
    return f'pbkdf2_sha256$600000${sal.hex()}${digest.hex()}'

def verificar_hash(clave, guardado):
    try:
        metodo, rondas, sal, digest = guardado.split('$')
        if metodo != 'pbkdf2_sha256' or rondas != '600000': return False
        esperado = bytes.fromhex(digest)
        sal = bytes.fromhex(sal)
        if len(sal)!=16 or len(esperado)!=32: return False
        return compare_digest(pbkdf2_hmac('sha256', clave.encode('utf-8'), sal, int(rondas)), esperado)
    except (ValueError, TypeError, AttributeError):
        return False

def autenticar(db, rol, correo, clave):
    cuenta = db.uno("""SELECT u.id_usuario,u.correo,u.contrasena_hash,u.id_encargado,u.id_pasante,u.id_participante,r.nombre AS rol
        FROM usuarios u JOIN roles r ON r.id_rol=u.id_rol WHERE u.correo=%s AND u.activo=1""", (correo.strip().lower(),))
    if not cuenta or cuenta['rol'] != rol or not verificar_hash(clave, cuenta['contrasena_hash']): return None
    for otro, (tabla, campo) in VINCULOS.items():
        if otro == rol:
            if not cuenta[campo]: return None
            persona = db.registro(tabla, cuenta[campo])
            if not persona: return None
            cuenta['nombre_completo'] = label_row(tabla, persona)
        elif cuenta[campo] is not None: return None
    cuenta.pop('contrasena_hash')
    return cuenta

def crear_usuario(db, rol, correo, clave, identidad=None, observaciones=None, nuevo_participante=None):
    try:
        if rol not in PERFILES: raise ValueError('Rol inválido.')
        correo = validar_campo('correo', F('Correo','email',120,True), correo).lower()
        if len(clave)<12: raise ValueError('Usa al menos 12 caracteres para la contraseña.')
        observaciones=validar_campo('observaciones',F('Observaciones','textarea',255),observaciones)
        if nuevo_participante is not None:
            if rol!='participante' or identidad is not None: raise ValueError('Selecciona un solo tipo de vínculo.')
            nuevo_participante=validar_registro('participantes',nuevo_participante)
        ids = dict(id_encargado=None,id_pasante=None,id_participante=None)
        digest=generar_hash(clave)
        with db.transaccion():
            r=db.uno('SELECT id_rol FROM roles WHERE nombre=%s',(rol,))
            if not r: raise ValueError('El rol no existe en MariaDB.')
            if db.uno('SELECT id_usuario FROM usuarios WHERE correo=%s',(correo,)):
                raise ValueError('Ya existe una cuenta con ese correo.')
            if nuevo_participante is not None:
                if db.uno('SELECT id_participante FROM participantes WHERE ci=%s',(nuevo_participante['ci'],)):
                    raise ValueError('El CI ya existe. Selecciona al participante registrado.')
                identidad=db.guardar('participantes',nuevo_participante)
            if rol in VINCULOS:
                tabla,campo=VINCULOS[rol]
                if not identidad or not db.registro(tabla,identidad): raise ValueError('Selecciona una persona registrada.')
                if db.uno(f'SELECT id_usuario FROM usuarios WHERE `{campo}`=%s',(identidad,)):
                    raise ValueError('Esta persona ya tiene una cuenta.')
                ids[campo]=identidad
            elif identidad is not None: raise ValueError('El administrador no necesita un vínculo personal.')
            codigo=db.ejecutar("""INSERT INTO usuarios (id_rol,correo,contrasena_hash,id_encargado,id_pasante,id_participante,activo,observaciones)
                VALUES (%s,%s,%s,%s,%s,%s,1,%s)""",(r['id_rol'],correo,digest,ids['id_encargado'],ids['id_pasante'],ids['id_participante'],observaciones))
            db.auditar('CREAR_USUARIO','usuarios',codigo,'Cuenta creada; perfil: '+rol)
            return codigo
    except Exception:
        db.auditar_fallo('CREAR_USUARIO','usuarios')
        raise

def datos_perfil(db, cuenta, pagina):
    rol = cuenta['rol']
    if rol not in VINCULOS: raise ValueError('Perfil no válido.')
    identidad = cuenta[VINCULOS[rol][1]]
    # Cada consulta limita las filas al registro vinculado a la cuenta.
    if pagina == 'mis_talleres':
        sql = "SELECT DISTINCT t.nombre AS taller, CONCAT_WS(' ',e.nombres,e.apellido_paterno) AS encargado,t.fecha_inicio,t.fecha_fin,t.estado FROM talleres t JOIN encargados e ON e.id_encargado=t.id_encargado "
        filtro = 'WHERE t.id_encargado=%s' if rol=='encargado' else 'JOIN inscripciones i ON i.id_taller=t.id_taller WHERE i.id_participante=%s AND i.estado<>\'CANCELADO\'' if rol=='participante' else None
    elif pagina == 'mis_sesiones':
        sql = 'SELECT DISTINCT t.nombre AS taller,s.fecha,s.hora_inicio,s.hora_fin,s.modalidad,s.lugar,s.enlace_virtual,s.estado FROM sesiones s JOIN talleres t ON t.id_taller=s.id_taller '
        filtro = {'encargado':'WHERE t.id_encargado=%s','pasante':'WHERE s.id_pasante=%s','participante':"JOIN inscripciones i ON i.id_taller=t.id_taller WHERE i.id_participante=%s AND i.estado<>'CANCELADO'"}[rol]
    elif pagina == 'mis_inscritos':
        sql = "SELECT DISTINCT CONCAT_WS(' ',p.nombres,p.apellido_paterno,p.apellido_materno) AS participante,t.nombre AS taller,i.estado FROM inscripciones i JOIN participantes p ON p.id_participante=i.id_participante JOIN talleres t ON t.id_taller=i.id_taller "
        filtro = 'WHERE t.id_encargado=%s' if rol=='encargado' else 'JOIN sesiones s ON s.id_taller=t.id_taller WHERE s.id_pasante=%s' if rol=='pasante' else None
    elif pagina == 'mis_pasantes' and rol=='encargado':
        sql = "SELECT CONCAT_WS(' ',p.nombres,p.apellido_paterno) AS pasante,t.nombre AS taller,s.fecha,s.estado FROM sesiones s JOIN pasantes p ON p.id_pasante=s.id_pasante JOIN talleres t ON t.id_taller=s.id_taller "
        filtro = 'WHERE t.id_encargado=%s'
    elif pagina == 'mis_reportes' and rol=='encargado':
        sql = "SELECT t.nombre AS taller,s.fecha AS sesion,CONCAT_WS(' ',p.nombres,p.apellido_paterno) AS participante,a.estado,a.hora_entrada,a.hora_salida FROM asistencias a JOIN sesiones s ON s.id_sesion=a.id_sesion JOIN inscripciones i ON i.id_inscripcion=a.id_inscripcion AND i.id_taller=s.id_taller JOIN talleres t ON t.id_taller=s.id_taller JOIN participantes p ON p.id_participante=i.id_participante "
        filtro = 'WHERE t.id_encargado=%s'
    elif pagina == 'mis_inscripciones' and rol=='participante':
        sql = 'SELECT t.nombre AS taller,i.estado FROM inscripciones i JOIN talleres t ON t.id_taller=i.id_taller '
        filtro = 'WHERE i.id_participante=%s'
    elif pagina == 'mis_asistencias' and rol=='participante':
        sql = 'SELECT t.nombre AS taller,s.fecha,a.hora_entrada,a.hora_salida,a.estado,a.observaciones FROM asistencias a JOIN inscripciones i ON i.id_inscripcion=a.id_inscripcion JOIN sesiones s ON s.id_sesion=a.id_sesion AND s.id_taller=i.id_taller JOIN talleres t ON t.id_taller=i.id_taller '
        filtro = 'WHERE i.id_participante=%s'
    else: raise ValueError('Vista no autorizada.')
    if not filtro: raise ValueError('Vista no autorizada.')
    return db.consulta(sql+filtro+' LIMIT 1000',(identidad,))

def informacion_personal(db, cuenta):
    """Lectura exclusiva del registro personal vinculado a la cuenta autenticada."""
    rol=cuenta['rol']
    if rol not in VINCULOS: raise ValueError('Perfil no válido.')
    tabla,campo=VINCULOS[rol]
    identidad=cuenta[campo]
    if not identidad: raise ValueError('La cuenta no tiene un registro personal vinculado.')
    persona=db.registro(tabla,identidad)
    if not persona: raise ValueError('El registro personal vinculado no existe.')
    datos={'Nombre completo':label_row(tabla,persona) or 'Sin nombre registrado',
           'Perfil':PERFILES[rol]['nombre'],
           'Correo electrónico':cuenta['correo'],
           'Carnet de identidad':persona.get('ci') or 'No registrado',
           'Teléfono':persona.get('telefono') or 'No registrado'}
    if rol=='encargado':
        datos['Cargo']=persona.get('cargo') or 'No registrado'
    if rol=='pasante':
        inst=db.registro('instituciones',persona['id_institucion']) if persona.get('id_institucion') else None
        datos['Institución de procedencia']=inst['nombre'] if inst else 'No registrada'
        datos['Fecha de inicio']=formato_fecha_hora(persona.get('fecha_inicio')) or 'No registrada'
        datos['Fecha de finalización']=formato_fecha_hora(persona.get('fecha_fin')) or 'No registrada'
    if rol in ('pasante','participante'):
        datos['Estado del registro']=persona.get('estado') or 'No registrado'
    filas=datos_perfil(db,cuenta,'mis_sesiones' if rol=='pasante' else 'mis_talleres')
    talleres=sorted({fila['taller'] for fila in filas if fila.get('taller')},key=str.casefold)
    return datos,talleres


def label_campo(tabla, campo):
    if campo == SCHEMAS[tabla]['pk']: return 'Código'
    if campo == 'talleres_asignados': return 'Talleres asignados'
    if campo == 'inscritos': return 'Inscritos'
    if campo == 'cupos_disponibles': return 'Disponibles'
    if tabla == 'talleres' and campo == 'estado': return 'Estado'
    if campo == 'ci': return 'Carnet de identidad (CI)'
    return SCHEMAS[tabla]['fields'].get(campo,{}).get('label',campo.replace('_',' ').capitalize())


def l(parent, texto, size=10, bold=False, fg=None, bg=None, **kw):
    return tk.Label(parent,text=texto,font=('Segoe UI',size,'bold' if bold else 'normal'),
                    fg=fg or C['ink'], bg=bg or parent.cget('bg'),**kw)


def boton(parent, texto, comando=None, color='royal', quiet=False, padx=18, pady=10):
    clave = 'accent' if color=='royal' else color
    bg = C['soft'] if quiet else C.get(clave+'_light',C[clave])
    fg = C['ink'] if quiet else C[clave]
    b = tk.Button(parent,text=texto,command=comando,bg=bg,fg=fg,
                  activebackground=C['accent_light'] if quiet else bg,activeforeground=fg,
                  relief='flat',border=0,cursor='hand2',font=('Segoe UI',10,'bold'),
                  padx=padx,pady=pady)
    return b


def formato(obj):
    s = formato_fecha_hora(obj)
    if len(s)>100: return s[:97]+'…'
    return s


def caja(parent, padx=22, pady=18, bg='surface'):
    return tk.Frame(parent,bg=C[bg],highlightbackground=C['line'],highlightthickness=1,padx=padx,pady=pady)


def seccion(parent, titulo, subtitulo=None, bg='surface'):
    fondo=parent.cget('bg') if bg=='surface' else C[bg]
    holder=tk.Frame(parent,bg=fondo)
    l(holder,titulo,17,True,fg=C['accent'],bg=fondo).pack(anchor='w')
    if subtitulo: l(holder,subtitulo,10,fg=C['sub'],bg=fondo).pack(anchor='w',pady=(5,0))
    return holder


class CEMSEApp(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title('CEMSE  |  Sistema de Gestión de Talleres y Asistencias')
        self.geometry('1310x820')
        self.minsize(1050,680)
        self.configure(bg=C['bg'])
        self.db=BaseDatos()
        self.conectado=False
        self.pagina='inicio'
        self._tabla_actual='participantes'
        self._registros=[]
        self._reporte=[]
        self._sesiones=[]
        self._asistencias=[]
        self.configuracion={'host':'127.0.0.1','puerto':'3306','usuario':'cemse_app','base':'cemse_asistencias_prototipo'}
        self._style()
        self.rol = None
        self.correo_sesion = None
        self._bienvenida()
        self.protocol('WM_DELETE_WINDOW',self.salir)

    def _logo(self, parent, factor=2):
        try:
            for archivo in ('logo_cemse.png','logo_cemse_recreado.png'):
                ruta = ROOT / 'assets' / archivo
                if ruta.is_file():
                    img = tk.PhotoImage(file=str(ruta))
                    break
            else:
                img = tk.PhotoImage(data=LOGO_INTEGRADO)
            parent.logo = img.subsample(factor, factor)
            tk.Label(parent, image=parent.logo, bg='white',padx=12,pady=9).pack(anchor='w', pady=(0,15))
        except Exception:
            l(parent,'CEMSE',32,True,fg=C['ink'],bg='white').pack(anchor='w')

    def _pagina_publica(self):
        """Limpia la pantalla y la sesión sin consultar ni modificar registros."""
        self.unbind_all('<MouseWheel>')
        self.unbind('<Return>')
        for widget in self.winfo_children():
            widget.destroy()
        self.rol = None
        self._tema_rol('administrador')
        self._tema_pagina('inicio')
        self.correo_sesion = None
        self.cuenta = None
        self.nombre_sesion = None
        self.db.cerrar()
        self.conectado = False
        self._registros = []; self._reporte = []; self._sesiones = []; self._asistencias = []

    def _scroll_publico(self, parent, fondo):
        """Contenedor vertical adaptable a pantallas pequeñas y escalado de Windows."""
        marco = tk.Frame(parent, bg=fondo)
        marco.pack(fill='both', expand=True)
        canvas = tk.Canvas(marco, bg=fondo, highlightthickness=0, bd=0)
        barra = ttk.Scrollbar(marco, orient='vertical', command=canvas.yview)
        barra.pack(side='right', fill='y')
        canvas.pack(side='left', fill='both', expand=True)
        canvas.configure(yscrollcommand=barra.set)
        contenido = tk.Frame(canvas, bg=fondo)
        ventana = canvas.create_window((0, 0), window=contenido, anchor='nw')
        def ajustar(event=None):
            if not canvas.winfo_exists(): return
            canvas.itemconfigure(ventana, width=canvas.winfo_width(),
                                 height=max(canvas.winfo_height(), contenido.winfo_reqheight()))
            canvas.configure(scrollregion=canvas.bbox('all'))
        canvas.bind('<Configure>', ajustar)
        contenido.bind('<Configure>', ajustar)
        def rueda(event):
            if canvas.winfo_exists():
                delta = event.delta
                if delta: canvas.yview_scroll(-int(delta/120) or (-1 if delta>0 else 1), 'units')
        self.bind_all('<MouseWheel>', rueda)
        canvas.bind('<Button-4>', lambda e: canvas.yview_scroll(-3,'units'))
        canvas.bind('<Button-5>', lambda e: canvas.yview_scroll(3,'units'))
        return canvas, contenido

    def _boton_portada(self, parent, texto, comando, principal=True):
        fondo = '#153B63' if principal else '#FFFFFF'
        tinta = '#FFFFFF' if principal else '#153B63'
        hover = '#245581' if principal else '#E4EEF8'
        b = tk.Button(parent, text=texto, command=comando, font=('Segoe UI',11,'bold'),
                      bg=fondo, fg=tinta, activebackground=hover, activeforeground=tinta,
                      bd=0, relief='flat', padx=16, pady=10, cursor='hand2',
                      highlightthickness=1, highlightbackground='#B9CEE5', highlightcolor='#285D9A')
        b.bind('<Enter>', lambda e: b.configure(bg=hover))
        b.bind('<Leave>', lambda e: b.configure(bg=fondo))
        return b

    def _ilustracion_portada(self, canvas):
        """Panel dibujado con Canvas: ilustración, nunca cifras de usuarios reales."""
        canvas.delete('all')
        w, h = canvas.winfo_width(), canvas.winfo_height()
        escala = min(w/520, h/390)
        if escala <= 0: return
        ox, oy = (w-520*escala)/2, (h-390*escala)/2
        def coords(*p):
            return [v*escala+(ox if i%2==0 else oy) for i,v in enumerate(p)]
        def rect(x,y,x2,y2,color,borde=None):
            canvas.create_rectangle(*coords(x,y,x2,y2),fill=color,outline=borde or color,width=max(1,escala))
        def oval(x,y,x2,y2,color):
            canvas.create_oval(*coords(x,y,x2,y2),fill=color,outline='')
        def texto(x,y,t,size=13,color='#153B63',bold=False,anchor='nw'):
            canvas.create_text(*coords(x,y),text=t,anchor=anchor,fill=color,
                font=('Segoe UI',-max(8,round(size*escala)),'bold' if bold else 'normal'))
        oval(380,5,515,140,'#F7E3AA'); oval(4,270,113,379,'#D4E4F8'); oval(18,284,99,365,'#EDF4FA')
        rect(35,38,500,365,'#DDE8F2'); rect(23,24,487,351,'#FFFFFF','#CFDCEA')
        rect(24,25,486,69,'#EAF1F8'); oval(39,43,46,50,'#E9B95D'); oval(50,43,57,50,'#B9CCE1'); oval(61,43,68,50,'#B9CCE1')
        texto(255,47,'CEMSE / Panel general',12,bold=True,anchor='center'); texto(475,47,'Vista previa',10,anchor='e')
        texto(42,85,'Todo en un solo lugar',21,bold=True)
        texto(42,115,'Organiza y consulta la actividad educativa.',12,'#52667A')
        for i,(titulo,simbolo,fondo) in enumerate([('Participantes','♙','#DEEBFC'),('Talleres','▣','#DDF3E8'),('Sesiones','▦','#EEE4F8')]):
            x=42+i*142; rect(x,144,x+134,211,fondo); texto(x+12,153,simbolo,22,bold=True); texto(x+12,187,titulo,13,bold=True)
        rect(42,225,468,331,'#FFFFFF','#D6DFE9')
        # Anillo puramente ilustrativo, sin exponer información antes del login.
        for inicio,amplitud,color in [(90,200,'#8CCBB6'),(290,85,'#EFC878'),(375,48,'#BDA9DC'),(423,27,'#D7E1EC')]:
            canvas.create_arc(*coords(54,235,138,319),start=inicio,extent=amplitud,fill=color,outline=color)
        oval(70,251,122,303,'#FFFFFF'); texto(96,277,'Asistencia',9,bold=True,anchor='center')
        texto(153,239,'Seguimiento de actividad',14,bold=True)
        for y,t,color,longitud in [(262,'Talleres e inscripciones','#9ABCE4',236),(294,'Control de asistencia','#8CCBB6',173)]:
            texto(153,y,t,11,'#52667A'); rect(153,y+16,450,y+22,'#E9EFF5'); rect(153,y+16,153+longitud,y+22,color)
        texto(466,341,'Gráficas ilustrativas',9,'#52667A',anchor='se')

    def _bienvenida(self):
        self._pagina_publica()
        fondo='#F3F7FB'; navy='#153B63'; verde='#236D58'
        self.configure(bg=fondo)
        cabecera=tk.Frame(self,bg='white',padx=28,pady=8,highlightthickness=1,highlightbackground='#D6DFE9')
        cabecera.pack(fill='x')
        marca=tk.Frame(cabecera,bg='white'); marca.pack(side='left')
        try:
            imagen=tk.PhotoImage(data=LOGO_INTEGRADO)
            marca.logo=imagen.subsample(2,2)
            tk.Label(marca,image=marca.logo,bg='white').pack(side='left')
        except Exception:
            l(marca,'CEMSE',23,True,fg=navy).pack(side='left')
        self._boton_portada(cabecera,'Ingresar al sistema  →',self._login).pack(side='right')
        nav=tk.Frame(cabecera,bg='white'); nav.pack(side='right',padx=18)
        canvas, contenido=self._scroll_publico(self,fondo)
        def ir_a(widget):
            self.update_idletasks()
            total=max(1,contenido.winfo_height())
            canvas.yview_moveto(widget.winfo_y()/total)
        hero=tk.Frame(contenido,bg=fondo,padx=28,pady=27); hero.pack(fill='x')
        hero.columnconfigure(0,weight=1,uniform='hero'); hero.columnconfigure(1,weight=1,uniform='hero')
        izq=tk.Frame(hero,bg=fondo); izq.grid(row=0,column=0,sticky='nsew',padx=(0,16))
        l(izq,'━  GESTIÓN EDUCATIVA  ·  CEMSE',10,True,fg='#285D9A').pack(anchor='w',pady=(6,12))
        titulo=l(izq,'Aprender,\nparticipar y',31,True,fg=navy,justify='left'); titulo.pack(anchor='w')
        cierre=l(izq,'crecer juntos.',31,True,fg=verde,justify='left'); cierre.pack(anchor='w')
        desc=l(izq,'Un espacio digital para organizar talleres, gestionar inscripciones y acompañar el aprendizaje de cada participante.',12,fg='#52667A',justify='left',wraplength=420)
        desc.pack(anchor='w',pady=(15,16))
        acciones=tk.Frame(izq,bg=fondo); acciones.pack(fill='x')
        self._boton_portada(acciones,'Acceder a mi cuenta  →',self._login).pack(anchor='w')
        l(izq,'Prototipo académico · La Paz, Bolivia · 2026',9,fg='#52667A',wraplength=400,justify='left').pack(anchor='w',pady=(14,0))
        def ajustar_texto(e):
            ancho=max(100,e.width-4)
            desc.configure(wraplength=ancho)
            # Evita recortes en pantallas con DPI elevado.
            puntos=31 if ancho>=510 else 27 if ancho>=410 else 23
            titulo.configure(font=('Segoe UI',puntos,'bold'),wraplength=ancho)
            cierre.configure(font=('Segoe UI',puntos,'bold'),wraplength=ancho)
        izq.bind('<Configure>',ajustar_texto)
        arte=tk.Canvas(hero,bg='#EDF4FA',highlightthickness=0,height=350,width=1)
        arte.grid(row=0,column=1,sticky='nsew')
        arte.bind('<Configure>',lambda e:self._ilustracion_portada(arte))
        cinta=tk.Frame(contenido,bg=navy,padx=20,pady=11); cinta.pack(fill='x')
        for i,t in enumerate(('✦  Organización de talleres','✦  Seguimiento de asistencia','✦  Acceso según el perfil')):
            cinta.columnconfigure(i,weight=1,uniform='cinta')
            l(cinta,t,10,True,fg='white',wraplength=245).grid(row=0,column=i,sticky='ew',padx=4)
        sistema=tk.Frame(contenido,bg=fondo,padx=28,pady=24); sistema.pack(fill='x')
        l(sistema,'DISEÑADO PARA LA COMUNIDAD EDUCATIVA',9,True,fg=verde).pack(anchor='w')
        l(sistema,'Menos trámites, más aprendizaje.',23,True,fg=navy).pack(anchor='w',pady=(5,4))
        l(sistema,'Conoce las herramientas que reúne nuestro prototipo.',11,fg='#52667A').pack(anchor='w',pady=(0,16))
        funciones=[('01','Talleres y cupos','Actividades, responsables y espacios disponibles.','royal'),
                   ('02','Participantes e inscripciones','Registros y participación en uno o varios talleres.','mint'),
                   ('03','Sesiones y horarios','Clases presenciales y virtuales, fechas y pasantes.','purple'),
                   ('04','Control de asistencia','Entradas, salidas y estados de asistencia por sesión.','yellow'),
                   ('05','Reportes y seguimiento','Gráficas y resultados para apoyar las decisiones.','royal'),
                   ('06','Acceso por roles','Funciones según las responsabilidades de cada perfil.','mint')]
        tarjetas=tk.Frame(sistema,bg=fondo); tarjetas.pack(fill='x')
        for i in range(3): tarjetas.columnconfigure(i,weight=1,uniform='funciones')
        for i,(num,t,d,color) in enumerate(funciones):
            card=tk.Frame(tarjetas,bg='white',padx=14,pady=13,highlightthickness=1,highlightbackground='#D6DFE9')
            card.grid(row=i//3,column=i%3,sticky='nsew',padx=5,pady=5)
            l(card,num,11,True,fg=C[color],bg=C[color+'_light'],padx=9,pady=5).pack(anchor='w')
            a=l(card,t,13,True,fg=navy,justify='left',wraplength=250); a.pack(anchor='w',pady=(8,4))
            b=l(card,d,10,fg='#52667A',justify='left',wraplength=250); b.pack(anchor='w')
            card.bind('<Configure>',lambda e,a=a,b=b:(a.configure(wraplength=max(80,e.width-32)),b.configure(wraplength=max(80,e.width-32))))
        perfiles=tk.Frame(contenido,bg='#FFFFFF',padx=28,pady=25); perfiles.pack(fill='x')
        l(perfiles,'UNA PLATAFORMA, CUATRO PERFILES',9,True,fg=verde).pack(anchor='w')
        l(perfiles,'Tu espacio en el CEMSE.',23,True,fg=navy).pack(anchor='w',pady=(5,15))
        roles=tk.Frame(perfiles,bg='white'); roles.pack(fill='x')
        for i in range(2): roles.columnconfigure(i,weight=1,uniform='perfiles')
        for i,(key,p) in enumerate(PERFILES.items()):
            tinta,pastel,_=TEMAS_ROL[key]
            card=tk.Frame(roles,bg=pastel,padx=16,pady=13)
            card.grid(row=i//2,column=i%2,sticky='nsew',padx=5,pady=5)
            a=l(card,p['icono']+'  '+p['nombre'],14,True,fg=tinta,justify='left',wraplength=350); a.pack(anchor='w')
            b=l(card,p['descripcion'],10,fg=navy,justify='left',wraplength=350); b.pack(anchor='w',pady=(5,9))
            card.bind('<Configure>',lambda e,a=a,b=b:(a.configure(wraplength=max(80,e.width-36)),b.configure(wraplength=max(80,e.width-36))))
            self._boton_portada(card,'Ver acceso  →',lambda r=key:self._login(r),False).pack(anchor='w')
        pie=tk.Frame(contenido,bg=navy,padx=28,pady=18); pie.pack(fill='x')
        self._boton_portada(pie,'Ingresar al sistema  →',self._login,False).pack(side='right')
        l(pie,'La educación nos conecta.',17,True,fg='white').pack(anchor='w')
        l(pie,'Centro de Multiservicios Educativos · Proyecto integrador 2026',9,fg='#DDE8F2',wraplength=500,justify='left').pack(anchor='w',pady=(4,0))
        for t,comando in [('Inicio',lambda:canvas.yview_moveto(0)),('El sistema',lambda:ir_a(sistema)),('Perfiles',lambda:ir_a(perfiles))]:
            tk.Button(nav,text=t,command=comando,bg='white',fg=navy,activebackground='#EAF1F8',font=('Segoe UI',10,'bold'),relief='flat',bd=0,cursor='hand2',padx=7,pady=7).pack(side='left')
        self._boton_portada(acciones,'Conoce el sistema',lambda:ir_a(sistema),False).pack(anchor='w',pady=(6,0))
        canvas.yview_moveto(0)

    def _login(self, rol='administrador'):
        self._pagina_publica()
        cabecera=tk.Frame(self,bg='white',padx=20,pady=8)
        cabecera.pack(fill='x')
        self._boton_portada(cabecera,'←  Volver al inicio',self._bienvenida,False).pack(side='left')
        l(cabecera,'CEMSE  /  Acceso al sistema',11,True,fg='#153B63').pack(side='right')
        _, outer=self._scroll_publico(self,C['bg'])
        left = tk.Frame(outer,bg=C['navy'],width=350,padx=25,pady=28)
        left.pack(side='left',fill='y'); left.pack_propagate(True)
        self._logo(left)
        l(left,'CENTRO DE MULTISERVICIOS\nEDUCATIVOS',11,True,fg=C['sub'],bg=C['navy'],justify='left').pack(anchor='w')
        l(left,'Gestión de talleres\ny asistencias',25,True,fg=C['ink'],bg=C['navy'],justify='left').pack(anchor='w',pady=(38,16))
        l(left,'Una plataforma para organizar las actividades educativas, las sesiones y el seguimiento de los participantes.',12,fg=C['sub'],bg=C['navy'],wraplength=280,justify='left').pack(anchor='w')
        for texto in ('01  ·  Talleres y sesiones','02  ·  Control de permanencia','03  ·  Reportes y seguimiento'):
            l(left,texto,10,True,fg=C['sub'],bg=C['navy']).pack(anchor='w',pady=(18,0))
        l(left,'PROTOTIPO ACADÉMICO  /  HITO 4  /  2026',9,True,fg=C['sub'],bg=C['navy']).pack(side='bottom',anchor='w')
        right = tk.Frame(outer,bg=C['bg'],padx=24,pady=18); right.pack(side='left',fill='both',expand=True)
        l(right,'Bienvenido al CEMSE',24,True,bg=C['bg']).pack(anchor='w')
        l(right,'Selecciona tu perfil e inicia sesión para continuar.',11,fg=C['sub'],bg=C['bg']).pack(anchor='w',pady=(4,15))
        grid = tk.Frame(right,bg=C['bg']); grid.pack(fill='x')
        for col in range(2): grid.columnconfigure(col,weight=1,uniform='roles')
        self.login_rol = tk.StringVar(value='administrador')
        self.login_correo = tk.StringVar()
        self.login_clave = tk.StringVar()
        self.login_error = tk.StringVar()
        self.login_cards = {}
        for i,(key,perfil) in enumerate(PERFILES.items()):
            card = tk.Button(grid,text=perfil['icono']+'  '+perfil['nombre']+'\n'+perfil['descripcion'],font=('Segoe UI',10,'bold'),justify='left',anchor='w',wraplength=245,padx=14,pady=12,bg='white',fg=C['ink'],activebackground=C['royal_light'],relief='flat',bd=0,highlightthickness=2,cursor='hand2',command=lambda r=key:self._elegir_rol(r))
            card.grid(row=i//2,column=i%2,sticky='nsew',padx=(0,10),pady=(0,9)); self.login_cards[key]=card
            card.bind('<Configure>',lambda e,c=card:c.configure(wraplength=max(100,e.width-34)))
        form=caja(right,22,17); form.pack(fill='x',pady=(7,0))
        self.login_title = l(form,'',15,True); self.login_title.pack(anchor='w',pady=(0,9))
        l(form,'Correo electrónico',10,True).pack(anchor='w')
        email=tk.Entry(form,textvariable=self.login_correo,font=('Segoe UI',11),bg=C['soft'],fg=C['ink'],relief='flat',highlightthickness=1,highlightbackground=C['line']); email.pack(fill='x',ipady=7,pady=(4,10))
        l(form,'Contraseña',10,True).pack(anchor='w')
        fila=tk.Frame(form,bg=C['surface']); fila.pack(fill='x',pady=(4,4))
        password=tk.Entry(fila,textvariable=self.login_clave,show='●',font=('Segoe UI',11),bg=C['soft'],fg=C['ink'],relief='flat',highlightthickness=1,highlightbackground=C['line']); password.pack(side='left',fill='x',expand=True,ipady=7)
        mostrar=tk.BooleanVar(value=False)
        tk.Checkbutton(fila,text='Mostrar',variable=mostrar,command=lambda:password.configure(show='' if mostrar.get() else '●'),bg='white',activebackground='white',fg=C['sub']).pack(side='left',padx=8)
        tk.Label(form,textvariable=self.login_error,bg='white',fg=C['red'],font=('Segoe UI',9),anchor='w').pack(fill='x')
        self.login_boton=boton(form,'Iniciar sesión  →',self._entrar)
        self.login_boton.pack(fill='x',pady=(5,0))
        l(right,'Usa una cuenta registrada y activa para acceder al sistema.',9,fg=C['sub'],bg=C['bg'],wraplength=620,justify='left').pack(anchor='w',pady=(12,0))
        self._elegir_rol(rol)
        self.bind('<Return>',lambda event:self._entrar())
        email.focus_set()

    def _elegir_rol(self,rol):
        self.login_rol.set(rol)
        tinta,pastel,_=TEMAS_ROL[rol]
        self.login_title.configure(text='Acceso · '+PERFILES[rol]['nombre'],fg=tinta)
        self.login_boton.configure(bg=pastel,fg=tinta,activebackground=pastel,activeforeground=tinta)
        for key,card in self.login_cards.items():
            activo = key == rol
            color,fondo,_=TEMAS_ROL[key]
            card.configure(bg=fondo,fg=color,activebackground=fondo,activeforeground=color,highlightbackground=color if activo else C['line'],highlightcolor=color,relief='solid' if activo else 'flat',bd=1 if activo else 0)
        self.login_correo.set(''); self.login_clave.set(''); self.login_error.set('')

    def _entrar(self):
        rol=self.login_rol.get(); correo=self.login_correo.get(); clave=self.login_clave.get()
        if not correo.strip() or not clave:
            self.login_error.set('Introduce el correo y la contraseña.'); return False
        try:
            self.db.conectar(**self._conf_con_password(), contrasena=environ.get('CEMSE_DB_PASSWORD'))
            cuenta = autenticar(self.db, rol, correo, clave)
            if cuenta:
                self.db.auditar('INICIAR_SESION','acceso',descripcion='Acceso correcto',actor=cuenta)
                self.db.actor=cuenta
            else:
                self.db.auditar('INICIAR_SESION','acceso',descripcion='Credenciales o vínculo no válidos',resultado='FALLIDO',actor={'correo':correo.strip().lower(),'rol':rol})
        except Exception as e:
            self.db.cerrar(); self.conectado=False
            if rol=='administrador':
                self.login_error.set('No se pudo conectar o verificar las tablas. Revisa XAMPP.')
                self._error(e, tecnico=True)
            else:
                self.login_error.set('El sistema no está disponible. Contacta al administrador.')
            return False
        if not cuenta:
            self.db.cerrar(); self.conectado=False
            self.login_error.set('Cuenta incorrecta, inactiva o sin vínculo válido.'); return False
        self.cuenta=cuenta; self.rol=cuenta['rol']; self.correo_sesion=cuenta['correo']; self.conectado=True
        self.nombre_sesion=cuenta.get('nombre_completo') or PERFILES[self.rol]['nombre']
        self.login_clave.set('')
        self.unbind_all('<MouseWheel>')
        self.unbind('<Return>')
        for widget in self.winfo_children(): widget.destroy()
        self._tema_rol(self.rol)
        self._tema_pagina('inicio')
        self._layout(); self.mostrar('inicio')
        return True

    def _cerrar_sesion(self):
        if self.conectado and self.db.actor:
            try: self.db.auditar('CERRAR_SESION','acceso',descripcion='Cierre de sesión')
            except Exception: messagebox.showwarning('Auditoría','No se pudo registrar el cierre de sesión.',parent=self)
        self._bienvenida()

    def _nav_permitida(self,pagina):
        return any(key==pagina for _,key,_ in NAV_PERFIL.get(self.rol,[]))

    def _inicio_perfil(self):
        body=self._body(); self._demo_notice(body)
        perfil=PERFILES[self.rol]
        hero=tk.Frame(body,bg=C['navy2'],padx=25,pady=24); hero.pack(fill='x',pady=(0,20))
        l(hero,'TU ESPACIO CEMSE',10,True,fg=C['accent'],bg=C['navy2']).pack(anchor='w')
        l(hero,'Bienvenido/a, '+self.nombre_sesion,22,True,fg=C['ink'],bg=C['navy2'],wraplength=650,justify='left').pack(anchor='w',pady=6)
        l(hero,perfil['nombre'],11,True,fg=C['accent'],bg=C['navy2']).pack(anchor='w',pady=(0,5))
        l(hero,perfil['descripcion'],11,fg=C['sub'],bg=C['navy2']).pack(anchor='w')
        seccion(body,'Tus módulos','Accede a las funciones previstas para este perfil.',bg='bg').pack(fill='x',pady=(0,14))
        grid=tk.Frame(body,bg=C['bg']); grid.pack(fill='x')
        for i in range(2): grid.columnconfigure(i,weight=1,uniform='modulos')
        for i,(nombre,key,icono) in enumerate(NAV_PERFIL[self.rol][1:]):
            card=caja(grid,16,16); card.grid(row=i//2,column=i%2,sticky='nsew',padx=(0,12),pady=(0,12))
            tinta,pastel,_=tema_modulo(key,self.rol)
            card.configure(bg=pastel,highlightbackground=pastel)
            l(card,icono+'  '+nombre,12,True,fg=tinta).pack(anchor='w')
            desc=VISTAS_PERFIL.get(key,('Registro y revisión de asistencia por sesión.',[]))[0]
            l(card,desc,10,fg=C['sub'],wraplength=290,justify='left').pack(anchor='w',pady=(6,10))
            boton(card,'Abrir módulo →',lambda k=key:self.mostrar(k),quiet=True,pady=7).pack(anchor='w')

    def _vista_perfil(self,pagina):
        body=self._body(); self._demo_notice(body)
        nombre=next(n for n,k,_ in NAV_PERFIL[self.rol] if k==pagina)
        desc,cols=VISTAS_PERFIL[pagina]
        panel=caja(body,22,20); panel.pack(fill='both',expand=True)
        seccion(panel,nombre,desc).pack(fill='x',pady=(0,18))
        if pagina=='mi_perfil':
            try:
                datos, talleres = informacion_personal(self.db,self.cuenta)
                self._mostrar_datos_personales(panel,datos,talleres)
            except Exception as e: self._error(e)
            return
        tree=self._tree(panel,cols,height=11)
        try:
            filas=datos_perfil(self.db,self.cuenta,pagina)
            for n,r in enumerate(filas): tree.insert('', 'end',values=[formato(r.get(c)) for c in cols],tags=('pair',) if n%2 else ())
            l(panel,f'{len(filas)} registro(s) vinculados a tu cuenta.',10,fg=C['sub']).pack(anchor='w',pady=(15,0))
        except Exception as e: self._error(e)

    def _mostrar_datos_personales(self,panel,datos,talleres):
        hero=tk.Frame(panel,bg=C['accent_light'],padx=20,pady=17)
        hero.pack(fill='x',pady=(0,20))
        l(hero,datos['Nombre completo'],21,True,bg=C['accent_light'],wraplength=650,justify='left').pack(anchor='w')
        l(hero,datos['Perfil'],11,True,fg=C['accent'],bg=C['accent_light']).pack(anchor='w',pady=(4,0))
        grid=tk.Frame(panel,bg=C['surface']);grid.pack(fill='x')
        for i in range(2): grid.columnconfigure(i,weight=1,uniform='perfil')
        campos=[(k,v) for k,v in datos.items() if k not in ('Nombre completo','Perfil')]
        for i,(titulo,valor) in enumerate(campos):
            item=tk.Frame(grid,bg=C['surface']);item.grid(row=i//2,column=i%2,sticky='nw',padx=(0,18),pady=(0,15))
            l(item,titulo,10,True,fg=C['sub']).pack(anchor='w')
            l(item,str(valor),12,True,wraplength=280,justify='left').pack(anchor='w',pady=(4,0))
        seccion(panel,'Mis talleres','Actividades vinculadas a tu cuenta.').pack(fill='x',pady=(12,10))
        if not talleres:
            l(panel,'No tienes talleres vinculados.',10,fg=C['sub']).pack(anchor='w')
        for taller in talleres:
            fila=tk.Frame(panel,bg=C['soft'],padx=14,pady=10);fila.pack(fill='x',pady=(0,5))
            l(fila,taller,11,True,bg=C['soft'],wraplength=650,justify='left').pack(anchor='w')

    def _conf_con_password(self):
        return {'host':self.configuracion['host'],'puerto':int(self.configuracion['puerto']),
                'usuario':self.configuracion['usuario'],'base':self.configuracion['base']}

    def _tema_rol(self, rol):
        tinta,pastel,fondo=TEMAS_ROL[rol]
        C.update(navy=fondo,navy2=pastel,side_text=tinta)

    def _tema_pagina(self, pagina):
        tinta,pastel,fondo=tema_modulo(pagina,self.rol)
        C.update(accent=tinta,accent_light=pastel,accent_bg=fondo,bg=fondo,soft=fondo,line='#D6DFE9')
        self.configure(bg=fondo)
        self._style()

    def _style(self):
        style=ttk.Style(self)
        style.theme_use('clam')
        style.configure('Cemse.Treeview',background='#FFFFFF',fieldbackground='#FFFFFF',
                        foreground=C['ink'],font=('Segoe UI',10),rowheight=40,borderwidth=0)
        style.configure('Cemse.Treeview.Heading',background=C['accent_light'],foreground=C['accent'],
                        font=('Segoe UI',9,'bold'),borderwidth=0,relief='flat',padding=(11,13))
        style.map('Cemse.Treeview',background=[('selected',C['accent_light'])],foreground=[('selected',C['ink'])])
        style.configure('TCombobox',fieldbackground='white',padding=9,font=('Segoe UI',10),foreground=C['ink'],arrowcolor=C['accent'])
        style.map('TCombobox',fieldbackground=[('readonly','#FFFFFF')],foreground=[('readonly',C['ink'])])
        style.configure('Cemse.Vertical.TScrollbar',background=C['royal_light'])

    def _layout(self):
        self.sidebar=tk.Frame(self,bg=C['navy'],width=254)
        self.sidebar.pack(side='left',fill='y')
        self.sidebar.pack_propagate(False)
        logo_holder=tk.Frame(self.sidebar,bg='white',height=145,padx=6,pady=9)
        logo_holder.pack(fill='x',padx=12,pady=(14,8))
        logo_holder.pack_propagate(False)
        self.logo_image=None
        try:
            logo_oficial = ROOT / 'assets' / 'logo_cemse.png'
            logo_recreado = ROOT / 'assets' / 'logo_cemse_recreado.png'
            if logo_oficial.is_file():
                img=tk.PhotoImage(file=str(logo_oficial))
            elif logo_recreado.is_file():
                img=tk.PhotoImage(file=str(logo_recreado))
            else:
                img=tk.PhotoImage(data=LOGO_INTEGRADO)
            self.logo_image=img.subsample(2,2) if img.width()<=440 else img.subsample(max(2,(img.width()+185)//186),max(2,(img.width()+185)//186))
            tk.Label(logo_holder,image=self.logo_image,bg='white').pack(anchor='w',pady=(0,2))
        except Exception:
            l(logo_holder,'CEMSE',29,True,fg=C['ink'],bg='white').pack(anchor='w')
        l(logo_holder,'CONTROL DE TALLERES',10,True,fg=C['ink'],bg='white').pack(anchor='w')
        l(logo_holder,'PROTOTIPO ACADÉMICO  •  2026',8,fg=C['side_text'],bg='white').pack(anchor='w',pady=(3,0))
        self.side_list=tk.Frame(self.sidebar,bg=C['navy'])
        self.side_list.pack(fill='both',expand=True,pady=(2,4))
        self.nav_buttons={}
        for nombre,clave,icono in NAV_PERFIL[self.rol]:
            frame=tk.Frame(self.side_list,bg=C['navy'])
            frame.pack(fill='x',padx=10,pady=1)
            btn=tk.Button(frame,text=f'  {icono}     {nombre}',anchor='w',
                           command=lambda c=clave:self.mostrar(c),bg=C['navy'],fg=C['side_text'],
                           activebackground=C['navy2'],activeforeground='white',bd=0,relief='flat',
                           highlightthickness=0,cursor='hand2',padx=12,pady=4,font=('Segoe UI',10))
            btn.pack(fill='x')
            self.nav_buttons[clave]=btn
        bottom=tk.Frame(self.sidebar,bg=C['navy2'],padx=19,pady=13)
        bottom.pack(fill='x')
        if self.rol!='administrador':
            l(bottom,self.nombre_sesion,10,True,fg=C['ink'],bg=C['navy2'],wraplength=212,justify='left').pack(anchor='w')
        l(bottom,PERFILES[self.rol]['nombre'],10,True,fg=C['ink'],bg=C['navy2']).pack(anchor='w')
        l(bottom,self.correo_sesion,8,fg=C['sub'],bg=C['navy2'],wraplength=212,justify='left').pack(anchor='w',pady=(3,0))
        boton(bottom,'Cerrar sesión',self._cerrar_sesion,quiet=True,pady=5).pack(fill='x',pady=(8,0))
        if self.rol=='administrador':
            l(bottom,'Python · Tkinter · MariaDB',9,fg=C['sub'],bg=C['navy2']).pack(anchor='w',pady=(3,0))
        self.right=tk.Frame(self,bg=C['bg'])
        self.right.pack(side='left',fill='both',expand=True)
        # Altura natural: evita cortar el subtítulo con el escalado de Windows.
        self.top=tk.Frame(self.right,bg=C['surface'],highlightthickness=1,highlightbackground=C['line'])
        self.top.pack(fill='x')
        self.top.columnconfigure(0,weight=1)
        top_text=tk.Frame(self.top,bg=C['surface'])
        top_text.grid(row=0,column=0,sticky='ew',padx=(32,12),pady=20)
        self.page_title=l(top_text,'Panel general',19,True,anchor='w',justify='left',wraplength=350)
        self.page_title.pack(fill='x')
        self.page_sub=l(top_text,'Resumen y gestión de actividades educativas',10,fg=C['sub'],anchor='w',justify='left',wraplength=350)
        self.page_sub.pack(fill='x',pady=(5,0))
        def ajustar_encabezado(event):
            ancho=max(1,event.width)
            for etiqueta in (self.page_title,self.page_sub):
                if int(etiqueta.cget('wraplength')) != ancho:
                    etiqueta.configure(wraplength=ancho)
        top_text.bind('<Configure>',ajustar_encabezado)
        top_actions=tk.Frame(self.top,bg=C['surface'])
        top_actions.grid(row=0,column=1,sticky='e',padx=(8,24),pady=14)
        self.connection_label=l(top_actions,'',10,True,fg=C['yellow'])
        self.connection_label.pack(side='left',padx=(0,16 if self.rol=='administrador' else 0))
        self._actualizar_estado_conexion()
        if self.rol=='administrador':
            boton(top_actions,'⚙  Conexión',lambda:self.mostrar('config'),quiet=True).pack(side='left')
        self.content_outer=tk.Frame(self.right,bg=C['bg'])
        self.content_outer.pack(fill='both',expand=True)
        self.scroll=tk.Canvas(self.content_outer,bg=C['bg'],highlightthickness=0,bd=0)
        self.scrolly=ttk.Scrollbar(self.content_outer,orient='vertical',command=self.scroll.yview)
        self.scroll.configure(yscrollcommand=self.scrolly.set)
        self.scrolly.pack(side='right',fill='y')
        self.scroll.pack(side='left',fill='both',expand=True)
        self.content=tk.Frame(self.scroll,bg=C['bg'])
        self.content_id=self.scroll.create_window((0,0),window=self.content,anchor='nw')
        self.scroll.bind('<Configure>',lambda e:self.scroll.itemconfigure(self.content_id,width=e.width))
        self.content.bind('<Configure>',lambda e:self.scroll.configure(scrollregion=self.scroll.bbox('all')))
        self.bind_all('<MouseWheel>',self._wheel)

    def _wheel(self,event):
        if isinstance(self.focus_get(),(ttk.Combobox,ttk.Treeview,tk.Text)): return
        if self.scroll.winfo_exists(): self.scroll.yview_scroll(int(-1*(event.delta/120)),'units')

    def _clear(self):
        for w in self.content.winfo_children(): w.destroy()
        self.scroll.yview_moveto(0)

    def mostrar(self,pagina):
        if not self._nav_permitida(pagina):
            return False
        self.pagina=pagina
        self._clear()
        self._tema_pagina(pagina)
        for widget in (self.right,self.content_outer,self.scroll,self.content):
            widget.configure(bg=C['bg'])
        self.top.configure(highlightbackground=C['accent_light'])
        for clave,btn in self.nav_buttons.items():
            selected=clave==pagina
            tinta,pastel,_=tema_modulo(clave,self.rol)
            btn.configure(bg=pastel,fg=tinta,activebackground=pastel,activeforeground=tinta,
                          relief='solid' if selected else 'flat',bd=1 if selected else 0,
                          font=('Segoe UI',10,'bold' if selected else 'normal'))
        title = {'inicio':'Panel general','control':'Control de asistencia','reportes':'Reportes y estadísticas',
                 'config':'Configuración de conexión','auditoria':'Auditoría del sistema'}.get(pagina,SCHEMAS.get(pagina,{}).get('title','CEMSE'))
        sub = {'inicio':'Información y resultados de la gestión educativa',
               'control':'Registra la entrada, salida y revisión de cada participante',
               'reportes':'Consulta resultados por taller, sesión y estado',
               'config':'Verifica las once tablas de XAMPP','auditoria':'Historial de accesos y operaciones del sistema'}.get(pagina,SCHEMAS.get(pagina,{}).get('subtitle',''))
        if self.rol!='administrador':
            title=next(n for n,k,_ in NAV_PERFIL[self.rol] if k==pagina)
            sub=VISTAS_PERFIL.get(pagina,(PERFILES[self.rol]['descripcion'],[]))[0]
        self.page_title.configure(text=title,fg=C['accent'])
        self.page_sub.configure(text=sub)
        self._actualizar_estado_conexion()
        if pagina=='inicio':
            if self.rol=='administrador': self._inicio()
            else: self._inicio_perfil()
        elif pagina in VISTAS_PERFIL: self._vista_perfil(pagina)
        elif pagina in SCHEMAS: self._tabla(pagina)
        elif pagina=='control': self._control()
        elif pagina=='reportes': self._reportes()
        elif pagina=='config': self._config()
        elif pagina=='auditoria': self._auditoria()

    def _actualizar_estado_conexion(self):
        if self.rol=='administrador':
            texto='Base de datos conectada' if self.conectado else 'Sin conexión'
        elif self.rol=='participante':
            texto='Sesión activa' if self.conectado else 'Sesión no disponible'
        else:
            texto='Sistema en línea' if self.conectado else 'Sistema no disponible'
        self.connection_label.configure(text='●  '+texto,
                                        fg=C['mint'] if self.conectado else '#B57C15')

    def _body(self):
        b=tk.Frame(self.content,bg=C['bg'])
        b.pack(fill='both',expand=True,padx=32,pady=26)
        return b

    def _demo_notice(self,body):
        if self.conectado:return
        if self.rol!='administrador':
            banner=tk.Frame(body,bg=C['yellow_light'],padx=17,pady=12); banner.pack(fill='x',pady=(0,17))
            l(banner,'Sistema no disponible. Contacta al administrador para continuar.',10,True,fg='#96610A',bg=C['yellow_light'],wraplength=650,justify='left').pack(anchor='w')
            return
        banner=tk.Frame(body,bg=C['yellow_light'],padx=17,pady=12)
        banner.pack(fill='x',pady=(0,17))
        l(banner,'◉  SIN CONEXIÓN · Los registros están vacíos. Conecta MariaDB para guardar tus datos.',10,True,
          fg='#96610A',bg=C['yellow_light']).pack(side='left')
        tk.Button(banner,text='Conectar XAMPP ›',command=lambda:self.mostrar('config'),bg=C['yellow_light'],
                  fg='#96610A',relief='flat',cursor='hand2',font=('Segoe UI',10,'bold')).pack(side='right')

    def _datos(self,tabla,texto=''):
        if not self.conectado: return []
        if tabla in ('pasantes','encargados'):
            return self.db.registros_personal(tabla,texto)
        return self.db.registros(tabla,texto)

    def _talleres(self):
        return self._datos('talleres')

    def _contar(self,tabla):
        return self.db.contar(tabla) if self.conectado else 0

    def _metric(self,frame,name,value,desc,color):
        card=caja(frame,21,18,bg=color+'_light')
        card.pack(side='left',fill='both',expand=True,padx=(0,13))
        l(card,name.upper(),9,True,fg=C['sub']).pack(anchor='w')
        l(card,str(value),31,True,fg=C[color]).pack(anchor='w',pady=(5,2))
        l(card,desc,9,fg=C['sub']).pack(anchor='w')

    def _inicio(self):
        body=self._body()
        self._demo_notice(body)
        hero=tk.Frame(body,bg=C['accent_light'],height=164,padx=27,pady=22)
        hero.pack(fill='x',pady=(0,20))
        hero.pack_propagate(False)
        left=tk.Frame(hero,bg=C['accent_light'])
        left.pack(side='left',fill='y')
        l(left,'BIENVENIDO AL SISTEMA',9,True,fg=C['accent'],bg=C['accent_light']).pack(anchor='w')
        l(left,'Gestión inteligente de talleres',22,True,fg=C['ink'],bg=C['accent_light']).pack(anchor='w',pady=(8,5))
        l(left,'Participantes, sesiones y asistencias en un solo lugar.',10,fg=C['sub'],bg=C['accent_light']).pack(anchor='w')
        boton(hero,'Ir a control de asistencias  →',lambda:self.mostrar('control'),color='royal').pack(side='right',anchor='center',padx=(18,0))
        row=tk.Frame(body,bg=C['bg'])
        row.pack(fill='x',pady=(0,21))
        try:
            n_part=self._contar('participantes')
            n_tal=self._contar('talleres')
            n_ses=self._contar('sesiones')
            n_ins=self._contar('inscripciones')
        except Exception as e:
            self._error(e);n_part=n_tal=n_ses=n_ins='—'
        for n,v,d,c in [('Participantes',n_part,'Personas registradas','royal'),
                        ('Talleres',n_tal,'Actividades organizadas','mint'),
                        ('Sesiones',n_ses,'Clases programadas','purple'),
                        ('Inscripciones',n_ins,'Registros vinculados','yellow')]:
            self._metric(row,n,v,d,c)
        title=seccion(body,'Un vistazo a la actividad','Gráficas de las asistencias registradas y próximos movimientos.',bg='bg')
        title.pack(fill='x',pady=(0,14))
        two=tk.Frame(body,bg=C['bg'])
        two.pack(fill='x')
        left_chart=caja(two,17,15)
        left_chart.pack(side='left',fill='both',expand=True,padx=(0,10))
        l(left_chart,'Estado de asistencias',13,True).pack(anchor='w')
        l(left_chart,'Distribución por estado',9,fg=C['sub']).pack(anchor='w',pady=(3,12))
        right_chart=caja(two,17,15)
        right_chart.pack(side='left',fill='both',expand=True,padx=(10,0))
        l(right_chart,'Talleres registrados',13,True).pack(anchor='w')
        l(right_chart,'Comparación rápida de actividades',9,fg=C['sub']).pack(anchor='w',pady=(3,12))
        try: report=self.db.informe() if self.conectado else []
        except Exception as e: report=[]; self._error(e)
        stats=Counter(x['estado'] for x in report)
        pie=tk.Canvas(left_chart,height=210,bg=C['surface'],highlightthickness=0)
        pie.pack(fill='x')
        self._anillo(pie,stats)
        bars=tk.Canvas(right_chart,height=210,bg=C['surface'],highlightthickness=0)
        bars.pack(fill='x')
        self._barras(bars,Counter(x['taller'] for x in report))
        shortcuts=seccion(body,'Accesos rápidos','Realiza las operaciones más frecuentes desde aquí.',bg='bg')
        shortcuts.pack(fill='x',pady=(22,13))
        q=tk.Frame(body,bg=C['bg'])
        q.pack(fill='x')
        for txt,key,col in [('＋  Nuevo participante','participantes','royal'),('▤  Inscripciones','inscripciones','mint'),
                            ('◷  Control de asistencia','control','purple'),('▥  Ver reportes','reportes','yellow')]:
            f=caja(q,15,16);f.pack(side='left',fill='both',expand=True,padx=(0,10))
            l(f,txt,11,True).pack(anchor='w',pady=(0,10))
            boton(f,'Abrir módulo →',lambda x=key:self.mostrar(x),color=col).pack(anchor='w')

    def _anillo(self,canvas,states):
        # Solo dibujo con Tkinter.Canvas; no depende de matplotlib.
        colors={'PRESENTE':'#94D6BB','AUSENTE':'#F1A7B4','PENDIENTE':'#F3D68D',
                'OBSERVADO':'#C6B2E9','SIN REGISTRAR':'#D9E3ED'}
        total=sum(states.values())
        canvas.create_oval(27,18,185,176,fill=C['royal_light'] if total else C['soft'],outline=C['line'] if not total else '')
        a=90
        for name,n in states.items():
            extent=(n/total*360) if total else 0
            if extent:
                canvas.create_arc(27,18,185,176,start=a,extent=extent,
                                  fill=colors.get(name,C['royal']),outline=C['surface'],width=2)
                a+=extent
        canvas.create_oval(72,63,140,131,fill=C['surface'],outline='')
        canvas.create_text(106,94,text=str(total),fill=C['ink'],font=('Segoe UI',18,'bold'))
        canvas.create_text(106,112,text='registros',fill=C['sub'],font=('Segoe UI',8))
        x=223;y=31
        for name in ('PRESENTE','AUSENTE','PENDIENTE','OBSERVADO','SIN REGISTRAR'):
            canvas.create_oval(x,y,x+10,y+10,fill=colors[name],outline='')
            canvas.create_text(x+17,y+5,text=f'{name}: {states.get(name,0)}',anchor='w',fill=C['ink'],font=('Segoe UI',9))
            y+=31

    def _barras(self,canvas,groups):
        vals=sorted(groups.items(),key=lambda x:x[1],reverse=True)[:5]
        if not vals:
            canvas.create_text(140,100,text='Aún no hay registros.',fill=C['sub'],font=('Segoe UI',11));return
        maxi=max(v for _,v in vals) or 1
        for i,(name,n) in enumerate(vals):
            y=26+i*36
            canvas.create_text(9,y+8,text=name[:25],anchor='w',fill=C['ink'],font=('Segoe UI',9))
            canvas.create_rectangle(180,y+3,450,y+19,fill=C['royal_light'],outline='')
            canvas.create_rectangle(180,y+3,180+270*n/maxi,y+19,fill='#A9C8ED',outline='')
            canvas.create_text(460,y+11,text=str(n),anchor='w',fill=C['sub'],font=('Segoe UI',9,'bold'))

    def _tree(self,parent,columnas,table_name=None,height=12):
        frame=tk.Frame(parent,bg=C['surface'])
        frame.pack(fill='both',expand=True)
        tree=ttk.Treeview(frame,columns=columnas,show='headings',height=height,selectmode='browse',style='Cemse.Treeview')
        vs=ttk.Scrollbar(frame,orient='vertical',command=tree.yview)
        hs=ttk.Scrollbar(frame,orient='horizontal',command=tree.xview)
        tree.configure(yscrollcommand=vs.set,xscrollcommand=hs.set)
        vs.pack(side='right',fill='y');hs.pack(side='bottom',fill='x');tree.pack(side='left',fill='both',expand=True)
        for c in columnas:
            label=label_campo(table_name,c) if table_name else c.replace('_',' ').title()
            es_fk=bool(table_name and c in FKS[table_name])
            wide=es_fk or c in ('nombre','participante','taller','talleres_asignados','observaciones','enlace_virtual','descripcion','pasante','lugar')
            tree.heading(c,text=label)
            ancho=390 if es_fk and c in ('id_inscripcion','id_sesion') else 265 if es_fk else 220 if wide else 145
            if c == 'talleres_asignados': ancho=300
            if c == 'ci': ancho=185
            if c in ('nombres','apellido_paterno','apellido_materno'): ancho=145
            minimo=ancho if es_fk or c=='talleres_asignados' else 150 if c in ('hora_entrada','hora_salida','ci') else 105
            if table_name == 'talleres' and c in ('cupo_maximo','inscritos','cupos_disponibles'):
                ancho = {'cupo_maximo':115, 'inscritos':90, 'cupos_disponibles':135}[c]
                tree.column(c,anchor='center',width=ancho,minwidth=ancho,stretch=False)
            else:
                tree.column(c,anchor='w',width=max(ancho,minimo),minwidth=minimo,stretch=wide)
        tree.tag_configure('pair',background=C['soft'])
        tree.tag_configure('cancelado',background='#FBE1E6',foreground='#A4384D')
        tree.tag_configure('fallido',background='#FBE1E6',foreground='#A4384D')
        return tree

    def _tabla(self,tabla):
        if self.rol!='administrador': return
        self._tabla_actual=tabla
        body=self._body();self._demo_notice(body)
        card=caja(body,23,19)
        card.pack(fill='x',pady=(0,17))
        header=tk.Frame(card,bg=C['surface']);header.pack(fill='x')
        left=seccion(header,SCHEMAS[tabla]['title'],SCHEMAS[tabla]['subtitle'])
        left.pack(side='left')
        boton(header,'＋  Nuevo registro',lambda:self._modal_form(tabla),color='royal').pack(side='right')
        row=tk.Frame(body,bg=C['bg']);row.pack(fill='x',pady=(0,13))
        l(row,'Buscar',10,True,bg=C['bg']).pack(side='left',padx=(0,12))
        self.search_var=tk.StringVar()
        entry=tk.Entry(row,textvariable=self.search_var,relief='flat',bg=C['surface'],fg=C['ink'],
                        font=('Segoe UI',11),highlightthickness=1,highlightbackground=C['line'],width=24)
        entry.pack(side='left',ipady=7)
        # Búsqueda automática con una breve espera, además de Buscar y Enter.
        pendiente=[None]
        def cancelar_busqueda():
            if pendiente[0] is not None:
                entry.after_cancel(pendiente[0]);pendiente[0]=None
        def buscar():
            cancelar_busqueda()
            if entry.winfo_exists() and self.pagina==tabla:
                self._cargar_tabla(tabla)
        def programar(*_):
            cancelar_busqueda()
            pendiente[0]=entry.after(350,buscar)
        self.search_var.trace_add('write',programar)
        entry.bind('<Destroy>',lambda e:cancelar_busqueda(),add='+')
        boton(row,'Buscar',buscar,quiet=True,padx=12).pack(side='left',padx=6)
        boton(row,'Actualizar',buscar,quiet=True,padx=12).pack(side='left')
        boton(row,'Limpiar',lambda:(self.search_var.set(''),buscar()),quiet=True,padx=12).pack(side='left',padx=(6,0))
        entry.bind('<Return>',lambda e:buscar())
        self.search_status=l(body,'',10,fg=C['sub'],bg=C['bg'])
        self.search_status.pack(anchor='w',pady=(0,6))
        ayudas={
            'sesiones':'Busca por taller, pasante, fecha, modalidad o lugar.',
            'inscripciones':'Busca por participante, taller o estado.',
            'asistencias':'Busca por participante, taller, fecha, pasante o estado.',
            'participantes':'Busca por nombre, apellidos, carnet, teléfono o estado.',
            'instituciones':'Busca por nombre o sigla.',
        }
        if tabla in ayudas:
            l(body,ayudas[tabla],9,fg=C['sub'],bg=C['bg']).pack(anchor='w',pady=(0,6))
        if tabla in ('pasantes','encargados'):
            ayuda='Busca por nombre, institución o taller.' if tabla=='pasantes' else 'Busca por nombre, cargo o taller.'
            l(body,ayuda,10,fg=C['sub'],bg=C['bg']).pack(anchor='w',pady=(0,8))
        if tabla == 'talleres':
            l(body,'Cupo referencial: superar el máximo no bloquea la inscripción. Las filas rojas son talleres cancelados.',
              10,fg=C['sub'],bg=C['bg'],wraplength=660,justify='left').pack(anchor='w',pady=(0,4))
            l(body,'Cerrado: taller finalizado o cancelado. Desliza la tabla para ver encargado y fechas.',
              9,fg=C['sub'],bg=C['bg'],wraplength=660,justify='left').pack(anchor='w',pady=(0,8))
        actions=tk.Frame(body,bg=C['bg'])
        actions.pack(fill='x',pady=(0,12))
        boton(actions,'✎ Editar',lambda:self._editar(tabla),color='royal',padx=12).pack(side='left',padx=(0,8))
        boton(actions,'Cancelar taller' if tabla=='talleres' else 'Eliminar seleccionado',lambda:self._eliminar(tabla),color='red',padx=12).pack(side='left',padx=(0,8))
        if tabla=='talleres':
            boton(actions,'Reactivar taller',self._reactivar_taller,color='mint',padx=12).pack(side='left',padx=(0,8))
        if tabla in ('pasantes','encargados'):
            boton(actions,'Ver sesiones y horarios',lambda:self._ver_horarios_personal(tabla),quiet=True,padx=12).pack(side='left')
        rows=caja(body,10,10)
        rows.pack(fill='both',expand=True)
        cols=VISIBLE[tabla]
        self.grid_tabla=self._tree(rows,cols,tabla,13)
        self.grid_tabla.bind('<Double-1>',lambda e:self._editar(tabla))
        self.table_count=l(body,'',9,fg=C['sub'],bg=C['bg'])
        self.table_count.pack(anchor='e',pady=(8,0))
        self._cargar_tabla(tabla)

    def _limpiar_busqueda(self,tabla):
        self.search_var.set('')
        self._cargar_tabla(tabla)

    def _cargar_tabla(self,tabla):
        etiquetas={}
        error=False
        try:
            if tabla == 'talleres' and self.conectado:
                self._registros=self.db.registros_talleres(self.search_var.get())
            else:
                self._registros=self._datos(tabla,self.search_var.get())
            if self.conectado: etiquetas=self.db.etiquetas_visibles(tabla,self._registros)
        except Exception as e: self._error(e);self._registros=[];error=True
        for item in self.grid_tabla.get_children(): self.grid_tabla.delete(item)
        for n,row in enumerate(self._registros):
            valores=[]
            for k in VISIBLE[tabla]:
                if k in FKS[tabla]:
                    valor=etiquetas.get(k,{}).get(str(row.get(k)), 'Sin referencia disponible')
                elif k=='talleres_asignados':
                    valor=str(row.get(k) or '')
                elif tabla=='talleres' and k=='cupo_maximo' and not row.get(k):
                    valor='Sin límite'
                else:
                    valor=formato(row.get(k))
                valores.append(valor)
            self.grid_tabla.insert('', 'end', iid=str(row[SCHEMAS[tabla]['pk']]),
                values=valores,tags=('cancelado',) if tabla=='talleres' and row.get('estado')=='CANCELADO' else ('pair',) if n%2 else ())
        self.grid_tabla.xview_moveto(0)
        self.grid_tabla.yview_moveto(0)
        cantidad=len(self._registros)
        self.table_count.configure(text=f'{cantidad} registro(s) mostrados')
        if error:
            mensaje='No se pudo consultar la información.'
        elif not self.conectado:
            mensaje='Sin conexión.'
        elif self.search_var.get().strip():
            mensaje=f'{cantidad} coincidencia(s).' if cantidad else 'No se encontraron coincidencias. Prueba otro término o pulsa Limpiar.'
        else:
            mensaje=f'{cantidad} registro(s) mostrados.'
        self.search_status.configure(text=mensaje)

    def _seleccionado(self,tabla):
        sel=self.grid_tabla.selection()
        if not sel:
            messagebox.showwarning('Seleccionar registro','Selecciona una fila de la tabla.');return None
        return int(sel[0])

    def _ver_horarios_personal(self,tabla):
        if self.rol!='administrador' or tabla not in ('pasantes','encargados'): return
        if not self.conectado:
            self._requiere_conexion(); return
        identidad=self._seleccionado(tabla)
        if identidad is None: return
        try:
            persona=self.db.registro(tabla,identidad)
            if not persona:
                messagebox.showwarning('Registro no encontrado','El registro ya no existe.',parent=self)
                return
            sesiones=self.db.horarios_personal(tabla,identidad)
        except Exception as e:
            self._error(e); return
        fila=next((r for r in self._registros if r[SCHEMAS[tabla]['pk']]==identidad),{})
        ventana=tk.Toplevel(self)
        ventana.title('CEMSE · Sesiones y horarios')
        ventana.geometry('980x590')
        ventana.minsize(680,400)
        ventana.configure(bg=C['bg'])
        ventana.transient(self)
        ventana.grab_set()
        encabezado=tk.Frame(ventana,bg=C['accent_light'],padx=20,pady=16)
        encabezado.pack(fill='x')
        l(encabezado,label_row(tabla,persona),18,True,fg=C['accent'],bg=C['accent_light'],wraplength=850,justify='left').pack(anchor='w')
        l(encabezado,'Talleres: '+fila.get('talleres_asignados','Sin asignación'),11,fg=C['ink'],bg=C['accent_light'],wraplength=850,justify='left').pack(anchor='w',pady=(5,0))
        panel=caja(ventana,15,15)
        panel.pack(fill='both',expand=True,padx=16,pady=12)
        seccion(panel,'Sesiones y horarios','Se muestran las sesiones no canceladas, incluidas las realizadas.').pack(fill='x',pady=(0,10))
        cols=['taller','fecha','hora_inicio','hora_fin','modalidad','lugar','estado']
        if tabla=='encargados': cols.insert(5,'pasante')
        pie=tk.Frame(panel,bg=C['surface'])
        pie.pack(side='bottom',fill='x',pady=(10,0))
        l(pie,f'{len(sesiones)} sesión(es)' if sesiones else 'No hay sesiones asignadas para mostrar.',10,fg=C['sub']).pack(side='left')
        boton(pie,'Cerrar',ventana.destroy,quiet=True).pack(side='right')
        tree=self._tree(panel,cols,height=8)
        for n,sesion in enumerate(sesiones):
            valores=[hora_corta(sesion.get(c)) if c in ('hora_inicio','hora_fin') else formato(sesion.get(c)) for c in cols]
            tree.insert('','end',values=valores,tags=('pair',) if n%2 else ())

    def _editar(self,tabla):
        id=self._seleccionado(tabla)
        if id is not None:self._modal_form(tabla,id)

    def _eliminar(self,tabla):
        if self.rol!='administrador' or tabla not in SCHEMAS or self.pagina!=tabla: return
        if not self.conectado:
            self._requiere_conexion();return
        id=self._seleccionado(tabla)
        if id is None:return
        fila=next((r for r in self._registros if r[SCHEMAS[tabla]['pk']]==id),None)
        if fila is None:return
        if tabla=='talleres':
            if fila['estado']=='CANCELADO':
                messagebox.showinfo('Taller cancelado','Este taller ya está cancelado.',parent=self);return
            if not messagebox.askyesno('Cancelar taller',f"¿Cancelar {fila['nombre']}?\nSe conservarán todos sus registros y aparecerá en rojo.",default='no',parent=self):return
            try:
                self.db.estado_taller(id,'CANCELADO');self._cargar_tabla(tabla)
                messagebox.showinfo('Taller cancelado','Se conservó el taller y su historial.',parent=self)
            except Exception as e:self._error(e)
            return
        valores=self.grid_tabla.item(str(id),'values')
        resumen=' · '.join(str(v) for v in valores[:3] if v)
        aviso = ('La asistencia quedará SIN REGISTRAR; la inscripción y la sesión se conservarán.'
                 if tabla=='asistencias' else 'Si existen registros vinculados, MariaDB impedirá la eliminación.')
        if not messagebox.askyesno('Confirmar eliminación',f'¿Eliminar definitivamente el registro seleccionado?\n{resumen}\n\n{aviso}',default='no',parent=self):return
        try:
            self.db.eliminar(tabla,id);self._cargar_tabla(tabla)
            messagebox.showinfo('Registro eliminado','El registro fue eliminado correctamente.')
        except Exception as e:self._error(e)

    def _reactivar_taller(self):
        if self.rol!='administrador' or not self.conectado or self.pagina!='talleres':return
        identidad=self._seleccionado('talleres')
        if identidad is None:return
        fila=next((r for r in self._registros if r['id_taller']==identidad),None)
        if not fila or fila['estado']!='CANCELADO':
            messagebox.showwarning('Reactivar taller','Selecciona un taller cancelado.',parent=self);return
        if not messagebox.askyesno('Reactivar taller',f"¿Cambiar {fila['nombre']} a ACTIVO?",default='no',parent=self):return
        try:
            self.db.estado_taller(identidad,'ACTIVO');self._cargar_tabla('talleres')
        except Exception as e:self._error(e)

    def _modal_form(self,tabla,identidad=None):
        if self.rol!='administrador': return
        try:
            actual=self.db.registro(tabla,identidad) if (identidad and self.conectado) else {}
            if identidad and not actual:
                messagebox.showwarning('Registro no encontrado','El registro ya no existe.');return
        except Exception as e:self._error(e);return
        w=tk.Toplevel(self)
        w.title(('Editar' if identidad else 'Nuevo')+' · '+SCHEMAS[tabla]['singular'])
        x = max(0,self.winfo_rootx()+(self.winfo_width()-760)//2)
        y = max(0,self.winfo_rooty()+(self.winfo_height()-710)//2)
        w.geometry(f'760x710+{x}+{y}')
        w.minsize(640,550)
        w.configure(bg=C['bg']);w.transient(self);w.grab_set()
        head=tk.Frame(w,bg=C['accent_light'],padx=26,pady=22)
        head.pack(fill='x')
        l(head,('Editar ' if identidad else 'Nuevo registro · ')+SCHEMAS[tabla]['singular'],18,True,fg=C['ink'],bg=C['accent_light']).pack(anchor='w')
        subtitulo = 'Completa tus datos. * = obligatorio. Para guardarlos, conecta MariaDB si aún no lo hiciste.'
        l(head,subtitulo,10,fg=C['sub'],bg=C['accent_light']).pack(anchor='w',pady=(5,0))
        main=tk.Frame(w,bg=C['bg'])
        main.pack(fill='both',expand=True)
        canvas=tk.Canvas(main,highlightthickness=0,bg=C['bg'])
        bar=ttk.Scrollbar(main,orient='vertical',command=canvas.yview)
        canvas.configure(yscrollcommand=bar.set)
        bar.pack(side='right',fill='y');canvas.pack(side='left',fill='both',expand=True)
        inner=tk.Frame(canvas,bg=C['bg'],padx=26,pady=20)
        inner_id=canvas.create_window((0,0),window=inner,anchor='nw')
        canvas.bind('<Configure>',lambda e:canvas.itemconfigure(inner_id,width=e.width))
        inner.bind('<Configure>',lambda e:canvas.configure(scrollregion=canvas.bbox('all')))
        def form_wheel(event):
            if event.delta:
                canvas.yview_scroll(int(-1 * (event.delta/120)),'units')
        self.bind_all('<MouseWheel>',form_wheel)
        def restore_wheel(event):
            if event.widget is w:
                self.bind_all('<MouseWheel>',self._wheel)
        w.bind('<Destroy>',restore_wheel,add='+')
        campos={}
        mapeos={}
        errores={}
        controles={}
        ayuda=tk.Frame(inner,bg=C['accent_light'],padx=12,pady=9)
        ayuda.pack(fill='x',pady=(0,14))
        l(ayuda,'Validación de campos: rojo = corregir · verde = formato válido',9,True,fg=C['accent']).pack(anchor='w')
        for k,info in SCHEMAS[tabla]['fields'].items():
            frame=tk.Frame(inner,bg=C['bg'])
            frame.pack(fill='x',pady=(0,14))
            label=info['label']+('  *' if info['required'] else '  (opcional)')
            l(frame,label,10,True,fg=C['ink'],bg=C['bg']).pack(anchor='w',pady=(0,6))
            anterior=actual.get(k)
            valor=formato_fecha_hora(anterior)
            if not valor and k=='estado': valor=DEFAULTS.get(tabla,'')
            if info['type']=='fk':
                ref=info['extra']
                opciones=self.db.referencias(ref) if self.conectado else []
                if self.conectado and ref=='talleres' and tabla in ('sesiones','inscripciones'):
                    activos={str(r['id_taller']) for r in self.db.consulta("SELECT id_taller FROM talleres WHERE estado<>'CANCELADO'")}
                    opciones=[(clave,texto) for clave,texto in opciones if clave in activos or clave==str(anterior)]
                if self.conectado and anterior is not None and all(clave!=str(anterior) for clave,_ in opciones):
                    opciones=opciones_sin_ids(opciones+self.db.referencias(ref,[anterior]))
                if not opciones:
                    l(frame,'No hay registros relacionados. Registra primero los datos de '+ref+'.',9,fg=C['red'],bg=C['bg']).pack(anchor='w')
                labels=[label for id_,label in opciones]
                mapeos[k]={label:id_ for id_,label in opciones}
                var=tk.StringVar()
                for id_,texto in opciones:
                    if str(anterior or '')==id_:var.set(texto)
                control=ttk.Combobox(frame,textvariable=var,values=labels,state='readonly',font=('Segoe UI',10))
                control.pack(fill='x',ipady=2)
                campos[k]=('var',var)
            elif info['type']=='enum':
                var=tk.StringVar(value=valor)
                control=ttk.Combobox(frame,textvariable=var,values=info['extra'],state='readonly',font=('Segoe UI',10))
                control.pack(fill='x',ipady=2)
                campos[k]=('var',var)
            elif info['type']=='textarea':
                control=tk.Text(frame,height=3,font=('Segoe UI',10),bg='white',fg=C['ink'],wrap='word',
                                relief='flat',highlightthickness=1,highlightbackground=C['line'],padx=11,pady=9)
                control.pack(fill='x')
                if valor:control.insert('1.0',valor)
                campos[k]=('text',control)
            else:
                if info['type']=='time' and valor:
                    try:
                        partes=valor.split(':')
                        valor=f'{int(partes[0]):02d}:{int(partes[1]):02d}'
                    except (ValueError,IndexError):pass
                var=tk.StringVar(value=valor)
                control=tk.Entry(frame,textvariable=var,font=('Segoe UI',10),bg='white',fg=C['ink'],
                                 relief='flat',highlightthickness=1,highlightbackground=C['line'])
                control.pack(fill='x',ipady=10,ipadx=11)
                if info['type']=='date':
                    l(frame,'Formato: AAAA-MM-DD. Ejemplo: 2026-12-14',8,fg=C['sub'],bg=C['bg']).pack(anchor='w',pady=(4,0))
                elif info['type']=='datetime':
                    l(frame,'Formato: AAAA-MM-DD HH:MM:SS. También puedes usar el control de asistencia.',8,fg=C['sub'],bg=C['bg']).pack(anchor='w',pady=(4,0))
                campos[k]=('var',var)
            err=l(frame,'',9,fg=C['red'],bg=C['bg'])
            err.pack(anchor='w')
            errores[k]=err
            controles[k]=control
            def revisar(event=None,campo=k):
                tipo,variable=campos[campo]
                val=variable.get('1.0','end-1c') if tipo=='text' else variable.get()
                if campo in mapeos: val=mapeos[campo].get(val,'')
                try:
                    validar_campo(campo,SCHEMAS[tabla]['fields'][campo],val)
                    errores[campo].configure(text='Formato válido' if val else '',fg=C['ok'])
                    borde=C['ok'] if val else C['line']
                except ValueError as exc:
                    errores[campo].configure(text=str(exc),fg=C['error'])
                    borde=C['error']
                if isinstance(controles[campo],(tk.Entry,tk.Text)):
                    controles[campo].configure(highlightbackground=borde,highlightcolor=borde)
            control.bind('<FocusOut>',revisar,add='+')
            if isinstance(control,ttk.Combobox): control.bind('<<ComboboxSelected>>',revisar,add='+')
        foot=tk.Frame(w,bg=C['surface'],padx=25,pady=15,highlightthickness=1,highlightbackground=C['line'])
        foot.pack(fill='x',side='bottom')
        boton(foot,'Cancelar',w.destroy,quiet=True).pack(side='right',padx=(10,0))
        def guardar():
            raw={}
            for k,(tipo,variable) in campos.items():
                val=variable.get('1.0','end-1c') if tipo=='text' else variable.get()
                if k in mapeos: val=mapeos[k].get(val,'')
                raw[k]=val
                errores[k].configure(text='')
            try:
                datos=validar_registro(tabla,raw)
                self.db.guardar(tabla,datos,identidad)
                w.destroy()
                self._cargar_tabla(tabla)
                messagebox.showinfo('Registro correcto',f'{SCHEMAS[tabla]["singular"]} guardado correctamente.')
            except ValueError as e:
                mensaje=str(e)
                for k,info in SCHEMAS[tabla]['fields'].items():
                    if mensaje.startswith(info['label']+':'):
                        errores[k].configure(text=mensaje,fg=C['error'])
                        if isinstance(controles[k],(tk.Entry,tk.Text)):
                            controles[k].configure(highlightbackground=C['error'],highlightcolor=C['error'])
                        break
                messagebox.showwarning('Revisa el formulario',mensaje,parent=w)
            except Exception as e:
                self._error(e,parent=w)
        if self.conectado:
            boton(foot,'✓  Guardar registro',guardar,color='royal',padx=22).pack(side='right')
        else:
            boton(foot,'Conectar MariaDB para guardar',lambda:(w.destroy(),self.mostrar('config')),
                  color='royal',padx=22).pack(side='right')

    def _sesiones_items(self):
        if not self.conectado: return []
        if self.rol=='administrador': return self.db.sesiones_disponibles()
        campo = {'encargado':'t.id_encargado','pasante':'s.id_pasante'}.get(self.rol)
        if not campo: return []
        identidad=self.cuenta[VINCULOS[self.rol][1]]
        return self.db.consulta("SELECT s.id_sesion,s.fecha,s.hora_inicio,s.hora_fin,s.modalidad,s.estado,t.nombre AS taller,t.id_taller,s.lugar, CONCAT_WS(' ',p.nombres,p.apellido_paterno,p.apellido_materno) AS pasante FROM sesiones s JOIN talleres t ON t.id_taller=s.id_taller JOIN pasantes p ON p.id_pasante=s.id_pasante WHERE "+campo+"=%s AND t.estado<>'CANCELADO' AND s.estado<>'CANCELADA' ORDER BY s.fecha DESC,s.hora_inicio DESC,s.id_sesion DESC LIMIT 400",(identidad,))

    def _control(self):
        body=self._body();self._demo_notice(body)
        pane=caja(body,22,19);pane.pack(fill='x',pady=(0,18))
        seccion(pane,'Control por sesión','Selecciona una sesión para ver a sus participantes inscritos.').pack(fill='x')
        row=tk.Frame(pane,bg=C['surface']);row.pack(fill='x',pady=(17,0))
        try:self._sesiones=self._sesiones_items()
        except Exception as e: self._error(e);self._sesiones=[]
        self.sesion_labels={texto:clave for clave,texto in opciones_sin_ids((s['id_sesion'],etiqueta_sesion(s)) for s in self._sesiones)}
        self.sesion_var=tk.StringVar()
        choices=list(self.sesion_labels)
        if choices:self.sesion_var.set(choices[0])
        self.combo_sesion=ttk.Combobox(row,textvariable=self.sesion_var,values=choices,state='readonly',font=('Segoe UI',10))
        self.combo_sesion.pack(side='left',fill='x',expand=True,padx=(0,12),ipady=4)
        self.combo_sesion.bind('<<ComboboxSelected>>',lambda e:self._cargar_control())
        boton(row,'Actualizar',self._cargar_control,quiet=True).pack(side='right')
        tip=tk.Frame(body,bg=C['royal_light'],padx=17,pady=14)
        tip.pack(fill='x',pady=(0,17))
        l(tip,'CONTROL DE PERMANENCIA',9,True,fg=C['royal'],bg=C['royal_light']).pack(anchor='w')
        l(tip,'Una entrada no equivale a asistencia confirmada. Registra la salida y verifica la permanencia antes de marcar PRESENTE.',
          10,fg=C['ink'],bg=C['royal_light'],wraplength=780,justify='left').pack(anchor='w',pady=(5,0))
        if self.rol=='administrador':
            fila_borrar=tk.Frame(body,bg=C['bg']);fila_borrar.pack(fill='x',pady=(0,10))
            boton(fila_borrar,'Eliminar asistencia seleccionada',self._eliminar_asistencia_control,color='red',padx=12).pack(side='left')
        panel=caja(body,10,12);panel.pack(fill='both',expand=True)
        self.control_tree=self._tree(panel,['participante','ci','estado','hora_entrada','hora_salida'],height=12)
        buttons=tk.Frame(body,bg=C['bg']);buttons.pack(fill='x',pady=15)
        for label,act,color in [('＋ Registrar entrada','entrada','royal'),('↗ Registrar salida','salida','purple'),
                                ('✓ Validar PRESENTE','presente','mint'),('Marcar AUSENTE','ausente','red'),
                                ('Marcar OBSERVADO','observado','yellow')]:
            if self.rol=='pasante' and act not in ('entrada','salida','observado'): continue
            boton(buttons,label,lambda a=act:self._accion(a),color=color,padx=13,pady=10).pack(side='left',padx=(0,9))
        self.control_caption=l(body,'',9,fg=C['sub'],bg=C['bg'])
        self.control_caption.pack(anchor='w')
        self._cargar_control()

    def _cargar_control(self):
        if not self.sesion_labels:return
        id_sesion=self.sesion_labels.get(self.sesion_var.get())
        self.sesion_seleccionada=id_sesion
        if id_sesion is None:return
        try:
            if not any(s['id_sesion']==id_sesion for s in self._sesiones_items()): raise ValueError('Sesión no autorizada.')
            self._asistencias=self.db.alumnos_sesion(id_sesion) if self.conectado else []
        except Exception as e:self._error(e);self._asistencias=[]
        for item in self.control_tree.get_children():self.control_tree.delete(item)
        for n,r in enumerate(self._asistencias):
            r['estado']=r.get('estado') or 'SIN REGISTRAR'
            self.control_tree.insert('', 'end',iid=str(r['id_inscripcion']),
                values=[formato(r.get(c)) for c in ('participante','ci','estado','hora_entrada','hora_salida')],
                tags=('pair',) if n%2 else ())
        self.control_caption.configure(text=f'{len(self._asistencias)} participante(s) inscritos en la sesión.')

    def _eliminar_asistencia_control(self):
        # Solo el administrador puede eliminar una asistencia; nunca la inscripción.
        if self.rol!='administrador' or self.pagina!='control':return
        if not self.conectado:self._requiere_conexion();return
        sel=self.control_tree.selection()
        if not sel:
            messagebox.showwarning('Seleccionar participante','Selecciona una fila de la tabla.',parent=self);return
        identidad=int(sel[0]);sesion=self.sesion_seleccionada
        fila=next((r for r in self._asistencias if r['id_inscripcion']==identidad),None)
        if not fila or not fila.get('id_asistencia'):
            messagebox.showinfo('Sin asistencia','Esta persona todavía no tiene una asistencia registrada en esta sesión.',parent=self);return
        if not messagebox.askyesno('Confirmar eliminación',f"¿Eliminar la asistencia de {fila['participante']} en esta sesión?\n\nSe eliminará únicamente su asistencia. Volverá a aparecer como SIN REGISTRAR.",default='no',parent=self):return
        try:
            if not any(s['id_sesion']==sesion for s in self._sesiones_items()):raise ValueError('Sesión no autorizada.')
            actual=self.db.uno('SELECT id_asistencia FROM asistencias WHERE id_inscripcion=%s AND id_sesion=%s',(identidad,sesion))
            if not actual or actual['id_asistencia']!=fila['id_asistencia']:
                raise ValueError('La asistencia cambió o ya no existe. Actualiza el listado.')
            self.db.eliminar('asistencias',actual['id_asistencia'])
            self._cargar_control()
            messagebox.showinfo('Asistencia eliminada','La asistencia quedó sin registrar.',parent=self)
        except Exception as e:self._error(e)

    def _accion(self,accion):
        if self.rol not in ('administrador','encargado','pasante'): return
        if self.rol=='pasante' and accion not in ('entrada','salida','observado'): return
        if not self.conectado:self._requiere_conexion();return
        sel=self.control_tree.selection()
        if not sel:
            messagebox.showwarning('Seleccionar participante','Selecciona un participante de la tabla.');return
        id_inscripcion=int(sel[0]);id_sesion=self.sesion_seleccionada
        row=next((r for r in self._asistencias if r['id_inscripcion']==id_inscripcion),{})
        if accion=='presente':
            entrada=row.get('hora_entrada');salida=row.get('hora_salida')
            if not entrada or not salida:
                messagebox.showwarning('Revisión necesaria','Registra primero la entrada y la salida.');return
            minutos=round((salida-entrada).total_seconds()/60)
            if not messagebox.askyesno('Validación manual',
                 f"Participante: {row['participante']}\nEntrada: {entrada}\nSalida: {salida}\nTiempo registrado: {minutos} minutos.\n\n¿Confirmas que participó en la sesión?\nEl tiempo por sí solo no garantiza aprendizaje."):
                return
        elif accion=='ausente':
            if not messagebox.askyesno('Confirmar ausencia',f"¿Marcar AUSENTE a {row['participante']}?"):return
        elif accion=='observado':
            if not messagebox.askyesno('Marcar observado',f"¿Marcar OBSERVADO a {row['participante']} para revisión?"):return
        try:
            if not any(s['id_sesion']==id_sesion for s in self._sesiones_items()): raise ValueError('Sesión no autorizada.')
            self.db.accion_asistencia(id_sesion,id_inscripcion,accion)
            self._cargar_control()
            messagebox.showinfo('Asistencia actualizada','El registro se actualizó correctamente.')
        except Exception as e:self._error(e)

    def _reportes(self):
        if self.rol!='administrador': return
        body=self._body();self._demo_notice(body)
        head=caja(body,21,19);head.pack(fill='x',pady=(0,16))
        seccion(head,'Análisis de asistencias','Cruce de participantes, talleres, sesiones y estados por medio de SQL JOIN.').pack(fill='x')
        filters=tk.Frame(head,bg=C['surface']);filters.pack(fill='x',pady=(18,0))
        l(filters,'Taller',9,True).grid(row=0,column=0,sticky='w',padx=(0,12))
        l(filters,'Desde (AAAA-MM-DD)',9,True).grid(row=0,column=1,sticky='w',padx=(0,12))
        l(filters,'Hasta (AAAA-MM-DD)',9,True).grid(row=0,column=2,sticky='w',padx=(0,12))
        self.taller_map={'Todos los talleres':None}
        for clave,texto in opciones_sin_ids((x['id_taller'],etiqueta_referencia('talleres',x)) for x in self._talleres()):
            self.taller_map[texto if texto!='Todos los talleres' else 'Taller: '+texto]=clave
        self.taller_var=tk.StringVar(value='Todos los talleres')
        combo=ttk.Combobox(filters,textvariable=self.taller_var,values=list(self.taller_map),state='readonly',width=28)
        combo.grid(row=1,column=0,sticky='ew',padx=(0,12),pady=(5,0))
        self.desde_var=tk.StringVar();self.hasta_var=tk.StringVar()
        for col,var in [(1,self.desde_var),(2,self.hasta_var)]:
            tk.Entry(filters,textvariable=var,relief='flat',bg=C['soft'],fg=C['ink'],
                     font=('Segoe UI',10),highlightbackground=C['line'],highlightthickness=1).grid(
                         row=1,column=col,sticky='ew',padx=(0,12),pady=(5,0),ipady=8)
        filters.columnconfigure(0,weight=2);filters.columnconfigure(1,weight=1);filters.columnconfigure(2,weight=1)
        boton(filters,'Aplicar filtros',self._cargar_reporte,color='royal').grid(row=1,column=3,sticky='e',pady=(5,0))
        graphs=tk.Frame(body,bg=C['bg']);graphs.pack(fill='x',pady=(0,16))
        a=caja(graphs,15,15);a.pack(side='left',fill='both',expand=True,padx=(0,10))
        l(a,'Distribución de estados',12,True).pack(anchor='w')
        self.chart1=tk.Canvas(a,height=210,bg='white',highlightthickness=0);self.chart1.pack(fill='x',pady=(5,0))
        b=caja(graphs,15,15);b.pack(side='left',fill='both',expand=True,padx=(10,0))
        l(b,'Participantes por taller / sesión',12,True).pack(anchor='w')
        self.chart2=tk.Canvas(b,height=210,bg='white',highlightthickness=0);self.chart2.pack(fill='x',pady=(5,0))
        card=caja(body,12,12);card.pack(fill='both',expand=True)
        bar=tk.Frame(card,bg=C['surface']);bar.pack(fill='x',padx=7,pady=(3,13))
        self.resumen_label=l(bar,'Resultados',12,True);self.resumen_label.pack(side='left')
        boton(bar,'Exportar CSV',self._exportar,color='mint').pack(side='right')
        cols=['taller','fecha','modalidad','participante','estado','hora_entrada','hora_salida','observaciones']
        self.report_tree=self._tree(card,cols,None,9)
        self._cargar_reporte()

    def _cargar_reporte(self):
        try:
            desde=validar_campo('fecha',{'label':'Desde','type':'date'},self.desde_var.get())
            hasta=validar_campo('fecha',{'label':'Hasta','type':'date'},self.hasta_var.get())
            if desde and hasta and desde>hasta:raise ValueError('La fecha Desde no puede ser posterior a Hasta.')
            id_taller=self.taller_map.get(self.taller_var.get())
            self._reporte=self.db.informe(id_taller,desde,hasta) if self.conectado else []
        except ValueError as e:
            messagebox.showwarning('Filtros inválidos',str(e));return
        except Exception as e:
            self._error(e);self._reporte=[]
        self.report_tree.delete(*self.report_tree.get_children())
        cols=['taller','fecha','modalidad','participante','estado','hora_entrada','hora_salida','observaciones']
        for n,r in enumerate(self._reporte):
            self.report_tree.insert('', 'end',values=[formato(r.get(c)) for c in cols],tags=('pair',) if n%2 else ())
        self.resumen_label.configure(text=f'Resultados · {len(self._reporte)} filas')
        s=Counter(r['estado'] for r in self._reporte)
        b=Counter(r['taller'] for r in self._reporte)
        self.chart1.delete('all');self.chart2.delete('all')
        self._anillo(self.chart1,s);self._barras(self.chart2,b)

    def _exportar(self):
        if not self._reporte:
            messagebox.showinfo('Sin registros','No hay resultados para exportar.');return
        file=filedialog.asksaveasfilename(defaultextension='.csv',filetypes=[('Archivo CSV','*.csv')],
                   initialfile='reporte_CEMSE.csv')
        if not file:return
        cols=['taller','fecha','modalidad','participante','estado','hora_entrada','hora_salida','observaciones']
        try:
            with open(file,'w',newline='',encoding='utf-8-sig') as f:
                w=csv.writer(f,delimiter=';')
                w.writerow(cols)
                for r in self._reporte:w.writerow([formato(r.get(k)) for k in cols])
            self.db.auditar('EXPORTAR_REPORTE','reportes',descripcion='Reporte CSV guardado')
            messagebox.showinfo('Reporte exportado','Archivo CSV guardado correctamente.')
        except Exception as e:self._error(e)

    def _config(self):
        if self.rol!='administrador': return
        body=self._body(); card=caja(body,29,25); card.pack(fill='x')
        seccion(card,'Conexión con XAMPP / MariaDB','La conexión se establece al iniciar sesión.').pack(fill='x',pady=(0,21))
        for nombre,valor in self.configuracion.items():
            l(card,nombre.capitalize(),10,True).pack(anchor='w',pady=(8,2))
            l(card,str(valor),12).pack(anchor='w')
        def verificar():
            try:
                self.db.comprobar_estructura()
                cuenta_db = self.db.uno('SELECT CURRENT_USER() AS cuenta')['cuenta']
                messagebox.showinfo('Conexión correcta',f'¡Conectado! Se verificaron las once tablas y los índices críticos.\nUsuario de MariaDB: {cuenta_db}')
            except Exception as e: self._error(e)
        boton(card,'✓  Verificar las 11 tablas',verificar,color='mint').pack(anchor='w',pady=16)
        tinta,pastel,_=TEMAS_MODULO['usuarios']
        usuarios=tk.Frame(card,bg=pastel,padx=16,pady=13)
        usuarios.pack(fill='x',pady=(6,0))
        l(usuarios,'Cuentas y perfiles de acceso',13,True,fg=tinta).pack(anchor='w')
        l(usuarios,'Administrador, encargado, pasante y participante.',10,fg=C['sub']).pack(anchor='w',pady=(3,8))
        b=boton(usuarios,'＋ Crear usuario',self._crear_usuario_dialogo)
        b.configure(bg='white',fg=tinta,activebackground=pastel,activeforeground=tinta)
        b.pack(anchor='w')

    def _auditoria(self):
        if self.rol!='administrador': return
        body=self._body(); self._demo_notice(body)
        card=caja(body,22,18);card.pack(fill='x',pady=(0,12))
        seccion(card,'Registro de actividad','Historial de solo lectura. Los accesos y cambios se guardan automáticamente.').pack(fill='x')
        filtros=tk.Frame(card,bg=C['surface']);filtros.pack(fill='x',pady=(12,0))
        for i in range(3): filtros.columnconfigure(i,weight=1,uniform='filtros')
        texto=tk.StringVar();rol=tk.StringVar(value='Todos');accion=tk.StringVar(value='Todos');fecha=tk.StringVar();resultado=tk.StringVar(value='Todos')
        acciones=['Todos','INICIAR_SESION','CERRAR_SESION','CREAR','EDITAR','ELIMINAR','CREAR_USUARIO','CANCELAR_TALLER','REACTIVAR_TALLER','ASISTENCIA_ENTRADA','ASISTENCIA_SALIDA','ASISTENCIA_PRESENTE','ASISTENCIA_AUSENTE','ASISTENCIA_OBSERVADO','EXPORTAR_REPORTE']
        for i,(titulo,var,opciones) in enumerate([('Buscar correo o texto',texto,None),('Rol',rol,['Todos',*PERFILES]),('Acción',accion,acciones),('Fecha (AAAA-MM-DD)',fecha,None),('Resultado',resultado,['Todos','EXITOSO','FALLIDO'])]):
            f=tk.Frame(filtros,bg=C['surface']);f.grid(row=i//3,column=i%3,sticky='ew',padx=5,pady=4)
            l(f,titulo,9,True).pack(anchor='w')
            ctrl=ttk.Combobox(f,textvariable=var,values=opciones,state='readonly') if opciones else tk.Entry(f,textvariable=var,font=('Segoe UI',10))
            ctrl.pack(fill='x',ipady=4,pady=3)
        panel=caja(body,10,10);panel.pack(fill='both',expand=True)
        cols=['fecha_creacion','correo','rol','accion','modulo','resultado','descripcion']
        tree=self._tree(panel,cols,height=12)
        tree.column('fecha_creacion',width=170,minwidth=150)
        tree.column('correo',width=235,minwidth=180)
        tree.column('accion',width=185,minwidth=140)
        tree.column('descripcion',width=320,minwidth=180)
        filas={}
        detalle=tk.StringVar(value='Selecciona una fila para ver sus detalles.')
        tk.Label(body,textvariable=detalle,bg=C['bg'],fg=C['ink'],justify='left',wraplength=760,font=('Segoe UI',10)).pack(anchor='w',pady=(8,0))
        cantidad=l(body,'',9,fg=C['sub'],bg=C['bg']);cantidad.pack(anchor='e')
        def cargar():
            try:
                datos=self.db.historial_auditoria(texto.get(),rol.get(),accion.get(),fecha.get(),resultado.get()) if self.conectado else []
                filas.clear()
                for item in tree.get_children():tree.delete(item)
                for i,r in enumerate(datos):
                    clave=str(r['id_auditoria']);filas[clave]=r
                    tree.insert('','end',iid=clave,values=[formato(r.get(c)) for c in cols],tags=('fallido',) if r['resultado']=='FALLIDO' else ('pair',) if i%2 else ())
                cantidad.configure(text=f'{len(datos)} actividad(es) · hasta 1000 por consulta')
                detalle.set('Selecciona una fila para ver sus detalles.')
            except Exception as e:self._error(e)
        def ver(_=None):
            sel=tree.selection()
            if not sel:return
            r=filas[sel[0]]
            detalle.set(f"Registro afectado: {r.get('id_registro') or 'No corresponde'} · {r.get('descripcion') or 'Sin detalle'}")
        tree.bind('<<TreeviewSelect>>',ver)
        b=tk.Frame(filtros,bg=C['surface']);b.grid(row=1,column=2,sticky='ew',padx=5)
        boton(b,'Buscar / actualizar',cargar,padx=10,pady=8).pack(side='left')
        def limpiar():
            texto.set('');rol.set('Todos');accion.set('Todos');fecha.set('');resultado.set('Todos');cargar()
        boton(b,'Limpiar',limpiar,quiet=True,padx=8,pady=8).pack(side='left',padx=4)
        cargar()

    def _crear_usuario_dialogo(self):
        if self.rol!='administrador' or not self.conectado: return
        w=tk.Toplevel(self);w.title('CEMSE · Crear usuario');w.transient(self);w.grab_set()
        w.geometry('760x700');w.minsize(580,500);w.configure(bg=C['bg'])
        head=tk.Frame(w,bg=C['accent_light'],padx=22,pady=14);head.pack(fill='x')
        l(head,'Crear nuevo usuario',18,True,fg=C['accent']).pack(anchor='w')
        l(head,'Vincula una persona registrada o registra un participante nuevo.',10,fg=C['sub'],wraplength=650,justify='left').pack(anchor='w')
        foot=tk.Frame(w,bg=C['surface'],padx=18,pady=12);foot.pack(side='bottom',fill='x')
        main=tk.Frame(w,bg=C['bg']);main.pack(fill='both',expand=True)
        canvas=tk.Canvas(main,bg=C['bg'],highlightthickness=0);bar=ttk.Scrollbar(main,orient='vertical',command=canvas.yview)
        canvas.configure(yscrollcommand=bar.set);bar.pack(side='right',fill='y');canvas.pack(side='left',fill='both',expand=True)
        inner=tk.Frame(canvas,bg=C['bg'],padx=22,pady=14);wid=canvas.create_window((0,0),window=inner,anchor='nw')
        canvas.bind('<Configure>',lambda e:canvas.itemconfigure(wid,width=e.width))
        inner.bind('<Configure>',lambda e:canvas.configure(scrollregion=canvas.bbox('all')))
        def rueda(e):
            if not isinstance(e.widget,(ttk.Combobox,tk.Text)):canvas.yview_scroll(int(-e.delta/120),'units')
        def bloquear_rueda_principal(e):
            if e.widget is w:self.bind_all('<MouseWheel>',self._wheel)
        self.unbind_all('<MouseWheel>')
        w.bind('<MouseWheel>',rueda,add='+')
        w.bind('<Destroy>',bloquear_rueda_principal,add='+')
        role_names={p['nombre']:k for k,p in PERFILES.items()}
        rol=tk.StringVar(value='Participante');tipo=tk.StringVar(value='existente');persona=tk.StringVar()
        correo=tk.StringVar();clave=tk.StringVar();repetir=tk.StringVar();obs=tk.StringVar()
        nuevos={k:tk.StringVar() for k in ('nombres','apellido_paterno','apellido_materno','ci','telefono')}
        mapa={}
        def campo(parent,titulo,var,opciones=None,show=None):
            f=tk.Frame(parent,bg=parent.cget('bg'));f.pack(fill='x',pady=4)
            l(f,titulo,10,True).pack(anchor='w',pady=(0,3))
            c=ttk.Combobox(f,textvariable=var,values=opciones,state='readonly') if opciones is not None else tk.Entry(f,textvariable=var,show=show or '',bg='white',fg=C['ink'],font=('Segoe UI',11),relief='solid',bd=1)
            c.pack(fill='x',ipady=5);return c
        combo_rol=campo(inner,'Rol del usuario *',rol,list(role_names))
        vinculo=tk.Frame(inner,bg=C['bg']);vinculo.pack(fill='x')
        modo=tk.Frame(vinculo,bg=C['bg']);contenedor=tk.Frame(vinculo,bg=C['bg'])
        l(modo,'Tipo de registro',10,True).pack(anchor='w')
        for texto,valor in [('Seleccionar participante existente','existente'),('Registrar nuevo participante','nuevo')]:
            tk.Radiobutton(modo,text=texto,variable=tipo,value=valor,bg=C['bg'],fg=C['ink'],activebackground=C['bg'],selectcolor='white',command=lambda:refrescar_persona()).pack(anchor='w')
        def refrescar_persona(_=None):
            for f in (modo,contenedor):f.pack_forget()
            for child in contenedor.winfo_children():child.destroy()
            mapa.clear();persona.set('')
            key=role_names[rol.get()]
            if key=='administrador':
                contenedor.pack(fill='x');l(contenedor,'Este perfil no requiere un registro personal.',10,fg=C['sub']).pack(anchor='w');return
            if key=='participante':modo.pack(fill='x',pady=4)
            contenedor.pack(fill='x')
            if key=='participante' and tipo.get()=='nuevo':
                for k in nuevos:
                    d=SCHEMAS['participantes']['fields'][k]
                    campo(contenedor,d['label']+(' *' if d['required'] else ' (opcional)'),nuevos[k])
                l(contenedor,'Estado inicial: ACTIVO',9,fg=C['sub']).pack(anchor='w');return
            tabla,pk=VINCULOS[key]
            try:
                filas=self.db.consulta(f'SELECT p.* FROM `{tabla}` p LEFT JOIN usuarios u ON u.`{pk}`=p.`{pk}` WHERE u.id_usuario IS NULL ORDER BY p.nombres,p.apellido_paterno,p.`{pk}`')
                labels=[label_row(tabla,r) for r in filas];reps=Counter(labels)
                opciones=opciones_sin_ids((r[pk],label+(f" · CI {r['ci']}" if reps[label]>1 else '')) for r,label in zip(filas,labels))
                mapa.update({texto:codigo for codigo,texto in opciones})
            except Exception as e:self._error(e,parent=w)
            campo(contenedor,'Persona vinculada *',persona,list(mapa))
            if not mapa:l(contenedor,'No hay personas sin cuenta vinculada.',9,fg=C['red']).pack(anchor='w')
        def cambiar_rol(_=None):
            tipo.set('existente');refrescar_persona()
        combo_rol.bind('<<ComboboxSelected>>',cambiar_rol)
        campo(inner,'Correo electrónico *',correo)
        campo(inner,'Contraseña (mínimo 12 caracteres) *',clave,show='*')
        campo(inner,'Confirmar contraseña *',repetir,show='*')
        campo(inner,'Observaciones (opcional, hasta 255 caracteres)',obs)
        def guardar_cuenta():
            try:
                if clave.get()!=repetir.get():raise ValueError('Las contraseñas no coinciden.')
                key=role_names[rol.get()];identidad=None;datos=None
                if key=='participante' and tipo.get()=='nuevo':
                    datos={k:v.get() for k,v in nuevos.items()};datos['estado']='ACTIVO'
                elif key in VINCULOS:
                    identidad=mapa.get(persona.get())
                    if identidad is None:raise ValueError('Selecciona una persona de la lista.')
                crear_usuario(self.db,key,correo.get(),clave.get(),identidad,obs.get(),datos)
            except Exception as e:self._error(e,parent=w);return
            w.destroy();messagebox.showinfo('Usuario creado','La cuenta y su vínculo se guardaron correctamente.',parent=self)
        boton(foot,'Cancelar',w.destroy,quiet=True).pack(side='right',padx=5)
        boton(foot,'Guardar y crear cuenta',guardar_cuenta,color='mint').pack(side='right',padx=5)
        refrescar_persona()

    def _requiere_conexion(self):
        if self.rol!='administrador':
            messagebox.showinfo('Sistema no disponible','Contacta al administrador para continuar.'); return
        if messagebox.askyesno('Conexión necesaria','Aún no estás conectado a MariaDB.\n\nPara registrar datos, enciende MySQL en XAMPP y conecta.\n¿Abrir configuración?'):
            self.mostrar('config')

    def _error(self,e,parent=None,tecnico=False):
        # Los detalles de conexión y SQL se reservan para el administrador.
        if self.rol!='administrador' and not tecnico and not isinstance(e, ValueError):
            msg='No se pudo completar la operación. Contacta al administrador.'
        else:
            msg=str(e)
        # No exponer contraseñas ni cadenas de conexión en los mensajes de error.
        if len(msg)>900:msg=msg[:900]+'…'
        messagebox.showerror('CEMSE · Atención',msg,parent=parent or self)

    def salir(self):
        if self.conectado and self.db.actor:
            try:self.db.auditar('CERRAR_SESION','acceso',descripcion='Cierre del programa')
            except Exception:messagebox.showwarning('Auditoría','No se pudo registrar el cierre de sesión.',parent=self)
        self.db.cerrar()
        self.destroy()


def crear_administrador_inicial():
    db = BaseDatos()
    try:
        db.conectar(contrasena=environ.get('CEMSE_DB_PASSWORD'))
        existente = db.uno("SELECT COUNT(*) AS n FROM usuarios u JOIN roles r ON r.id_rol=u.id_rol WHERE r.nombre='administrador'")
        if existente['n']:
            print('Ya existe una cuenta de administrador. No se modificó ningún usuario.')
            return
        correo = input('Correo del administrador: ').strip()
        clave = getpass('Contraseña (mínimo 12 caracteres): ')
        repetir = getpass('Repite la contraseña: ')
        if clave != repetir:
            print('Las contraseñas no coinciden. No se creó la cuenta.')
            return
        codigo = crear_usuario(db, 'administrador', correo, clave)
        print(f'Administrador creado correctamente. ID: {codigo}')
    except Exception as e:
        print('No se pudo crear la cuenta:', e)
    finally:
        db.cerrar()


if __name__ == '__main__':
    if sys.argv[1:] == ['--crear-admin']:
        crear_administrador_inicial()
    elif not sys.argv[1:]:
        CEMSEApp().mainloop()
    else:
        print('Uso: py cemse_prototipo.py [--crear-admin]')

