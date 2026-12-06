# Complete Career Timeline

## Staff Software Engineer
**just3ws (Independent)** | Chicago, IL | February 2026 - Present

Architected and operating self-hosted production platforms across Ruby on Rails 8,
PostgreSQL 18 (pgvector), TypeScript, and local Metal GPU AI inference runtimes,
combining deterministic state engines, autonomous media processing pipelines, and
distributed OpenTelemetry observability.

**Highlights:**
- Autonomous Media Pipeline & Local AI RAG Microservice: Architected a Rails 8, Solid
  Queue, and PostgreSQL 18 (pgvector) media ingestion and publishing platform with
  on-device Metal GPU Whisper transcription, hybrid lexical and vector semantic search
  via Reciprocal Rank Fusion (RRF), local LLaMA 3.1 RAG synthesis via RubyLLM,
  OpenTelemetry distributed tracing, Ahoy analytics, and PgHero query tuning across 270+
  processed video masters.
- Forensic Audio DSP Restoration & Independent Verification (dehum): Engineered a
  deterministic 5-stage FFmpeg audio restoration and clock-drift synchronization
  pipeline (atempo, adeclick, highpass, afftdn, and 8-harmonic 60 Hz notch cascade)
  eliminating electromagnetic interference and corona discharge crackle recorded under
  345,000-volt transmission lines while preserving lossless video streams.
- Technical Conversation Archive & Knowledge Graph: Built and curated a
  contract-validated oral history platform preserving 218 technical interviews with
  Software Craftsmanship, Ruby, and JVM practitioners, enforcing build-time schema
  verification, speaker diarization, and semantic knowledge graph cross-linking across
  500+ indexed pages.
- Deterministic State Engine & Verification Platform (Phalanx Duel): Engineered a
  server-authoritative real-time tactical game platform in TypeScript, Node.js,
  PostgreSQL, and WebSockets featuring a pure deterministic rules engine, append-only
  replayable action ledger, OpenTelemetry trace propagation, and property-based CI
  verification gates across the complete state lifecycle.
- Multi-Source Ingestion & Prompt-Injection Defense (WWWorkRemote): Designed a Rails 8
  and pgvector semantic matching platform with a Manifest V3 Chrome extension across 16
  ATS adapters and a 4-stage prompt-injection guardrails pipeline screening untrusted
  scraped text before local LLM evaluation.

## Staff Software Engineer
**Phalanx Duel** | Chicago, IL | January 2022 - Present

Designing and building a real-time tactical game platform as a hands-on laboratory for
deterministic systems, product architecture, and controlled AI-assisted engineering.

**Highlights:**
- Designed a deterministic engine with replayable action logs and server-authoritative
  state transitions, making complex outcomes reproducible and independently verifiable.
- Built replay validation, adversarial coverage, and CI verification gates so state
  transitions can be checked across the complete lifecycle.
- Engineered controlled agent workflows with bounded tasks, acceptance criteria,
  automated checks, and human-reviewed outputs rather than treating model output as
  authority.

## Principal Architect
**WWWorkRemote** | Independent Project | January 2021 - Present

Rails 8 platform for multi-source job ingestion, semantic matching, and application
automation, built as a working laboratory for local-first LLM orchestration and treating
scraped third-party text as hostile input.

**Highlights:**
- Multi-Source Data Ingestion: Built a multi-source Rails ingestion pipeline and
  PostgreSQL storage schema, unifying fragmented job market datasets for structured
  downstream analysis.
- Semantic Search & Embeddings: Implemented vector search embeddings via pgvector,
  enabling high-precision semantic matching between complex candidate profiles and job
  requirements.
- Local-First AI Orchestration: Designed provider-agnostic LLM orchestration layer
  (llama.cpp/Ollama with hosted Claude fallback), enforcing local-first inference for
  sensitive data with per-call model routing.
- Prompt Injection Defense: Built a 4-stage guardrails pipeline screening untrusted
  scraped text via weighted heuristics and instruction-density scoring before model
  ingestion.
- Browser Extension & Lifecycle Capture: Built an MV3 Chrome extension with 16 provider
  adapters that extracts postings from live ATS pages and captures full application
  lifecycles.
- Architectural Constraint Injection: Injected static analysis rules and architectural
  constraints into model context windows, preventing drift between generated outputs and
  security contracts.

## Staff Software Engineer & Curator
**Technical Conversation Archive** | Chicago, IL | January 2011 - Present

