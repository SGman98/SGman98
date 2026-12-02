#import "lib.typ": *

#show: cv.with(
  name: "Sebastian Garnica Quiroz",
  role: by-focus([Ingeniero de Datos y Backend], data: [Ingeniero de Datos], backend: [Ingeniero Backend]),
  photo: "profile.jpg",
  contact: (
    contact-item(fa-location-dot, [Bogotá, Colombia (UTC-5)]),
    contact-item(fa-phone, [+57 322 2070679]),
    contact-item(fa-envelope, link("mailto:bastiangarnica@gmail.com")[bastiangarnica\@gmail.com]),
    contact-item(fa-linkedin, link("https://www.linkedin.com/in/sebastiangarnica")[linkedin.com/in/sebastiangarnica]),
    contact-item(fa-github, link("https://github.com/SGman98")[github.com/SGman98]),
  ),
)

#section("Perfil")
#by-focus(
  [Ingeniero de datos con 3 años en software, los últimos 2 en ingeniería de datos. Construyo la plataforma de datos en AWS (Glue, PySpark, Redshift) que usa el equipo de BI para sus reportes y las herramientas con las que migramos clientes entre versiones de Odoo. Nuestro producto, una plataforma de estudios clínicos, tiene clientes en varios países. En backend uso TypeScript, Node.js, tRPC y DynamoDB.],
  data: [Ingeniero de datos con 3 años en software, los últimos 2 en ingeniería de datos. Construyo la plataforma de datos en AWS (Glue, PySpark, Redshift) que usa el equipo de BI para sus reportes y las herramientas con las que migramos clientes entre versiones de Odoo. Nuestro producto, una plataforma de estudios clínicos, tiene clientes en varios países.],
  backend: [Ingeniero backend con 3 años de experiencia, que trabaja cerca de los datos. He construido APIs y servicios en TypeScript (tRPC, Node.js, Next.js, DynamoDB) y Python, y hoy diseño las integraciones entre una plataforma de estudios clínicos, sus fuentes de ERP y su data warehouse en Redshift.],
)

#section("Experiencia")

#company("Integra IT", "Bogotá, Colombia · Remoto · 01/2024 – Actual", about: [Desarrolla software de estudios clínicos para farmacéuticas, CRO y centros de investigación (fundada en 2009)])

#role("Ingeniero de Datos", "09/2025 – Actual", tag: [Ascenso])[
  #bullets(
    item("data", "backend")[#by-focus(
      [Llevé de prueba de concepto a producción las herramientas para migrar clientes de Odoo 13/16 a 18: diseñé su capa de transformaciones, la orquestación de ejecuciones y el manejo de errores. Cada ejecución guarda un mapa de lo creado, así que es idempotente y al repetirla solo agrega lo que falta. Han movido más de 10M de registros en unas 200 tablas.],
      backend: [Llevé de prueba de concepto a producción las herramientas para migrar clientes de Odoo 13/16 a 18. Cada ejecución guarda un mapa de lo creado, así que repetirla es idempotente. Han movido más de 10M de registros.],
    )],
    item("data")[Mantengo y extiendo los pipelines del warehouse y sus integraciones con cada cliente o fuente nueva.],
    item("data", "backend")[Reviso APIs y modelos de datos con los equipos de desarrollo mientras se construyen las funcionalidades, para que los datos que necesitan los reportes estén desde el inicio.],
  )
]

