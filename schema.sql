CREATE TABLE IF NOT EXISTS animales (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  especie TEXT NOT NULL,
  nombre TEXT,
  sexo TEXT,
  corral TEXT,
  peso DECIMAL(10,2),
  estado TEXT DEFAULT 'Sano',
  lote TEXT,
  lote_id TEXT,
  raza TEXT,
  fecha_entrada DATE,
  fecha_salida DATE,
  modalidad_compra TEXT,
  precio_cx_kg DECIMAL(12,2),
  precio_cx_und DECIMAL(12,2),
  modalidad_venta TEXT,
  precio_vx_kg DECIMAL(12,2),
  precio_vx_und DECIMAL(12,2),
  creado_en TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS lotes (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id) ON DELETE CASCADE,
  nombre TEXT NOT NULL,
  potrero_id TEXT REFERENCES potreros(id),
  animales_ids TEXT[] DEFAULT '{}',
  color TEXT,
  observacion TEXT,
  creado_en DATE DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS inventario (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id) ON DELETE CASCADE,
  nombre TEXT NOT NULL,
  categoria TEXT,
  unidad TEXT,
  stock DECIMAL(12,2) DEFAULT 0,
  stock_minimo DECIMAL(12,2) DEFAULT 0,
  costo_unitario DECIMAL(12,2),
  proveedor TEXT
);

CREATE TABLE IF NOT EXISTS consumos (
  id TEXT PRIMARY KEY,
  lote_id TEXT REFERENCES lotes(id),
  insumo_id TEXT REFERENCES inventario(id),
  fecha DATE,
  cantidad DECIMAL(12,2),
  observacion TEXT
);