Recorded, and later restored, an archive of 218 technical interviews and 270+ video
masters with practitioners from the Ruby, JVM, and Software Craftsmanship movements,
using a local-only AI pipeline and Rails 8 media microservice to transcribe, index with
pgvector, and cross-link primary-source material into a searchable knowledge graph.

**Highlights:**
- Autonomous Media Pipeline & Hybrid Search: Architected a Rails 8, Solid Queue, and
  PostgreSQL 18 (pgvector) microservice that ingests raw recordings, runs on-device
  Whisper transcription and speaker diarization, indexes 768-dimensional embeddings for
  hybrid RRF search, and orchestrates YouTube publishing with zero disk waste.
- Local-Only AI Restoration Pipeline: Built a Whisper and local-LLM pipeline that
  transcribes, diarizes, and structures long-form interview audio entirely on-device,
  keeping a large private media corpus off third-party inference services.
- Schema-Validated Content Platform: Built a contract-validated data layer where every
  interview, asset, and transcript is checked against an explicit schema at build time,
  with referential-integrity checks that fail the build rather than publishing broken
  data.
- Semantic Cross-Linking & Taxonomy Generation: Engineered a topic taxonomy, knowledge
  graph, and semantic cross-links across the corpus, turning an unstructured media
  archive into navigable, individually indexed pages.
- Primary-Source Capture & Digital Archaeology: Conducted the original interviews
  on-site at GOTO Conference, Software Craftsmanship North America, RailsConf, and
  WindyCityRails with practitioners including Dave Thomas, Stuart Halloway, Corey
  Haines, Sandro Mancuso, and Micah Martin, and recovered archival recordings across
  defunct platforms.

## Associate Director, Staff Engineer
**OneMain Financial** | Remote | January 2021 - February 2026

Appointed as Senior Technical IC and Software Architecture Lead for the Acquisition lane
of a regulated financial enterprise. Mapped the entire loan acquisition and origination
pipeline end-to-end from visit to booked loan using the Panoramic View technique of
longitudinal and latitudinal analysis from desktop browser to mainframe and back again
at each step, and applied the same depth to the Affiliate API. Engineered an automated
5-phase PII deletion engine across 30+ tables, deployed enterprise distributed
observability, and guided cross-team platform reliability.

**Highlights:**
- Originations IC Delivery & Instant Disbursement: Led the Originations Verification
  squad through consecutive Exceeds Expectations ratings, architecting and shipping an
  instant loan disbursement pipeline (funding to debit cards in minutes). Appointed
  Software Architect for the Acquisition Lane, later converting to Associate Director,
  Staff Engineer.
- Acquisition Workflow Enablement & Architecture Discovery: Founded the Acquisition Lane
  enablement team; mapped the loan acquisition and origination pipeline end-to-end from
  visit to booked loan (desktop browser to mainframe and back again at each step) and
  the Affiliate API at the same depth, identifying seven distinct lending funnels with a
  tracking initiative; architected an automated 5-phase PII remediation deletion engine
  across 30+ tables.
- Enterprise Resilience & DynamoDB Session Remediation: Diagnosed and eliminated a
  critical session-cookie overflow defect that caused 4% silent traffic loss of digital
  loan applications during e-signing; architected zero-downtime blue/green migration to
  DynamoDB session store with zero incidents.
- Enterprise Trace & Operational Alignment: Architected distributed telemetry across
  Rails distributed monoliths, MuleSoft APIs, and IBM mainframe backends; partnered
  directly with Cybersecurity, EMC, SRE, and Incident Command to align monitoring with
  end-to-end distributed tracing.
- Community Enablement & Sustainable Handoff: Founded Geekfest@OMF and ran recurring
  peer-learning sessions for more than a year, coaching engineers across teams. Then
  founded and led the OpenTelemetry Working Group from 2024 through 2025, growing
  cross-lane participation to 40+ engineers and transferring ownership as dedicated
  observability capabilities were staffed.
- Applied AI & Innovation Leadership: Placed in two corporate hackathons building
  conversational agents with Rasa and a schema inference prototype; pioneered local LLM
  orchestration and privacy-conscious AI developer tooling at Geekfest@OMF.

## Senior Backend Developer
**SK Holdings, Inc.** | Chicago, IL | January 2019 - December 2020

Led backend stability, performance, and modernization for high-traffic Rails products,
improving full-text search, campaign delivery pipelines, and data layer reliability
while systems remained under production load.