#role("Ingeniero de Datos y Backend", "03/2025 – 08/2025", tag: [Rol mixto datos/backend])[
  #bullets(
    item("data", hide: ("backend",))[Diseñé el data warehouse en Redshift para los reportes de BI y el ETL en Glue/PySpark que lo carga (Glue Workflows, cargas incrementales que hacen merge por llaves únicas y agregan solas las columnas nuevas de la fuente). Consolida unas 100 tablas de 17 bases Odoo (12 clientes) en un solo modelo, con un número similar de vistas para BI.],
    item("data")[#by-focus(
      [Construí las integraciones que alimentan los pipelines de datos: datos del ERP Odoo vía JSON-RPC y PostgreSQL, APIs REST y archivos de SharePoint a través de AppFlow y S3. Todo va por configuración (un cliente o fuente nueva no requiere código) y pruebas de regresión con snapshots antes de cada despliegue.],
      backend: [Construí integraciones por configuración para los pipelines de datos (Odoo vía JSON-RPC y PostgreSQL, APIs REST, SharePoint con AppFlow y S3), con pruebas de regresión con snapshots antes de cada despliegue.],
    )],
    item("backend")[Me encargué del backend de TrialPal Movi, la reescritura multi-tenant de la plataforma de monitoreo y reportes de estudios clínicos (Next.js, tRPC, DynamoDB). La respuesta promedio pasó de 5 s a 1,1 s (−78~%).],
    item("backend", hide: ("data",))[Construí sus controles de FDA 21 CFR Part 11: auditoría con versionado y hashing, firmas electrónicas validadas y registros inmutables con escrituras condicionales en DynamoDB.],
    item("backend", hide: ("data",))[Diseñé su API en tRPC como una sola capa para la app web y para migrar los datos del sistema anterior.],
  )
]

#role("Ingeniero de Software", "01/2024 – 02/2025")[
  #bullets(
    item("backend")[#by-focus(
      [Construí desde cero, con otro desarrollador, Mesgo, una plataforma de huella de carbono: del diseño de arquitectura y modelo de datos al desarrollo full-stack en AWS (Next.js, Lambda, S3, SES, Amplify). Grupo Energía Bogotá y Primax la usaron para reportar más de 5M de toneladas de emisiones de CO2.],
      data: [Construí desde cero, con otro desarrollador, Mesgo, una plataforma de huella de carbono en AWS que Grupo Energía Bogotá y Primax usaron para reportar sus emisiones.],
    )],
  )
]

#company("LIATER, Universidad Nacional de Colombia", "Bogotá, Colombia · Remoto", about: [Laboratorio de Investigación en Alta Tensión y Energías Renovables])

#role("Desarrollador (trabajo de grado)", "09/2023 – 01/2024")[
  #bullets(
    item()[Desarrollé Quanticon Valley, una plataforma de aprendizaje gamificado (Next.js) para cursos de innovación de la Universidad Nacional, usada por más de 2.000 estudiantes a lo largo de varios semestres.],
  )
]

#if focus == "backend" [
  #section("Proyectos")
  #entry(link("https://github.com/SGman98/AIMS")[AIMS], "Curso de Arquitectura de Software, Universidad Nacional", "2022", note: [Equipo de seis: siete microservicios detrás de un gateway GraphQL, con RabbitMQ y Docker Compose. Construí el gateway (TypeScript, Apollo Server) y el servicio de calificaciones (Rust, MongoDB).])
]

#section("Educación")
#entry("Diplomado en Machine Learning and Data Science (MLDS)", "Universidad Nacional de Colombia · homologable en sus maestrías", "08/2026 – 12/2026 (en curso)", note: [192 h · Módulos: Análisis de Datos y Machine Learning (aprobados), Big Data (en curso)])
#entry("Ingeniería de Sistemas y Computación", "Universidad Nacional de Colombia", "Graduado en 2024")

#section("Habilidades")
#let data-row = ("Datos", [PySpark, AWS Glue, Glue Workflows, Redshift, S3, AppFlow, PostgreSQL, Pandas])
#let backend-row = ("Backend", [Node.js, Next.js, tRPC, GraphQL, Lambda, DynamoDB, Odoo, Docker, SST, Git, Linux])
#let lang-row = ("Lenguajes", [Python, SQL, TypeScript])
#let spoken-row = ("Idiomas", [Español (nativo), inglés (profesional completo), japonés (profesional limitado), coreano (básico)])
#skills(by-focus(
  (data-row, lang-row, backend-row, spoken-row),
  backend: (lang-row, backend-row, data-row, spoken-row),
))

#section("Certificaciones")
#entry(link("https://github.com/SGman98/SGman98/blob/main/certificates/2024-nida-good-clinical-practice.pdf")[Buenas Prácticas Clínicas (GCP)], "NIDA Clinical Trials Network", "2024")
