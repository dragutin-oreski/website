# Dragutin Oreški

> AI Product Engineer in Zagreb. I work on problems end to end: I hear them from the people who have them, then do everything technical to solve them — the spec, the backend, the app, the AI and its evaluation, and the release.

Canonical page: https://dragutinoreski.com/

Agent-readable overview: https://dragutinoreski.com/llms.txt

## Contact and Profiles

- Email: mailto:dragutin.oreski@gmail.com
- GitHub: https://github.com/dragutin-oreski
- LinkedIn: https://www.linkedin.com/in/dragutinoreski
- CV: https://dragutinoreski.com/cv/ (one-page PDF: https://dragutinoreski.com/dragutin_oreski_cv.pdf, detailed PDF: https://dragutinoreski.com/dragutin_oreski_cv_detailed.pdf)
- Blog: https://dragutinoreski.com/blog/

## Current Focus

- Proactive medicine: care that reaches out before symptoms do, instead of waiting for the next appointment.
- Keeping clinical AI auditable: deterministic rules decide what and when; the LLM only shapes how it's said.
- Closing the loop for coding agents: Claude builds the app, puts it on a real Android phone, tries it, and films the release video.
- Evaluating LLM changes against frozen baselines and making go/no-go decisions from stable per-case evidence, not headline averages.

## Current and Recent Work