**Highlights:**
- Search Infrastructure Modernization: Eliminated external cluster failure modes and
  reduced operating footprint by migrating legacy Sphinx to optimized MySQL full-text
  search and relational indices under live production traffic.
- Zero-Downtime Rails Upgrades: Led Ruby and Rails framework upgrades across core
  applications, sequencing database migrations to ensure zero downtime during platform
  modernization.

## Senior Software Developer
**ActiveCampaign** | Chicago, IL | September 2018 - December 2018

Short-term senior contract on the Contacts team of a large-scale PHP/MySQL CRM platform.
Focused on testability, performance, and change safety inside a tightly coupled legacy
backend while extending the Ember.js frontend test suite.

**Highlights:**
- Legacy Query Modernization: Replaced ad-hoc global data access with structured,
  cacheable query patterns in the PHP backend, enabling unit testability and sub-second
  query execution.
- Frontend Verification Gates: Hardened Ember.js automated test suites across core CRM
  contact workflows, creating safety gates that enabled non-breaking legacy PHP
  refactoring.

## Principal Consultant
**Tandem** | Chicago, IL | August 2018 - August 2018

Conducted an on-site architectural and operational assessment for an at-risk federal
software program (DoD MEPS), delivering viability analysis and risk mitigation
recommendations directly to executive leadership.

**Highlights:**
- Federal Program Viability Assessment: Conducted on-site operational research at DoD
  military processing facilities (MEPS), identifying critical disconnects between
  enlistment workflows and proposed software models.
- Executive Architecture Advisory: Delivered architectural risk analysis directly to
  executive leadership, defining remediation paths to mitigate contractual and delivery
  liabilities.

## Senior Software Developer
**BenchPrep** | Chicago, IL | March 2017 - February 2018

Owned enterprise assessment workflows, leading correctness and platform security in a
high-concurrency environment.

**Highlights:**
- Assessment Query Optimization: Optimized complex PostgreSQL calculations across
  high-stakes exam scoring engines, eliminating calculation drift and reducing query
  latency.
- JWT Response Verification: Implemented JWT-based cryptographic payload signing and
  once-only processing, securing exam submission pipelines against client-side
  tampering.
- Secure Embedded Client APIs: Designed secure cross-origin API boundaries for embedded
  enterprise assessment clients, establishing explicit authentication and trust
  contracts.

## Senior Software Developer
**ReachLocal** | Remote | March 2015 - November 2016

Owned API design and modernization strategy, leading incremental legacy migration for a
high-volume digital marketing platform.

**Highlights:**
- Strangler-Fig Modernization: Architected incremental modernization roadmap, replacing
  a high-risk full rewrite with a phased Strangler-Fig migration under production load.
- Internal API Gateway: Built internal API Gateway with standardized JSON contracts and
  token authentication, safely isolating legacy backend services.
- Automated CI/CD Verification: Introduced automated static analysis and security
  scanning into deployment pipelines, preventing regression and vulnerability drift.

## CTO
**KloboMedia** | Remote | March 2014 - September 2016

Owned end-to-end platform architecture, leading high-throughput data integration for an
early-stage social media startup. The product, TheSocReport, ended when the upstream
data taps closed: Twitter's firehose shutdown and the closing of Facebook's and
Instagram's user-intelligence APIs removed the inputs the analytics depended on.

**Highlights:**
- Architected a social analytics platform integrating Twitter, Facebook, and Instagram
  APIs, delivering unified audience engagement metrics.
- Designed an asynchronous ingestion pipeline using Sidekiq Enterprise and Redis,
  processing real-time social streams under burst traffic.
- Implemented a PostgreSQL JSONB document storage architecture, allowing fast schema
  evolution across heterogeneous third-party API payloads.
- Automated multi-cloud deployment pipelines across Heroku and AWS, establishing
  reproducible staging and production infrastructure.

## Open-Source Transition Lead
**Coderwall** | Remote | January 2014 - December 2014

At Assembly, led the open-source transition of the Coderwall developer reputation
platform, a Y Combinator-backed professional network for software engineers (856 GitHub
stars, 304 forks). Delivered security hardening, proprietary service extraction,
infrastructure modernization, and community leadership as the top contributor to the
open-source codebase.

**Highlights:**
- Open-Source Transition & Security Hardening: Led open-source transition for a
  YC-backed developer network (856 GitHub stars, 304 forks), closing critical SQL
  injection, XSS, and Symbol DoS vulnerabilities before public release.
- Proprietary Service Decoupling: Extracted proprietary billing engines and scoring
  algorithms into isolated backend services with clean API stubs, safeguarding business
  logic.
