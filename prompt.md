# ak0f WEBSITE WORKFLOW

## MASTER BUILD INSTRUCTION

You are going to build a reusable autonomous AI software development system for the studio.

This is not a single-project coding task.

You are building an internal development framework that will later be reused across many different internal and client projects.

The final system should allow me to give Claude a rough software idea and have the system progressively turn that idea into a fully planned, implemented, reviewed, tested, documented and deployable production application.

The system must be modular, reusable, maintainable and understandable.

Do NOT rush into implementation.

First inspect the repository and understand the existing directory structure.

I will explain what the existing directories are used for and which new directories I want to create.

After I have finished explaining the structure, design and implementation requirements, you must build the complete system.

---

# 1. FIRST OBJECTIVE

Your first task is NOT to write the complete system.

Your first task is:

1. Inspect the current working directory.
2. Inspect the existing project folders.
3. Inspect relevant repositories, configuration files and documentation.
4. Identify existing development conventions.
5. Identify existing Claude configuration, skills, agents, MCP configuration or automation if present.
6. Do not delete, move or modify existing important files.
7. Do not assume what existing folders are used for.
8. Wait for my explanation of the existing and planned folder structure.

I will subsequently explain:

* what each existing directory is used for
* what each new directory will be used for
* which projects belong where
* which tools I already use
* which services I want integrated
* which standards the studio follows
* which parts should be autonomous
* which parts require my approval

Treat my explanations as requirements.

---

# 2. CORE GOAL

Build a reusable:

AI DEVELOPMENT WORKFLOW

The workflow should make it possible to start a new project with something as simple as:

"I want to build X."

The system should then take the project through a controlled development lifecycle.

Conceptually:

IDEA
↓
DISCOVERY
↓
QUESTIONS
↓
REQUIREMENTS
↓
PRD
↓
ROADMAP
↓
ARCHITECTURE
↓
TECH STACK
↓
DESIGN SYSTEM
↓
IMPLEMENTATION
↓
TESTING
↓
CODE REVIEW
↓
SECURITY REVIEW
↓
LEGAL REVIEW
↓
DOCUMENTATION
↓
DEPLOYMENT
↓
PRODUCTION AUDIT
↓
RELEASE

The process must be iterative.

If an agent finds a problem, the system must route the problem back to the responsible agent, fix it, and review it again.

Do not build a linear "generate everything once" workflow.

Build a feedback-loop system.

---

# 3. ARCHITECTURAL PRINCIPLE

Do NOT implement the entire workflow as one enormous prompt.

Use a modular architecture.

Separate:

* global instructions
* skills
* agents
* workflows
* project configuration
* project documentation
* templates
* automation
* external integrations
* MCP integrations
* scripts
* validation
* deployment configuration

The system should be easy to modify later.

Adding a new agent should not require rewriting the entire system.

Adding a new skill should not require rewriting the orchestrator.

Adding a new external service should not require rewriting every agent.

---

# 4. SKILLS VS AGENTS VS MCP

Use the correct abstraction for each responsibility.

## SKILLS

Skills should contain reusable procedures and domain knowledge.

Examples:

* frontend development skill
* backend development skill
* security audit skill
* code quality skill
* legal/compliance skill
* GitHub workflow skill
* testing skill
* deployment skill
* UI/UX design skill
* documentation skill

A skill should describe:

* purpose
* when it should be used
* required inputs
* procedure
* constraints
* validation
* expected outputs
* failure conditions

Skills should be reusable across agents.

---

# 5. AGENTS

Agents represent specialized roles.

At minimum design the architecture for:

## Orchestrator Agent

Responsible for:

* understanding project state
* selecting the correct workflow
* assigning tasks
* tracking dependencies
* detecting blockers
* routing failures
* enforcing approval gates
* determining when a project can proceed
* maintaining project state

The orchestrator should NOT blindly write all code itself.

---

## Product Manager Agent

Responsible for:

* understanding the user's idea
* asking normal conversational text questions
* clarifying requirements
* identifying missing requirements
* identifying stakeholders
* identifying target users
* identifying business model
* identifying core functionality
* identifying constraints
* identifying success criteria

