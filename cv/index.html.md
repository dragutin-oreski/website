# CV — Dragutin Oreški

> AI Product Engineer in Zagreb. I take problems from the people who have them to shipped software: the spec, the backend, the apps, the AI and its evaluation.

Canonical page: https://dragutinoreski.com/cv/

- One-page PDF: https://dragutinoreski.com/dragutin_oreski_cv.pdf
- Detailed PDF (two pages): https://dragutinoreski.com/dragutin_oreski_cv_detailed.pdf

## Contact

- Location: Zagreb, Croatia
- Email: mailto:dragutin.oreski@gmail.com
- LinkedIn: https://www.linkedin.com/in/dragutinoreski/
- Website: https://dragutinoreski.com/
- GitHub: https://github.com/dragutin-oreski

## Profile

Nine years in data and AI, now founding engineer at a health AI startup. I take a feature from the user's problem to release and do the technical work in between. Coding agents do much of the typing; evaluation decides what ships. Before that, I was lead AI engineer on SEERai, Best of Category in Agentic AI at the 2025 Global AI Awards. Earlier: six years of data engineering, an AI agency I co-founded, and freelance AI work in the top 3% on Upwork.

## Work Experience

### Founding Engineer @ MEGI Health — 05/2026 to present

Digital health for pregnant women, new mothers and people with heart conditions. I turn feedback from doulas, patients and clinicians into shipped features, from the spec to release.

- Closed the development loop for coding agents on mobile: connected Claude Code to a real Android phone and iPhone over USB, so agents install their own test builds, tap through them and check the result against the spec before a human looks. Write-up: https://dragutinoreski.com/blog/claude-on-a-real-phone/
- Used it to build the Bluetooth blood-pressure cuff integration in-house, work we were about to hire an outside team for (about a month). Readings now reach the app in about 2 s instead of 15 s, checked with a real cuff. The iPhone version shares the same Kotlin module and already passes all 1,419 Android test scenarios.
- Built the clinical evaluation suite that decides which model ships: ~330 LLM-judged cases run on every model or prompt change. It kept out an upgrade that scored better on average but regressed on specific clinical questions, and showed that most extra refusals came from the intent classifier, not the model.
- Built a daily review of real AI conversations with an audit trail and a defect taxonomy; its first session found a new defect class (internal pipeline text in a patient-facing reply). Found and fixed a fail-open retrieval bug that would have let an assistant cite another condition's content.
- Made the main analytics dashboard load from cache instead of timing out: all 13 charts are precomputed and checked every morning.
- Moved a 700+ dialog WhatsApp chatbot off Infobip Answers into tested Python over one weekend, ending the dependency on the vendor's builder. Write-up: https://dragutinoreski.com/blog/migrating-off-infobip-answers/
- Introduced a spec-first way of working: every feature starts with a grilling session and a one-page PRD, gets independent agent reviews, and is built by agents in reviewed steps, so one engineer can carry an epic from problem to release.
- Lead AI education for the whole company: a shared guide, company-wide Claude skills and a role-by-role adoption plan.

### Lecturer @ Algebra Bernays — 04/2026 to 07/2026

- Taught a 60-hour course on AI benefits and risks: AI, machine learning and deep learning through guided demos and exercises, tied to business use cases, ethics and responsible adoption.
- Built UI Suputnik, a Croatian-language companion site for revisiting concepts between lectures: https://dragutinoreski.com/courses/ui-suputnik/

### Lead AI Engineer @ QED Code — 12/2024 to 05/2026

- Worked exclusively on SEERai by Galorath, named 2025 Global AI Awards Best of Category in Agentic AI.
- Designed a LangGraph multi-agent system that generates project breakdowns from private customer documents.
- Developed a private RAG platform for secure document chat and agentic workflows.
- Optimized self-hosted Llama models (speculative decoding, caching) for performance and cost.
- Set up Langfuse for observability and DeepEval for evaluation; ran company-wide Claude Code usage policies and upskilling.

### Freelance AI Engineer (Top 3% on Upwork) — 03/2024 to 12/2024