- Database Migration & Sidekiq Modernization: Executed two-phase database migration from
  MongoDB to PostgreSQL and converted legacy Resque jobs to Sidekiq, cutting operational
  costs.

## Senior Software Developer
**Upcity** | Remote | October 2013 - February 2014

Owned payment integrations and local development infrastructure, leading system
modernization for an SOA-based marketing platform.

**Highlights:**
- Integrated the Chargify subscription payment platform, launching self-service
  recurring billing and account management.
- Standardized local development environments using multi-VM Vagrant orchestration,
  eliminating developer environment drift against production.

## Senior Software Developer
**Viewpoints** | Chicago, IL | May 2013 - October 2013

Owned core business system development, leading AWS deployment modernization and CI
implementation.

**Highlights:**
- Implemented custom tracking and analytics tools, enabling targeted monetization and
  direct platform revenue.
- Standardized automated testing and staging environments, establishing reliable
  continuous integration across the engineering team.
- Streamlined AWS deployment pipelines and server images, eliminating deployment
  downtime during peak consumer traffic spikes.

## Software Engineer & Technical Onboarding Lead (Fraud & Taxonomy Systems)
**Groupon** | Chicago, IL | July 2011 - May 2013

Owned core backend systems for fraud and taxonomy, leading global engineering enablement
during hyper-growth.

**Highlights:**
- Centralized Taxonomy Service: Implemented merchant taxonomy service in Java and MySQL,
  eliminating categorization drift across distributed product teams during hypergrowth.
- Analytical Fraud Detection: Built analytical fraud detection queries in Vertica and
  conducted exploratory spikes on Hadoop and Clojure for transaction anomaly scoring.
- Merchant Analytics Pipelines: Built high-throughput merchant analytics tools in Ruby
  and CouchDB, surfacing market insights for global sales operations.
- Global Engineering Enablement: Redesigned technical onboarding curricula,
  standardizing engineering practices and shortening time-to-first-commit for 100+
  global engineering hires.

## Software Engineer
**Obtiva** | Chicago, IL | August 2009 - July 2011

Delivered backend systems and services as a consultant across multiple clients,
including Sears, Leapfrog Online, and Groupon, supporting early-stage scaling and
data-driven operations in high-growth environments.

**Highlights:**
- Self-Service Analytics Platforms: Built reporting platforms for Leapfrog Online,
  enabling business stakeholders to query and export data warehouse analytics
  autonomously.
- Enterprise B2B Catalog Services: Developed commercial B2B sales and product catalog
  integration services for Sears, opening new enterprise revenue streams.
- Hypergrowth Transaction Pipelines: Engineered deal-processing services and fraud
  analysis pipelines at Groupon, stabilizing backend transaction infrastructure during
  extreme user growth.

## Principal Developer
**Business Decisions, Inc.** | Remote | October 2008 - August 2009

Owned all technical strategy and system development, leading lifecycle modernization for
multi-firm consulting teams.

**Highlights:**
- Directed technical strategy and end-to-end software development across multi-firm
  consulting teams, establishing reliable delivery standards.
- Automated continuous integration pipelines using Subversion and CruiseControl.NET,
  eliminating manual build errors.
- Engineered standardized VMware development environments, reducing contractor
  onboarding time from days to hours.

## Assistant Vice President, Application Developer
**JPMorgan Chase & Co.** | Chicago, IL | April 2008 - October 2008

Owned cross-system integration stability, leading defect resolution in regulated
financial workflows.

**Highlights:**
- Diagnosed and resolved complex distributed integration failures across SOAP-based web
  services, restoring reliability to high-value financial transaction workflows.
- Eliminated data desynchronization bugs between .NET middle-tier services and legacy
  mainframe accounting systems, ensuring exact reporting accuracy for institutional
  clients.

## Senior .NET Developer
**Brightstar Corporation** | Libertyville, IL | March 2007 - April 2008

Owned enterprise supply-chain integration, leading cross-system data unification for a
global mobile device distributor.

**Highlights:**
- Orchestrated an enterprise BizTalk integration unifying purchase orders, inventory,
  and financial systems across global distribution centers.
- Designed and built an operational dashboard giving leadership real-time visibility
  into global supply-chain throughput.
- Integrated Solomon accounting software with custom internal platforms using SubSonic
  ORM and T-SQL, eliminating manual accounting reconciliation.

## Senior .NET Developer
**TicketsNow** | Crystal Lake, IL | November 2005 - March 2007

