#import "lib.typ": *

#show: cv.with(
  name: "Sebastian Garnica Quiroz",
  role: by-focus([Data & Backend Engineer], data: [Data Engineer], backend: [Backend Engineer]),
  photo: "profile.jpg",
  contact: (
    contact-item(fa-location-dot, [Bogotá, Colombia (UTC-5, full overlap with US hours)]),
    contact-item(fa-phone, [+57 322 2070679]),
    contact-item(fa-envelope, link("mailto:bastiangarnica@gmail.com")[bastiangarnica\@gmail.com]),
    contact-item(fa-linkedin, link("https://www.linkedin.com/in/sebastiangarnica")[linkedin.com/in/sebastiangarnica]),
    contact-item(fa-github, link("https://github.com/SGman98")[github.com/SGman98]),
  ),
)

#section("Summary")
#by-focus(
  [Data engineer with a backend background. I build the AWS data platform (Glue, PySpark, Redshift) that gives our BI team the data to report on a clinical trial management product with clients in several countries, and the tooling we use to migrate those clients between Odoo versions. On the backend side I work with TypeScript, Node.js, tRPC and DynamoDB.],
  data: [Data engineer at Integra IT. I build the AWS data platform (Glue, PySpark, Redshift) that gives our BI team the data to report on a clinical trial management product with clients in several countries, and the tooling we use to migrate those clients between Odoo versions.],
  backend: [Backend engineer who works close to the data. I've built APIs and services in TypeScript (tRPC, Node.js, Next.js, DynamoDB) and Python, and today I design the integrations between a clinical trial management platform, its ERP sources and its Redshift warehouse, including the tooling we use to migrate clients between Odoo versions.],
)

#section("Experience")

#company("Integra IT", "Bogotá, Colombia · Remote · Jan 2024 – Present", about: [Builds clinical trial software for pharma sponsors, CROs and research sites (founded 2009)])

#role("Data Engineer", "Mar 2025 – Present")[
  #bullets(
    item("data")[#by-focus(
      [Designed the Redshift data warehouse the BI team reports from and the Glue/PySpark ETL framework that loads it (Glue Workflows, incremental loads that merge on unique keys and pick up new source columns automatically). It consolidates roughly 100 tables from 17 Odoo databases (12 clients) into one model, with a similar number of views on top for BI.],
      backend: [Designed the Redshift warehouse the BI team reports from and the Glue/PySpark ETL framework that loads it, covering 17 Odoo databases (12 clients).],
    )],
    item("data", "backend")[Built the integrations that feed the data pipelines: Odoo ERP data over JSON-RPC and PostgreSQL, REST APIs, and SharePoint files through AppFlow and S3. Everything is config-driven, so a new client or source needs no new code, and regression snapshot tests check the output before each deploy.],
    item("data", "backend")[Took the tooling that migrates clients from Odoo 13/16 to 18 from proof of concept to production use, designing its transformation layer, run orchestration and error handling. Each run keeps a map of the records it created, so reruns are idempotent and only add what's missing. It has moved more than 10M records across about 200 tables.],
    item("data")[#by-focus(
      [Design how data gets from the development teams' products into the BI team's pipelines, reviewing APIs and data models while features are being built so the data reporting needs is there from the start.],
      backend: [Review product APIs and data models with the development teams so new features carry the data that reporting needs.],
    )],
  )
]

#role("Software Engineer", "Jan 2024 – Aug 2025")[
  #bullets(
    item("backend")[Owned the backend of TrialPal Movi, the multi-tenant rewrite of our legacy clinical trial monitoring and reporting platform (Next.js, tRPC, DynamoDB). Average response time dropped 78% (5 s to 1.1 s).],
    item("backend")[Built its FDA 21 CFR Part 11 controls: an audit trail with versioning and hashing, validated e‑signatures, and immutable records through DynamoDB conditional writes.],
    item("backend")[Designed its tRPC API so one layer served both the web app and the tools that moved data over from the old system.],
    item("backend")[#by-focus(
      [Built Mesgo, a carbon footprint platform, from scratch with one other developer, from architecture and data model design to the full-stack build on AWS (Next.js, Lambda, S3, SES, Amplify). Grupo Energía Bogotá (energy) and Primax (fuel retail) used it to report more than 5M tonnes of CO2 emissions.],
      data: [Built Mesgo, a carbon footprint platform on AWS, from scratch with one other developer; Grupo Energía Bogotá and Primax used it for their emissions reporting.],
    )],
  )
]

#company("LIATER, Universidad Nacional de Colombia", "Bogotá, Colombia · Remote", about: [High-voltage and renewable energy research lab])

#role("Developer", "Sep 2023 – Jan 2024")[
  #bullets(
    item()[Built Quanticon Valley, a gamified learning platform (Next.js) for innovation courses at Universidad Nacional, used by more than 2,000 students over several semesters.],
  )
]

#section("Education")
#entry("Postgraduate Diploma in Machine Learning and Data Science (MLDS)", "Universidad Nacional de Colombia", "Aug 2026 – Dec 2026 (expected)", note: [Modules: Data Analysis and Visualization (done), Introduction to Machine Learning (done), Big Data (in progress)])
#entry("B.S. in Systems and Computing Engineering", "Universidad Nacional de Colombia", "2017 – 2023")

#section("Skills")
#let data-row = ("Data", [PySpark, AWS Glue, Redshift, S3, AppFlow, PostgreSQL, Pandas])
#let backend-row = ("Backend & tools", [Node.js, Next.js, tRPC, GraphQL, Lambda, DynamoDB, Odoo, Docker, SST, Git, Linux])
#let lang-row = ("Languages", [Python, SQL, TypeScript])
#let spoken-row = ("Spoken", [Spanish (native), English (full professional), Japanese (limited working), Korean (elementary)])
#skills(by-focus(
  (data-row, lang-row, backend-row, spoken-row),
  backend: (lang-row, backend-row, data-row, spoken-row),
))

#section("Certifications")
#entry(link("https://github.com/SGman98/SGman98/blob/main/certificates/2024-nida-good-clinical-practice.pdf")[Good Clinical Practice], "NIDA Clinical Trials Network", "2024")
#entry(link("https://coursera.org/verify/specialization/Q8QW7AX4A9X8")[Python for Everybody (Specialization)], "University of Michigan · Coursera", "2021")