- Independent consultant; took part in pre-sales for the main clients.
- Chatbots: AI Therapist (CBT-based anxiety support), TeslAI (multilingual Nikola Tesla visitor guide for the Karlovac Tourist Board, https://teslai.netlify.app/), Chat with DB.
- Multi-agent systems: Storyteller (CrewAI) and RAG with LangGraph; an AI product matching system.
- A simulation engine for testing betting parameters, Dialogflow assistants, and a tool for large-scale custom videos.
- Profile: https://www.upwork.com/freelancers/dragutino

### Co-founder / Team Lead @ Upp Agency — 09/2023 to 03/2024

- Co-founded an AI and data engineering agency; led a team of 5 maintaining data pipelines and dashboards.
- Designed and migrated infrastructure to dbt, Snowflake, Prefect and Kubernetes.

### Data Engineer @ CIAL D&B — 08/2017 to 09/2023

- Designed distributed ELT pipelines: automated data processing with monitoring and analytics.
- Ran entity and company matching for Latin-American markets on an existing NLP-based matching system.
- Worked with business analysts to turn requirements into data products; set up mentoring for new hires.

### Engineer for Information Systems @ HT — 02/2017 to 08/2017

## Skills

- LLMs in products: Claude (Opus, Sonnet) on Bedrock; self-hosted Llama with vLLM (speculative decoding, caching); RAG, multi-agent systems, LangGraph, CrewAI, AG2, LangChain.
- LLM evaluation: offline (LLM-as-judge benchmarks and regression checks for model and prompt changes) and online (tracing and review of production conversations); DeepEval, Langfuse, Phoenix, AgentOps.
- Coding agents: Claude Code, Codex, context engineering, custom skills, multi-agent workflows, sandboxed agents on real devices.
- Python & data: Python, FastAPI, SQL, Postgres, Qdrant, Elasticsearch, Redis, Kafka, dbt, Snowflake, Prefect, Superset.
- With coding agents: Django, React, React Native (Expo), Kotlin (Bluetooth LE), Swift and SwiftUI. I set the spec and check the result on a real device; agents write most of the code.
- Cloud: AWS (Bedrock, SageMaker, S3, EC2), Terraform, Docker, Kubernetes, GCP (Cloud Run).
- Product: interviews and grilling, one-page PRDs, ticket breakdowns, release videos.

## Education

- MSc, Information and Communication Technology — Faculty of Electrical Engineering and Computing, University of Zagreb, 2013–2016.
- Erasmus exchange, Faculty of Engineering Science — KU Leuven, Belgium, 2014–2015. Department of Biomedical Engineering; machine learning, genetic algorithms, SVM, brain-computer interfaces.
- BSc, Electrical Engineering and IT — Faculty of Electrical Engineering and Computing, University of Zagreb, 2010–2013.

## Training & Coaching

- Soft Skills Trainer, 2015–2024: trained as a trainer at EESTEC; 500+ hours delivered on communication, emotional intelligence, motivation, leadership and presentation skills; organised Train-the-Trainer events and a Leadership Summer School.
- Psychotherapy studies, 2019–2021: two years of logotherapy studies on human motivation and behaviour.
- Coaching, 2018: intensive coaching course, World Coaching Organisation (https://www.worldcoaching.com/).

## Volunteering

- Croatian Coaching Association (https://huc.hr/), 2020–2022: board member.
- SKAC Palma (https://www.skac.hr/), 2020: board member of the Jesuit-run student centre in Zagreb.
- eSTUDENT (https://estudent.hr/), 2011–2016: board member of Croatia's most active student organisation (400+ members).
- EESTEC (https://eestec.net/), 2011–2018: board and supervisory board member, trainer.

## Internships

- English Teacher, Malang, Indonesia, 2016.
- Autonomous robot researcher, Poza Rica, Mexico, 2015.
- SQL Intern, IN2 group, Zagreb | Belgrade, 2014.

## Side Projects

- ParkBar (open source): a macOS menu bar app for parked Claude Code sessions — https://github.com/dragutin-oreski/parkbar
- SpendBar (open source): usage limits across several Claude Code and Codex accounts, with a weekly burn-rate projection — https://github.com/dragutin-oreski/spendbar
- RigBar (open source): what is eating your Mac's memory while coding agents work, and which session started each simulator, emulator or container — https://github.com/dragutin-oreski/rigbar
- Pokedex: a handheld Raspberry Pi object-recognition build — https://dragutinoreski.com/side-projects/pokedex/
- Strategy analyzer: a harness for comparing trading strategy backtests — https://strategy.dragutinoreski.com/

## Writing

- Giving Claude a real phone (2026): https://dragutinoreski.com/blog/claude-on-a-real-phone/
- Migrating 700+ chatbot dialogs off Infobip Answers with Claude Code (2026): https://dragutinoreski.com/blog/migrating-off-infobip-answers/
- Life is a marathon, not a sprint (2018, Medium): https://medium.com/@dragutin.oreski/life-is-a-marathon-not-a-sprint-e55da2f40717