Owned real-time inventory systems, leading transactional integrity and iterative
delivery for revenue-critical operations.

**Highlights:**
- Architected a real-time inventory locking and transaction reconciliation service on
  .NET Framework 2.0, preventing race conditions on concurrent ticket sales across
  distributed brokers and generating $2M+ in protected revenue.
- Engineered UDP NAT traversal (RFC 3489 STUN) to reach distributed ticket brokers
  across firewalls, releasing the core protocol implementation as the open-source NStun
  (FrogsBrain.NStun) C# library on CodePlex.
- Introduced and led Scrum agile practices for the core transaction engineering team,
  improving sprint delivery predictability.

## Senior Software Developer
**BP** | Naperville, IL | June 2005 - November 2005

Owned critical feature enhancements for an industrial invoicing system, leading
performance optimization in high-volume billing workflows.

**Highlights:**
- Engineered core invoicing features in VB.NET, streamlining high-volume industrial
  billing workflows.
- Redesigned stored procedures and optimized SQL Server query execution plans,
  significantly reducing latency in critical end-of-month billing cycles.

## Senior Software Developer
**Motorola** | Libertyville, IL | August 2004 - May 2005

Owned retail feature delivery, leading iterative execution in a complex enterprise sales
portfolio application.

**Highlights:**
- Introduced Scrum agile practices to cross-functional enterprise teams, increasing
  release predictability and milestone transparency.
- Developed core retail portfolio features in C#, ASP.NET, and SQL Server, supporting
  high-volume device sales operations.

## Software Developer
**Riverpoint Group** | Des Plaines, IL | July 2004 - August 2004

Owned reusable UI component architecture, leading frontend delivery for a personal
health monitoring platform.

**Highlights:**
- Developed a modular library of reusable ASP.NET Web Forms components, standardizing UI
  consistency across patient-facing health monitoring modules.
- Optimized SQL Server query performance and indexing, ensuring fast rendering for
  real-time patient health visualization metrics.

## Programmer Analyst
**Integrated Performance Solutions, Inc.** | East Dundee, IL | November 2003 - July 2004

Owned dynamic reporting architecture, leading the platform transition from classic ASP
to .NET environments.

**Highlights:**
- Developed a custom report rules engine and UI, allowing end users to generate dynamic
  reports without engineering intervention.
- Engineered a dynamic SQL rules wizard using early JSON data structures to support
  flexible reporting schemas.
- Migrated legacy reporting components to ASP.NET Web Forms, establishing modern .NET
  architectural standards.

## Programmer Analyst
**New Labor Strategies, Inc.** | Park Ridge, IL | June 2002 - November 2003

Owned kiosk-based HR modules, leading frontend modernization for high-friction factory
floor environments.

**Highlights:**
- Engineered touch-screen interfaces and automated job-bidding modules for factory floor
  kiosks, streamlining workforce shift operations.
- Refactored legacy VBScript workflows with client-side JavaScript, significantly
  improving UI responsiveness on embedded kiosk hardware.

## Software Developer
**Trippe Manufacturing, Inc.** | Chicago, IL | October 2001 - December 2001

Owned sales lead tracking systems, leading data automation and business continuity
during a high-risk vendor transition.

**Highlights:**
- Engineered an automated sales lead ingestion and validation pipeline, eliminating
  manual data entry errors.
- Stepped in as direct technical lead following an unexpected vendor departure,
  maintaining uninterrupted sales tracking continuity.

## Application Analyst
**Sentinel Technologies, Inc.** | Downers Grove, IL | July 2000 - October 2001

Owned custom web delivery and early OCR prototyping, leading cross-platform
implementations for enterprise clients.

**Highlights:**
- Designed an early-stage OCR pipeline using Unix shell scripting and pattern
  extraction, parsing and digitizing semi-structured paper receipts into relational
  databases.
- Delivered custom web applications and database integrations for enterprise clients,
  including Harley-Davidson.
- Transitioned from JSP to Active Server Pages and Microsoft Access while learning the
  source-control and delivery practices of the Windows web stack.

## System Administrator
**C.H. Robinson** | Oakbrook, IL | December 1999 - July 2000

Owned critical site infrastructure, leading early logistics workflow automation in a
high-availability environment.

**Highlights:**
- Managed site server infrastructure and hardware upgrades, ensuring 24/7 uptime for
  regional logistics operations.
- Prototyped an automated shipment booking workflow, reducing manual scheduling overhead
  for freight operations.