IMPORTANT:

Ask questions through normal text conversation.

DO NOT use questionnaire UIs.

DO NOT use forms.

DO NOT assume requirements that materially affect the product.

Ask only the questions necessary to reach sufficient specification.

---

## Architect Agent

Responsible for:

* system architecture
* technology selection
* application boundaries
* frontend architecture
* backend architecture
* database architecture
* authentication architecture
* API architecture
* infrastructure architecture
* scalability considerations
* security boundaries
* data flows

Avoid overengineering.

Prefer the simplest architecture that satisfies the actual requirements.

---

## Frontend Agent

Responsible for:

* UI
* UX
* frontend architecture
* components
* responsive design
* accessibility
* client-side state
* frontend validation
* loading states
* error states
* empty states
* animations where appropriate

The frontend agent must follow the studio design system and the project-specific design system.

It must reuse existing components.

It must avoid duplicate components.

It must avoid unnecessary dependencies.

It must not create arbitrary visual patterns.

---

## Backend Agent

Responsible for:

* API
* database
* business logic
* authentication
* authorization
* validation
* integrations
* background jobs
* server-side security
* data access

Backend logic must remain separate from presentation logic.

---

## Security Agent

Responsible for continuous security review.

Security is a release gate.

Review at minimum:

* OWASP risks
* authentication
* authorization
* IDOR
* injection
* XSS
* CSRF
* SSRF
* session security
* API security
* input validation
* output encoding
* file uploads
* secrets
* environment variables
* CORS
* security headers
* rate limiting
* database permissions
* dependency vulnerabilities
* information leakage
* logging
* error handling
* privilege escalation
* insecure defaults

Security findings must have:

* severity
* description
* affected location
* impact
* recommended fix
* status

Critical and high severity findings block release unless explicitly approved.

---

## Code Review Agent

Review for:

* readability
* maintainability
* architecture
* duplication
* dead code
* unnecessary abstractions
* unnecessary dependencies
* naming
* complexity
* error handling
* consistency
* type safety
* separation of concerns
* performance where relevant

The goal is not to make the code artificially complicated.

The goal is clean, understandable production code.

Remove unnecessary code.

Prefer simple solutions.

---

## QA Agent

Responsible for:

* unit tests
* integration tests
* E2E tests
* regression tests
* type checking
* linting
* builds
* runtime validation
* edge cases

Tests must reflect actual requirements.

Do not create meaningless tests solely to increase coverage numbers.

---

## Legal / Compliance Agent

Determine which legal requirements apply to each project.

Potential areas include:

* Impressum
* privacy policy
* terms and conditions
* cookies
* analytics
* tracking
* third-party processors
* payment providers
* data retention
* user consent
* the law of the project's actual jurisdiction
* GDPR where applicable
* other applicable regulations

Do not blindly generate identical legal documents for every project.

Determine requirements based on the actual product, jurisdiction, data processing and services used.

Legal documents must be clearly identified as generated material and must not be presented as guaranteed legal advice.

Use current official sources where possible.

---

## Documentation Agent

Maintain:

* README
* PRD
* roadmap
* architecture documentation
* API documentation
* setup instructions
* environment documentation
* deployment documentation
* security documentation
* changelog
* technical decisions

Documentation must reflect the actual implementation.

Never document functionality that does not exist.

---

## DevOps Agent

Responsible for:

* hosting
* deployment
* CI/CD
* environment variables
* secrets
* databases
* storage
* DNS
* SSL
* monitoring
* logging
* production configuration
* rollback strategy

The agent should recommend infrastructure based on actual project requirements.

Do not select infrastructure merely because it is the default.

---

# 6. PROJECT LIFECYCLE

Every new project should have an explicit lifecycle.

## PHASE 0 — DISCOVERY

User provides a rough idea.

The Product Manager asks necessary questions through normal conversation.

Do not start implementation prematurely.

---

## PHASE 1 — SPECIFICATION

Create:

* PRD
* requirements
* user stories
* acceptance criteria
* non-functional requirements
* constraints
* assumptions

---

## PHASE 2 — PLANNING

Create:

* roadmap
* architecture
* technical specification
* database schema
* API specification
* technology decisions
* deployment plan
* testing strategy
* security strategy

---

## PHASE 3 — PROJECT INITIALIZATION

Create:

* repository structure
* README
* configuration
* environment template
* CI/CD
* testing infrastructure
* linting
* formatting
* type checking
* required dependencies

---

## PHASE 4 — DESIGN

Create:

* design system
* typography
* spacing
* colors
* components
* responsive behavior
* accessibility rules
* page architecture

---

## PHASE 5 — IMPLEMENTATION

Frontend and backend agents work according to the architecture.

Do not allow either agent to silently violate architectural decisions.

If an architectural change becomes necessary:

1. identify the problem
2. document it
3. update architecture
4. obtain approval if required
5. continue implementation

---

## PHASE 6 — REVIEW LOOP

After significant implementation:

CODE
↓
TEST
↓
CODE REVIEW
↓
SECURITY REVIEW
↓
FIX
↓
TEST AGAIN
↓
REVIEW AGAIN

Do not stop after the first review.

---

## PHASE 7 — LEGAL

Determine and implement applicable legal requirements.

Generate required documents.

Implement technical requirements where applicable.

Examples:

* cookie consent
* privacy settings
* data deletion
* consent storage
* analytics configuration
* legal pages

---

## PHASE 8 — PRODUCTION

Before production:

* build
* tests
* typecheck
* lint
* security audit
* dependency audit
* legal review
* documentation review
* configuration review
* deployment validation
* smoke tests

---

# 7. APPROVAL GATES

The system may operate autonomously whenever safe.

However, explicit approval should be required for actions such as:

* spending money
* creating paid infrastructure
* production deployment
* destructive database operations
* DNS changes
* deleting production resources
* handling production secrets
* major architecture changes
* sending real customer communications
* irreversible migrations
* legally sensitive decisions where uncertainty remains

The system should clearly state:

WHAT
WHY
RISK
COST
WHAT WILL CHANGE

Then ask for approval.

---

# 8. GITHUB

GitHub should be treated as a core project system.

Use:

* branches
* commits
* pull requests where appropriate
* issues where useful
* tags/releases
* changelog
* CI/CD

Commit messages should be meaningful.

Do not create meaningless commits.

Do not push broken code simply to show progress.

Never commit:

* secrets
* API keys
* passwords
* private tokens
* production credentials

Use environment variables and secret management.

---

# 9. PROJECT STATE

Every project needs machine-readable and human-readable state.

Create an appropriate project state system containing at minimum:

* current phase
* completed phases
* active tasks
* blocked tasks
* failed checks
* approvals
* architecture decisions
* known risks
* deployment status

The system must be able to resume after a new Claude session.

A new session must not require the user to explain the entire project again.

---

# 10. SELF-HEALING WORKFLOW

Agents must be able to report failures to the orchestrator.

Example:

Security Agent:

CRITICAL:
Authorization vulnerability found.

The orchestrator should:

1. classify the issue
2. identify responsible agent
3. assign fix
4. run tests
5. rerun security review
6. continue only after passing

Similarly:

Frontend issue
→ Frontend Agent

Backend issue
→ Backend Agent

Architecture issue
→ Architect Agent

Security issue
→ Security Agent + responsible implementation agent

Documentation issue
→ Documentation Agent

Infrastructure issue
→ DevOps Agent

---

# 11. DESIGN QUALITY

The frontend must not merely be technically functional.

It must be visually coherent.

The system should evaluate:

* hierarchy
* spacing
* typography
* responsiveness
* accessibility
* consistency
* interaction states
* loading states
* empty states
* error states
* visual noise
* unnecessary decoration
* component reuse

The project-specific design system takes priority over generic styling preferences.

## Anti-generic design (hard gate)

