<h1 align="center">Sebastian Garnica</h1>
<p align="center"><b>Data & Backend Engineer</b> · Bogotá, Colombia 🇨🇴</p>
<p align="center">UTC-5, full overlap with US Eastern/Central hours · Open to full-time employment, direct or via EOR</p>

<p align="center">
  <a href="https://www.linkedin.com/in/sebastiangarnica"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>
  <a href="mailto:bastiangarnica@gmail.com"><img src="https://img.shields.io/badge/Email-EA4335?style=for-the-badge&logo=gmail&logoColor=white" alt="Email" /></a>
  <a href="https://github.com/SGman98/SGman98/releases/download/cv/Sebastian_Garnica_CV_EN_nophoto.pdf"><img src="https://img.shields.io/badge/CV-English-2ea44f?style=for-the-badge&logo=readthedocs&logoColor=white" alt="CV (English)" /></a>
  <a href="https://github.com/SGman98/SGman98/releases/download/cv/Sebastian_Garnica_CV_ES.pdf"><img src="https://img.shields.io/badge/CV-Español-2ea44f?style=for-the-badge&logo=readthedocs&logoColor=white" alt="CV (Español)" /></a>
</p>

---

### 👋 About me

I'm a data engineer at [Integra IT](https://www.integrait.co) in Bogotá, and I came to data from backend work. Most of my time goes into our AWS data platform (Glue, PySpark, Redshift), which gives the BI team the data to report on a clinical trial management product with clients in several countries. I also work between the analytics/BI team and the developers, reviewing product APIs and data models so new features show up correctly in reporting.

I designed the Redshift warehouse the BI team reports from. It brings roughly 100 tables from 17 Odoo databases (12 clients) into one model, with about as many views on top. The Glue/PySpark framework that loads it is config-driven, so a new client needs no new code, and regression snapshot tests check the output before each deploy.

I also took the tooling that moves clients from Odoo 13/16 to 18 from a proof of concept to production use. Reruns are idempotent, and it has moved more than 10M records across about 200 tables so far.

My backend work is in TypeScript: APIs and services with tRPC, Node.js, Next.js and DynamoDB. In December 2026 I finished the Machine Learning and Data Science (MLDS) diploma at Universidad Nacional de Colombia, whose credits count toward a master's there.

My work code is private, so the repos here are mostly university and side projects.

### 📂 Projects

