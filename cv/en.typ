#import "lib.typ": *

#show: cv.with(
  name: "Sebastian Garnica Quiroz",
  role: by-focus([Data & Backend Engineer], data: [Data Engineer], backend: [Backend Engineer]),
  photo: "profile.jpg",
  contact: (
    contact-item(fa-location-dot, if show-photo [Bogotá, Colombia (UTC-5)] else [Bogotá, Colombia (UTC-5, full overlap with US Eastern/Central hours)]),
    contact-item(fa-phone, [+57 322 2070679]),
    contact-item(fa-envelope, link("mailto:bastiangarnica@gmail.com")[bastiangarnica\@gmail.com]),
    contact-item(fa-linkedin, link("https://www.linkedin.com/in/sebastiangarnica")[linkedin.com/in/sebastiangarnica]),
    contact-item(fa-github, link("https://github.com/SGman98")[github.com/SGman98]),
    ..if not show-photo { (contact-item(fa-briefcase, [Open to full-time employment, direct or via EOR]),) },
  ),
)

#section("Summary")
#by-focus(
  [Data engineer with 3 years in software, the last 2 in data engineering. I build the AWS data platform (Glue, PySpark, Redshift) that our BI team reports from, plus the tooling that migrates clients between Odoo versions. Our product, a clinical trial platform, serves clients in several countries. On the backend I work with TypeScript, Node.js, tRPC and DynamoDB.],
  data: [Data engineer with 3 years in software, the last 2 in data engineering. I build the AWS data platform (Glue, PySpark, Redshift) that our BI team reports from, plus the tooling that migrates clients between Odoo versions. Our product, a clinical trial platform, serves clients in several countries.],
  backend: [Backend engineer with 3 years of experience who works close to the data. I've built APIs and services in TypeScript (tRPC, Node.js, Next.js, DynamoDB) and Python, and now design the integrations between a clinical trial platform, its ERP sources and its Redshift warehouse.],
)

#section("Experience")

#company("Integra IT", "Bogotá, Colombia · Remote · Jan 2024 – Present", about: [Builds clinical trial software for pharma sponsors, CROs and research sites (founded 2009)])

#role("Data Engineer", "Sep 2025 – Present", tag: [Promoted])[
  #bullets(
    item("data", "backend")[#by-focus(
      [Took the Odoo 13/16 → 18 migration tooling from proof of concept to production, designing its transformation layer, run orchestration and error handling. Each run keeps a map of the records it created, so reruns are idempotent and only add what's missing. It has moved more than 10M records across about 200 tables.],
      backend: [Took the Odoo 13/16 → 18 migration tooling from proof of concept to production. Each run keeps a map of the records it created, so reruns are idempotent. It has moved more than 10M records.],
    )],
    item("data")[Maintain and extend the warehouse pipelines and integrations as new clients and sources come in.],
    item("data", "backend")[Review product APIs and data models with the development teams while features are built, so the data needed for reporting is there from the start.],
  )
]

#role("Data & Backend Engineer", "Mar 2025 – Aug 2025", tag: [Split data/backend role])[
  #bullets(
    item("data", hide: ("backend",))[Designed the Redshift data warehouse the BI team reports from and the Glue/PySpark ETL framework that loads it (Glue Workflows, incremental loads that merge on unique keys and pick up new source columns automatically). It consolidates roughly 100 tables from 17 Odoo databases (12 clients) into one model, with a similar number of views on top for BI.],
    item("data")[#by-focus(
      [Built the integrations that feed the data pipelines: Odoo ERP data over JSON-RPC and PostgreSQL, REST APIs, and SharePoint files through AppFlow and S3. Everything is config-driven, so a new client or source needs no new code, and regression snapshot tests check the output before each deploy.],
      backend: [Built config-driven integrations for the data pipelines (Odoo JSON-RPC and PostgreSQL, REST APIs, SharePoint through AppFlow and S3), with regression snapshot tests before each deploy.],
    )],
    item("backend")[Owned the backend of TrialPal Movi, the multi-tenant rewrite of our legacy clinical trial monitoring and reporting platform (Next.js, tRPC, DynamoDB). Average response time dropped 78% (5 s to 1.1 s).],
    item("backend", hide: ("data",))[Built its FDA 21 CFR Part 11 controls: an audit trail with versioning and hashing, validated e‑signatures, and immutable records through DynamoDB conditional writes.],
    item("backend", hide: ("data",))[Designed its tRPC API so one layer served both the web app and the data migration tools.],
  )
]

#role("Software Engineer", "Jan 2024 – Feb 2025")[
  #bullets(
    item("backend")[#by-focus(
      [Built Mesgo, a carbon footprint platform, from scratch with one other developer, covering everything from architecture and data modeling to the full-stack build on AWS (Next.js, Lambda, S3, SES, Amplify). Grupo Energía Bogotá (energy) and Primax (fuel retail) used it to report more than 5M tonnes of CO2 emissions.],
      data: [Built Mesgo, a carbon footprint platform on AWS, from scratch with one other developer; Grupo Energía Bogotá and Primax used it for their emissions reporting.],
    )],
  )
]

#company("LIATER, Universidad Nacional de Colombia", "Bogotá, Colombia · Remote", about: [High-voltage and renewable energy research lab])

#role("Developer (capstone project)", "Sep 2023 – Jan 2024")[
  #bullets(
    item()[Built Quanticon Valley, a gamified learning platform (Next.js) for innovation courses at Universidad Nacional, used by more than 2,000 students over several semesters.],
  )
]

#if focus == "backend" [
  #section("Projects")
  #entry(link("https://github.com/SGman98/AIMS")[AIMS], "Software Architecture course, Universidad Nacional", "2022", note: [Team of six: seven microservices behind a GraphQL gateway, with RabbitMQ and Docker Compose. I built the gateway (TypeScript, Apollo Server) and the grading service (Rust, MongoDB).])
]

#section("Education")
#entry("Certificate Program in Machine Learning and Data Science (MLDS)", "Universidad Nacional de Colombia · credits transfer toward a master's there", "Aug 2026 – Dec 2026 (expected)", note: [192 h · Modules: Data Analysis, Machine Learning (completed), Big Data (in progress)])
#entry("B.S. in Systems and Computing Engineering", "Universidad Nacional de Colombia", "Graduated 2024")

#section("Skills")
#let data-row = ("Data", [PySpark, AWS Glue, Glue Workflows, Redshift, S3, AppFlow, PostgreSQL, Pandas])
#let backend-row = ("Backend & tools", [Node.js, Next.js, tRPC, GraphQL, Lambda, DynamoDB, Odoo, Docker, SST, Git, Linux])
#let lang-row = ("Languages", [Python, SQL, TypeScript])
#let spoken-row = ("Spoken", [Spanish (native), English (full professional), Japanese (limited working), Korean (elementary)])
#skills(by-focus(
  (data-row, lang-row, backend-row, spoken-row),
  backend: (lang-row, backend-row, data-row, spoken-row),
))

#section("Certifications")
#entry(link("https://github.com/SGman98/SGman98/blob/main/certificates/2024-nida-good-clinical-practice.pdf")[Good Clinical Practice], "NIDA Clinical Trials Network", "2024")