CREATE TABLE IF NOT EXISTS personas (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id) ON DELETE CASCADE,
  nombre TEXT NOT NULL,
  tipo TEXT,
  telefono TEXT,
  email TEXT,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS transacciones (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  tipo TEXT,
  fecha DATE,
  persona_id TEXT REFERENCES personas(id),
  persona_nombre TEXT,
  item_id TEXT,
  item_nombre TEXT,
  item_tipo TEXT,
  cantidad DECIMAL(12,2),
  valor_unitario DECIMAL(12,2),
  valor_total DECIMAL(12,2),
  factura TEXT,
  plazo TEXT,
  fecha_vencimiento DATE,
  estado_pago TEXT DEFAULT 'pendiente',
  archivo_base64 TEXT,
  archivo_tipo TEXT,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS facturas (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  proveedor TEXT,
  concepto TEXT,
  valor DECIMAL(12,2),
  fecha_emision DATE,
  fecha_vencimiento DATE,
  estado TEXT DEFAULT 'pendiente',
  factura TEXT,
  notas TEXT,
  archivo_base64 TEXT,
  archivo_tipo TEXT
);

CREATE TABLE IF NOT EXISTS transportadores (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  nombre TEXT NOT NULL,
  contacto TEXT,
  telefono TEXT,
  placa TEXT,
  tipo_vehiculo TEXT,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS servicios_transporte (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  transportador_id TEXT REFERENCES transportadores(id),
  fecha DATE,
  origen TEXT,
  destino TEXT,
  num_animales INT,
  costo_total DECIMAL(12,2),
  costo_x_animal DECIMAL(12,2),
  tipo_viaje TEXT,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS deudas (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  tipo TEXT,
  persona_nombre TEXT,
  concepto TEXT,
  monto DECIMAL(12,2),
  fecha_inicio DATE,
  fecha_vencimiento DATE,
  estado TEXT DEFAULT 'pendiente',
  notas TEXT
);

CREATE TABLE IF NOT EXISTS empleados (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  nombre TEXT NOT NULL,
  cedula TEXT,
  cargo TEXT,
  telefono TEXT,
  fecha_ingreso DATE,
  salario_base DECIMAL(12,2),
  tipo_contrato TEXT,
  activo BOOLEAN DEFAULT TRUE,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS pagos_empleados (
  id TEXT PRIMARY KEY,
  empleado_id TEXT REFERENCES empleados(id) ON DELETE CASCADE,
  fecha DATE,
  monto DECIMAL(12,2),
  concepto TEXT,
  metodo_pago TEXT,
  periodo TEXT,
  tipo TEXT,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS seguridad_social (
  id TEXT PRIMARY KEY,
  empleado_id TEXT REFERENCES empleados(id) ON DELETE CASCADE,
  fecha DATE,
  periodo TEXT,
  tipo TEXT,
  entidad TEXT,
  monto DECIMAL(12,2),
  pagado BOOLEAN DEFAULT FALSE,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS costos_op (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  categoria TEXT,
  descripcion TEXT,
  empleado TEXT,
  periodo TEXT,
  metodo_pago TEXT,
  pagado BOOLEAN DEFAULT FALSE,
  fecha_pago DATE,
  monto DECIMAL(12,2),
  fecha DATE,
  distribuido BOOLEAN DEFAULT FALSE,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS muertes (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  animal_id TEXT REFERENCES animales(id),
  animal_nombre TEXT,
  especie TEXT,
  fecha DATE,
  causa TEXT,
  valor_estimado DECIMAL(12,2),
  observacion TEXT
);

CREATE TABLE IF NOT EXISTS registro_ordeno (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  animal_id TEXT REFERENCES animales(id),
  parto_fecha DATE,
  fecha_ingreso DATE,
  fecha_destete DATE,
  ordenada BOOLEAN DEFAULT FALSE,
  produccion_promedio DECIMAL(10,2),
  notas TEXT
);

CREATE TABLE IF NOT EXISTS registros_leche (
  id TEXT PRIMARY KEY DEFAULT gen_random_uuid()::TEXT,
  animal_id TEXT REFERENCES animales(id),
  finca_id TEXT REFERENCES fincas(id),
  fecha DATE NOT NULL,
  litros DECIMAL(10,2),
  observacion TEXT
);

CREATE TABLE IF NOT EXISTS precios_leche (
  id TEXT PRIMARY KEY DEFAULT gen_random_uuid()::TEXT,
  finca_id TEXT REFERENCES fincas(id),
  mes TEXT NOT NULL,
  precio DECIMAL(12,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS crias (
  id TEXT PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  especie TEXT,
  nombre TEXT,
  sexo TEXT,
  madre_id TEXT REFERENCES animales(id),
  madre_nombre TEXT,
  fecha_nacimiento DATE,
  peso DECIMAL(10,2),
  estado TEXT DEFAULT 'Sano',
  lote TEXT,
  lote_id TEXT REFERENCES lotes(id),
  destetado BOOLEAN DEFAULT FALSE,
  fecha_destete DATE,
  raza TEXT,
  fecha_entrada DATE,
  precio_cx_kg DECIMAL(12,2),
  precio_cx_und DECIMAL(12,2),
  precio_vx_kg DECIMAL(12,2),
  precio_vx_und DECIMAL(12,2),
  modalidad_compra TEXT,
  modalidad_venta TEXT
);

CREATE TABLE IF NOT EXISTS pesajes (
  id TEXT PRIMARY KEY,
  animal_id TEXT REFERENCES animales(id) ON DELETE CASCADE,
  fecha DATE NOT NULL,
  peso DECIMAL(10,2) NOT NULL,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS sanidad (
  id TEXT PRIMARY KEY,
  animal_id TEXT REFERENCES animales(id) ON DELETE CASCADE,
  tipo TEXT,
  fecha DATE NOT NULL,
  producto TEXT,
  dosis TEXT,
  via_administracion TEXT,
  veterinario TEXT,
  duracion TEXT,
  costo_producto DECIMAL(12,2),
  tiempo_retiro TEXT,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS movimientos (
  id SERIAL PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  animal_id TEXT REFERENCES animales(id),
  animal_nombre TEXT,
  tipo TEXT,
  potrero_origen TEXT,
  potrero_destino TEXT,
  fecha DATE,
  usuario TEXT,
  notas TEXT
);

CREATE TABLE IF NOT EXISTS alertas (
  id SERIAL PRIMARY KEY,
  finca_id TEXT REFERENCES fincas(id),
  animal_id TEXT REFERENCES animales(id),
  animal_nombre TEXT,
  tipo TEXT,
  mensaje TEXT,
  urgencia TEXT,
  resuelta BOOLEAN DEFAULT FALSE,
  creado_en TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS partos (
  id TEXT PRIMARY KEY DEFAULT gen_random_uuid()::TEXT,
  animal_id TEXT REFERENCES animales(id),
  finca_id TEXT REFERENCES fincas(id),
  fecha DATE NOT NULL,
  tipo_parto TEXT,
  num_crias INT DEFAULT 1,
  peso_nacimiento DECIMAL(10,2),
  observacion TEXT
);