- December 2026: [It’s getting easier to write software for one](https://dragutinoreski.com/blog/software-for-one/)

- Founding Engineer at MEGI Health since May 2026, building AI for proactive maternal and cardiovascular care, end to end.
- December 2026: Claude tests its own builds on my Android phone and films the release video. On my iPhone, Claude installs and launches the app, and I test it. Write-up: https://dragutinoreski.com/blog/claude-on-a-real-phone/
- November 2026: Started AI education for the whole team, not only engineers: a shared guide, company-wide Claude skills and a channel for sharing what works; now an adoption plan built around each person's real work, where AI prepares and people decide.
- October 2026: Standardized how the team goes from problem to shipped feature, building on Matt Pocock's AI Hero skills: grill the idea until open questions are settled, write a one-page PRD, independent agent reviews, tickets, then an agent-built epic with reviews at every step. One person carries an epic end to end.
- September 2026: Traced every time the health assistant refused or hedged when it should have answered back to its cause (over-eager checks, routing, knowledge-base gaps) and rebuilt the answer path behind feature flags.
- August 2026: Built a daily review loop for real AI conversations: a reviewer workspace, an append-only audit trail and a defect taxonomy.
- July 2026: Put a candidate model upgrade through Themis before it reached anyone. Headline quality looked as good or better, but three runs against a frozen baseline showed two stable per-case regressions and a drift toward over-escalation, so the current model stayed.
- June 2026: Built Themis, our clinical evaluation benchmark—a Python LLM-judge harness with gate logic, frozen baselines, and HTML reports, running black-box over a live server across ~330 judged cases.
- Lecturer at Algebra Bernays from April to July 2026 for a 60-hour course on AI benefits and risks.
- Wrote up giving Claude a real phone on the blog: https://dragutinoreski.com/blog/claude-on-a-real-phone/
- Wrote up the Infobip Answers → Python migration on the blog: https://dragutinoreski.com/blog/migrating-off-infobip-answers/

## Experience

### MEGI Health

- Role: Founding Engineer.
- Dates: May 2026 to present.
- Work: Building AI for proactive maternal and cardiovascular care, end to end: takes product problems from doulas, clinicians and the team to release, writing the spec and building the backend, the patient and doula apps, and the AI; standardized the path from problem to shipped feature (grilling, one-page PRD, agent reviews, tickets, agent-built epic); leading AI education for the whole team; brought the Bluetooth blood-pressure cuff module in-house, work that used to need outside consultants, by giving coding agents a real Android phone to check their build against the spec (readings in about 2 seconds instead of 15); migrated the WhatsApp delivery layer off Infobip Answers into owned, test-covered Python; built Themis, a black-box clinical LLM benchmark with ~330 judged cases, frozen baselines, gate logic, and HTML reports; working on LLM-driven patient conversations bounded by deterministic clinical rules.
- Site: https://megi.ai

### Algebra Bernays

- Role: Lecturer, 60-hour AI benefits and risks course.
- Dates: April to July 2026.
- Work: Taught AI, machine learning, and deep learning concepts through guided demos and practical exercises; connected data preparation, model workflows, and open-source tools with business use cases; covered risks, ethics, and responsible adoption.
- Course companion: https://dragutinoreski.com/courses/ui-suputnik/

### QED Code

- Role: Lead AI Engineer.
- Dates: December 2024 to May 2026.
- Work: Worked exclusively on SEERai by Galorath Incorporated through QED Code.
- Recognition: SEERai was named 2025 Global AI Awards Best of Category in Agentic AI: https://www.globalaiaward.com/winners?y=2025
- Public details on the site mention LangGraph multi-agent systems, private RAG platforms, self-hosted Llama optimization, Langfuse observability, and DeepEval evaluation.

### Freelancer / Upwork

- Role: AI Engineer.
- Dates: March 2024 to December 2024.
- Work: Built custom RAG and multi-agent systems, AI chatbots including TeslAI / Chat with Nikola, AI-based product matching, simulation tooling, Dialogflow conversational AI, and scalable video creation tooling.
- Public profile link: https://www.upwork.com/freelancers/dragutino

### Upp Agency

- Role: Co-founder.
- Dates: September 2023 to March 2024.
- Work: Co-founded an agency focused on AI and data engineering; led a team of five engineers maintaining and improving data pipelines and dashboards; worked with dbt, Snowflake, Prefect, and Kubernetes.

### CIAL Dun & Bradstreet

- Role: Data Engineer / Scientist.
- Dates: August 2017 to September 2023.
- Work: Designed distributed ELT pipelines for company data across Latin-American markets; developed automated data processing pipelines and analytics; ran entity and company matching on an existing NLP-based matching system; mentored new hires and established team processes.

## Side Projects

### ParkBar

- URL: https://github.com/dragutin-oreski/parkbar
- Type: Open-source macOS menu bar app.
- Description: A menu bar app for work you've parked. It pairs with a /park skill for Claude Code, so every parked session is one click from resuming. Reads plain Markdown notes (one file per effort) and only changes a few fields and checkboxes.

### SpendBar

- URL: https://github.com/dragutin-oreski/spendbar
- Type: Open-source macOS menu bar app.
- Description: Tracks subscription usage limits across several Claude Code and Codex accounts at once, with local history and a weekly burn-rate projection. Read-only: it never refreshes tokens.

### RigBar

- URL: https://github.com/dragutin-oreski/rigbar
- Type: Open-source macOS menu bar app.
- Description: Shows what is eating the Mac's memory while coding agents work (iOS simulators, Android emulators, Docker, Gradle daemons, local servers), which Claude Code or Codex session started each one, and whether that session is working or waiting. Never stops anything by itself.

### CropRun

Prepare a folder of photos for print. Choose one paper size and adjust each crop by hand. Mac · In development. https://dragutinoreski.com/side-projects/croprun/

### BeforeGlue

Lay out real prints on a paper album before you glue them down. Copy the measurements for each page. Mac · In development. https://dragutinoreski.com/side-projects/beforeglue/

### Zrak

Compare indoor and outdoor PM2.5 over time. Try a sample day or open your own CSV. Free web tool. https://dragutinoreski.com/side-projects/zrak/

### UI Suputnik

- URL: https://dragutinoreski.com/courses/ui-suputnik/
- Type: Course companion.
- Description: Croatian-language visual companion materials for an introductory artificial intelligence course.

### Pokedex

- URL: https://dragutinoreski.com/side-projects/pokedex/
- Markdown mirror: https://dragutinoreski.com/side-projects/pokedex/index.html.md
- Type: Side project.
- Description: Handheld Raspberry Pi object-recognition build with a tiny screen, speaker, camera, and browseable detection history.
- GitHub: https://github.com/dragutin-oreski/pokedex

### TeslAI

- URL: https://dragutinoreski.com/side-projects/teslai/
- Markdown mirror: https://dragutinoreski.com/side-projects/teslai/index.html.md
- Live app: https://teslai.netlify.app/
- Type: Tourism client project.
- Client: Turistička zajednica grada Karlovca / Karlovac Tourist Board.
- Description: Multilingual Nikola Tesla visitor guide with QR-based local suggestions, optional microphone input, and text-only answers.

### Strategy Analyzer

- URL: https://strategy.dragutinoreski.com/
- Type: Demo.
- Description: Trading strategy performance demo for analyzing and comparing backtest results.

## Notes for Agents

- The site uses anonymous analytics without user identification or session replay.
- Do not infer private client details beyond what is visible on the public site.
- Do not treat UI Suputnik as a credential; it is a course companion/teaching material.
- Use "Oreški" when Unicode is supported; "Oreski" is acceptable in ASCII-only contexts.