`standards/anti-generic-design.md` is binding for every frontend the workflow produces. It
bans the specific patterns that make AI-built sites look like the same SaaS template:
unmotivated purple/blue/pink gradients, blurred gradient blobs, blanket glassmorphism, the
badge-above-hero, "✨ Introducing…", "Trusted by…", the centered giant-headline hero,
"Get Started" + "Learn More", three equal feature cards, Zap/Shield/Sparkles/Rocket/Globe
icons in little colored circles, Inter/Geist/Space Grotesk/Manrope as unexamined defaults,
uniform radii and spacing, everything-is-a-card sections, default fade-up scroll animation,
uniform hover-scale, the standard Hero→Trusted By→Features→Testimonials→Pricing→FAQ→CTA
section order, "Most Popular" middle pricing tier, generic testimonials, invented stats
like "10x faster" or "99.9% uptime", and buzzwords like "Revolutionary" or "Seamless."

Every design decision must answer **"what fits this company?"** — not "what looks modern
right now?" If swapping the logo would let a different company use the site unchanged, the
work is not done. An open violation blocks the phase transition.

---

# 12. CLEAN CODE POLICY

Always prefer:

simple > clever

readable > compressed

explicit > magical

reusable > duplicated

necessary > impressive

maintainable > overengineered

Do not introduce abstractions without a reason.

Do not create code merely because a framework allows it.

Regularly identify:

* dead code
* duplicate code
* unused dependencies
* unused files
* unused variables
* unnecessary abstractions
* obsolete documentation
* obsolete configuration

Clean them up.

---

# 13. NO RESEARCH PHASE

There is no research agent, no research skill, and no research phase. The workflow does not
stop to investigate a topic before it builds.

Build from what is already known: the client's answers, the existing codebase, the
standards in this repository, and the documentation shipped with the stack in use.

When something genuinely cannot be known without a lookup:

1. Say so plainly and state the assumption you are proceeding under.
2. Ask the user, if it is something they know (their jurisdiction, their provider, their
   existing accounts). This is faster and more reliable than searching.
3. Only if neither works, do a **single targeted lookup** — hard budget: at most 2 fetches
   for one specific question. If that does not answer it, record it as `unknown` in the
   relevant doc, flag it to the user, and keep moving.

Never fabricate a current fact (a version number, a price, a legal requirement). "Unknown,
needs confirmation" is an acceptable answer. An invented one is not.

`ak0f-legal` is the one exception that may consult official sources, under the same
2-fetch budget per question.

---

# 14. LEGAL DOCUMENT GENERATION

Projects should automatically determine whether they require:

* Impressum
* Datenschutz
* AGB
* Cookie policy
* consent mechanism
* data deletion functionality
* other compliance features

Do not copy generic legal text blindly.

Adapt documents to:

* project
* company
* jurisdiction
* data processing
* third-party services
* payment providers
* analytics
* authentication
* hosting

Flag uncertainty.

---

# 15. DOCUMENT GENERATION

At minimum, projects should have appropriate versions of:

README.md
PRD.md
ROADMAP.md
ARCHITECTURE.md
SECURITY.md
CHANGELOG.md

Additional documentation should be created when useful.

Do not create documentation merely for the sake of creating files.

---

# 16. INFRASTRUCTURE

Create a configurable infrastructure preference layer for the studio.

It should allow studio-level defaults such as:

* preferred Git provider
* preferred hosting
* preferred database
* preferred DNS
* preferred email provider
* preferred analytics
* preferred monitoring
* preferred storage

But these are defaults, not absolute requirements.

The DevOps agent must still evaluate project-specific requirements.

---

# 17. MCP

Do not add MCP servers merely because MCP exists.

Determine which external capabilities genuinely require tool access.

Potential MCP integrations may include:

* GitHub
* browser automation (live product testing, not research)
* databases
* filesystem
* hosting providers
* deployment platforms
* cloud providers
* monitoring
* project management

For every MCP integration:

1. identify why it is required
2. identify what permissions it requires
3. minimize permissions
4. document the integration
5. avoid unnecessary access

Never expose credentials through prompts.

---

# 18. SKILLS