**[AIMS](https://github.com/SGman98/AIMS)**: an academic information system built by a team of six for the Software Architecture course at Universidad Nacional. It runs as seven microservices, six of them with their own database (MySQL, PostgreSQL or MongoDB), behind a GraphQL API gateway, with RabbitMQ for messaging and Nginx proxies with TLS in front, all wired together with Docker Compose. I set up the overall composition and built the [API gateway](https://github.com/SGman98/aims_api_gateway) (TypeScript, Apollo Server), the [grading service](https://github.com/SGman98/aims_grading_ms) (Rust, Rocket, MongoDB) and the [mobile app](https://github.com/SGman98/aims_mobile_app) (Flutter).

### 🛠️ Tech stack

**Data & Cloud**

<p>
  <img src="https://img.shields.io/badge/Apache%20Spark-E25A1C?style=flat-square&logo=apachespark&logoColor=white" alt="Apache Spark" />
  <img src="https://img.shields.io/badge/AWS%20Glue-8C4FFF?style=flat-square&logo=amazonwebservices&logoColor=white" alt="AWS Glue" />
  <img src="https://img.shields.io/badge/Redshift-8C4FFF?style=flat-square&logo=amazonredshift&logoColor=white" alt="Amazon Redshift" />
  <img src="https://img.shields.io/badge/S3-569A31?style=flat-square&logo=amazons3&logoColor=white" alt="Amazon S3" />
  <img src="https://img.shields.io/badge/DynamoDB-4053D6?style=flat-square&logo=amazondynamodb&logoColor=white" alt="DynamoDB" />
  <img src="https://img.shields.io/badge/Lambda-FF9900?style=flat-square&logo=awslambda&logoColor=white" alt="AWS Lambda" />
  <img src="https://img.shields.io/badge/Pandas-150458?style=flat-square&logo=pandas&logoColor=white" alt="Pandas" />
  <img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL" />
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white" alt="MySQL" />
  <img src="https://img.shields.io/badge/MongoDB-47A248?style=flat-square&logo=mongodb&logoColor=white" alt="MongoDB" />
  <img src="https://img.shields.io/badge/Google%20Cloud-4285F4?style=flat-square&logo=googlecloud&logoColor=white" alt="Google Cloud" />
</p>

**Languages & Backend**

<p>
  <img src="https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python" />
  <img src="https://img.shields.io/badge/SQL-336791?style=flat-square&logo=databricks&logoColor=white" alt="SQL" />
  <img src="https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white" alt="TypeScript" />
  <img src="https://img.shields.io/badge/Rust-000000?style=flat-square&logo=rust&logoColor=white" alt="Rust" />
  <img src="https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=nodedotjs&logoColor=white" alt="Node.js" />
  <img src="https://img.shields.io/badge/Next.js-000000?style=flat-square&logo=nextdotjs&logoColor=white" alt="Next.js" />
  <img src="https://img.shields.io/badge/tRPC-2596BE?style=flat-square&logo=trpc&logoColor=white" alt="tRPC" />
  <img src="https://img.shields.io/badge/GraphQL-E10098?style=flat-square&logo=graphql&logoColor=white" alt="GraphQL" />
  <img src="https://img.shields.io/badge/Spring%20Boot-6DB33F?style=flat-square&logo=springboot&logoColor=white" alt="Spring Boot" />
</p>

**DevOps & Tools**

<p>
  <img src="https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white" alt="Docker" />
  <img src="https://img.shields.io/badge/Linux-FCC624?style=flat-square&logo=linux&logoColor=black" alt="Linux" />
  <img src="https://img.shields.io/badge/Nginx-009639?style=flat-square&logo=nginx&logoColor=white" alt="Nginx" />
  <img src="https://img.shields.io/badge/RabbitMQ-FF6600?style=flat-square&logo=rabbitmq&logoColor=white" alt="RabbitMQ" />
  <img src="https://img.shields.io/badge/GitHub%20Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white" alt="GitHub Actions" />
  <img src="https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white" alt="Git" />
</p>

Rust, Spring Boot, RabbitMQ, MySQL, MongoDB and Nginx come from university and side projects (see AIMS above).

### 📜 Certifications

- **Machine Learning and Data Science (MLDS) diploma** · Universidad Nacional de Colombia (2026) · [certificates](./certificates/2026-unal-mlds)
- **Good Clinical Practice** · NIDA Clinical Trials Network (2024)
- **AWS Academy Graduate: Introduction to Cloud** · AWS Academy (2023) · [badge](https://www.credly.com/badges/013a0cbc-f3f2-4b49-855a-e7672a40267e)
- **Python for Everybody** · University of Michigan (2021) · [verify](https://coursera.org/verify/specialization/Q8QW7AX4A9X8)
- **Algorithmic Toolbox** · UC San Diego (2021) · [verify](https://coursera.org/verify/MUCM36M4NM9B)

All files and verification links: [certificates](./certificates)

### 📊 GitHub stats

<p>
  <img src="https://github-readme-stats.vercel.app/api?username=SGman98&show_icons=true&count_private=true&hide_border=true&theme=transparent&title_color=0891b2&icon_color=0891b2" alt="GitHub stats" height="165" />
  <img src="https://github-readme-stats.vercel.app/api/top-langs/?username=SGman98&layout=compact&hide_border=true&theme=transparent&title_color=0891b2" alt="Top languages" height="165" />
</p>

---

<p align="center"><i>I'm happy to talk about data engineering, cloud architecture or ML. The easiest way to reach me is <a href="https://www.linkedin.com/in/sebastiangarnica">LinkedIn</a>.</i></p>