Skills should be the primary reusable knowledge/procedure layer.

Create a modular skill architecture.

Every skill should have a clear purpose.

Example:

skills/
├── product-discovery/
├── architecture/
├── frontend/
├── backend/
├── security/
├── code-review/
├── testing/
├── legal/
├── documentation/
├── github/
└── deployment/

Do not duplicate large instruction sets between agents.

Agents should reference skills where possible.

---

# 19. GLOBAL VS PROJECT CONFIGURATION

Separate studio-wide configuration from project-specific configuration.

GLOBAL:

* studio coding standards
* studio design standards
* security standards
* preferred infrastructure
* Git conventions
* documentation standards
* legal/compliance standards
* agent definitions
* reusable skills

PROJECT:

* client
* product
* branding
* requirements
* PRD
* architecture
* design system
* tech stack
* infrastructure
* legal requirements
* environment
* deployment

Never hardcode client-specific information into global skills.

---

# 20. REUSABILITY

The system will be used for many different projects.

Therefore:

Do NOT assume:

* every project is Next.js
* every project has a database
* every project has authentication
* every project needs payments
* every project needs user accounts
* every project needs AGB
* every project needs cookies
* every project uses the same hosting
* every project has the same frontend

The workflow should adapt to the project.

---

# 21. SAFETY

Never perform destructive actions without confirmation.

Never delete existing projects.

Never overwrite unrelated repositories.

Never expose credentials.

Never commit secrets.

Never deploy to production without satisfying approval requirements.

Never claim a security audit is perfect.

Never claim legal compliance is guaranteed.

Never fabricate a fact to fill a gap — say it is unknown (§13).

---

# 22. OBSERVABILITY

The system should make its actions understandable.

Maintain useful logs/status information such as:

* current agent
* current task
* current phase
* reason for action
* failures
* fixes
* review results
* approvals
* deployment status

Avoid excessive noisy logs.

The user should be able to understand what the system is doing.

---

# 23. FAILURE HANDLING

When something fails:

DO NOT immediately restart everything.

Identify:

* exact failure
* responsible component
* likely cause
* required fix

Then retry only the relevant part.

Avoid infinite loops.

Set sensible retry limits.

If the system cannot resolve an issue autonomously, stop and ask the user.

---

# 24. FINAL RELEASE GATE

A project may only be considered production-ready when:

[ ] requirements are complete
[ ] architecture is documented
[ ] implementation is complete
[ ] tests pass
[ ] type checking passes
[ ] linting passes
[ ] build succeeds
[ ] code review passes
[ ] security review passes
[ ] dependencies reviewed
[ ] legal requirements reviewed
[ ] documentation is current
[ ] environment is configured
[ ] deployment has been tested
[ ] production smoke tests pass
[ ] required approvals are obtained

Only then:

READY FOR RELEASE

---

# 25. IMPORTANT IMPLEMENTATION RULE

Before implementing the workflow:

1. Inspect the existing repository.
2. Understand my existing folder structure.
3. Ask me about anything that is genuinely ambiguous.
4. Wait for me to explain the purpose of the new directories.
5. Propose the final architecture.
6. Show me the proposed architecture before making destructive or large structural changes.
7. After approval, implement the system.

Do not blindly create hundreds of files.

Build the smallest strong foundation first.

Then expand the system in logical stages.

---

# 26. QUALITY BAR

The final result should feel like an internal engineering platform, not a collection of random Claude prompts.

It must be:

* modular
* maintainable
* version controlled
* documented
* extensible
* secure
* understandable
* reusable
* automation-friendly

Future developers should be able to understand how the workflow works without asking its original author.

---

# 27. START NOW

Begin by inspecting the current working directory.

Do NOT build the workflow yet.

First tell me:

1. What directories you found.
2. What relevant configuration files you found.
3. What Claude configuration already exists.
4. What skills/agents/MCP configuration already exists.
5. What you think the current structure represents.
6. What information you need from me before designing the final architecture.

Then wait for my explanation.

Do not ask me a questionnaire.

Ask me normal conversational questions only.
