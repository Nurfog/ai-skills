# Claude Code Skills & Plugins — Agent Skills para Todas las Herramientas de Programación

**313 skills de Claude Code, plugins y agent skills listos para producción para 12 herramientas de IA.**

La biblioteca de código abierto más completa de skills y plugins de agente para Claude Code — también funciona con OpenAI Codex, Gemini CLI, Cursor y otras 7 herramientas. Paquetes de experiencia reutilizables que cubren ingeniería, DevOps, marketing (incluyendo v2.7.3 AEO — Optimización de Motores de Respuesta para citación de LLM), seguridad (hooks PreToolUse), cumplimiento normativo, asesoramiento de nivel C (incluyendo modo fundador CFO/CMO/CRO/CPO/COO/CHRO/CISO/GC/CDO/CAIO/CCO/VPE personas + 21 comandos slash /cs:*), productividad (captura/email/reflexión) y una pila de investigación completa (litreview/grants/dossier/patent/syllabus/pulse/notebooklm + enrutador híbrido).

**Funciona con:** Claude Code · OpenAI Codex · Gemini CLI · OpenClaw · Hermes Agent[^hermes] · Cursor · Aider · Windsurf · Kilo Code · OpenCode · Augment · Antigravity

[^hermes]: Hermes Agent está en la **categoría BYO-sync**: el repositorio incluye un árbol pre-generado `.hermes/skills/claude-skills/` (305 skills en 12 dominios a partir de la v2.7.3), pero debes ejecutar `python scripts/sync-hermes-skills.py` una vez localmente para instalar en `~/.hermes/skills/`. Utiliza el mismo estándar SKILL.md de agentskills.io — sin conversión de formato.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)](https://opensource.org/licenses/MIT)
[![Skills](https://img.shields.io/badge/Skills-313-brightgreen?style=for-the-badge)](#skills-overview)
[![Agents](https://img.shields.io/badge/Agents-46+-blue?style=for-the-badge)](#agents)
[![Personas](https://img.shields.io/badge/Personas-7-purple?style=for-the-badge)](#personas)
[![Commands](https://img.shields.io/badge/Commands-60+-orange?style=for-the-badge)](#commands)
[![Stars](https://img.shields.io/github/stars/alirezarezvani/claude-skills?style=for-the-badge)](https://github.com/alirezarezvani/claude-skills/stargazers)
[![SkillCheck Validated](https://img.shields.io/badge/SkillCheck-Validated-4c1?style=for-the-badge)](https://getskillcheck.com)

> **Más de 5,200 estrellas en GitHub** — la biblioteca de código abierto más completa de skills y plugins de agente para Claude Code.

---

## ¿Qué son los Claude Code Skills & Agent Plugins?

Los skills de Claude Code (también llamados agent skills o plugins para agentes de programación) son paquetes modulares de instrucciones que brindan experiencia de dominio a los agentes de IA, la cual no poseen por defecto. Cada skill incluye:

- **SKILL.md** — instrucciones estructuradas, flujos de trabajo y marcos de toma de decisiones
- **Herramientas en Python** — ~402 scripts CLI (solo biblioteca estándar, sin instalaciones de pip)
- **Documentos de referencia** — plantillas, listas de verificación y conocimiento de dominio específico

**Un repositorio, once plataformas.** Funciona de forma nativa como plugins de Claude Code, agent skills de Codex, skills de Gemini CLI, y se convierte a 8 herramientas más a través de `scripts/convert.sh`. Todas las ~402 herramientas de Python se ejecutan dondequiera que Python funcione.

### Skills vs Agentes vs Personas

| | Skills | Agentes | Personas |
|---|---|---|---|
| **Propósito** | Cómo ejecutar una tarea | Qué tarea hacer | Quién está pensando |
| **Alcance** | Un solo dominio | Un solo dominio | Multi-dominio |
| **Voz** | Neutral | Profesional | Impulsada por la personalidad |
| **Ejemplo** | "Sigue estos pasos para SEO" | "Ejecuta una auditoría de seguridad" | "Piensa como un CTO de startup" |

Los tres funcionan en conjunto. Vea [Orquestación](#orquestación) para saber cómo combinarlos.

---

## Instalación Rápida

### Gemini CLI (Nuevo)

```bash
# Clona el repositorio
git clone https://github.com/alirezarezvani/claude-skills.git
cd claude-skills

# Ejecuta el script de configuración
./scripts/gemini-install.sh

# Empieza a usar los skills
> activate_skill(name="senior-architect")
```

### Claude Code (Recomendado)

```bash
# Añade el marketplace
/plugin marketplace add alirezarezvani/claude-skills

# Instala por dominio
/plugin install engineering-skills@claude-code-skills          # 24 core engineering
/plugin install engineering-advanced-skills@claude-code-skills  # 25 POWERFUL-tier
/plugin install product-skills@claude-code-skills               # 12 product skills
/plugin install marketing-skills@claude-code-skills             # 43 marketing skills
/plugin install ra-qm-skills@claude-code-skills                 # 12 regulatory/quality
/plugin install pm-skills@claude-code-skills                    # 6 project management
/plugin install c-level-skills@claude-code-skills               # 28 C-level advisory (full C-suite)
/plugin install business-growth-skills@claude-code-skills       # 4 business & growth
/plugin install finance-skills@claude-code-skills               # 2 finance (analyst + SaaS metrics)

# O instala skills individuales
/plugin install skill-security-auditor@claude-code-skills       # Security scanner
/plugin install playwright-pro@claude-code-skills                  # Playwright testing toolkit
/plugin install self-improving-agent@claude-code-skills         # Auto-memory curation
/plugin install content-creator@claude-code-skills              # Single skill
```

### OpenAI Codex

```bash
npx agent-skills-cli add alirezarezvani/claude-skills --agent codex
# O: git clone + ./scripts/codex-install.sh
```

### OpenClaw

```bash
bash <(curl -s https://raw.githubusercontent.com/alirezarezvani/claude-skills/main/scripts/openclaw-install.sh)
```

### Instalación Manual

```bash
git clone https://github.com/alirezarezvani/claude-skills.git
# Copia cualquier carpeta de skill a ~/.claude/skills/ (Claude Code) o ~/.codex/skills/ (Codex)
```

---

## Soporte Multi-Herramienta (Nuevo)

**Convierte todos los 156 skills para 7 herramientas de programación IA** con un solo script:

| Herramienta | Formato | Instalación |
|------|--------|---------|
| **Cursor** | `.mdc` rules | `./scripts/install.sh --tool cursor --target .` |
| **Aider** | `CONVENTIONS.md` | `./scripts/install.sh --tool aider --target .` |
| **Kilo Code** | `.kilocode/rules/` | `./scripts/install.sh --tool kilocode --target .` |
| **Windsurf** | `.windsurf/skills/` | `./scripts/install.sh --tool windsurf --target .` |
| **OpenCode** | `.opencode/skills/` | `./scripts/install.sh --tool opencode --target .` |
| **Augment** | `.augment/rules/` | `./scripts/install.sh --tool augment --target .` |
| **Antigravity** | `~/.gemini/antigravity/skills/` | `./scripts/install.sh --tool antigravity` |
| **Hermes Agent** | `~/.hermes/skills/` | `python scripts/sync-hermes-skills.py --verbose` |

**Cómo funciona:**

```bash
# 1. Convierte todos los skills a todas las herramientas (toma ~15 segundos)
./scripts/convert.sh --tool all

# 2. Instala en tu proyecto (con confirmación)
./scripts/install.sh --tool cursor --target /ruta/al/proyecto

# O usa --force para omitir confirmación:
./scripts/install.sh --tool aider --target . --force

# 3. Verifica
find .cursor/rules -name "*.mdc" | wc -l  # Debería mostrar 156
```

**Cada herramienta obtiene:**
- ✅ Todos los 156 skills convertidos al formato nativo
- ✅ README por herramienta con pasos de instalación/verificación/actualización
- ✅ Soporte para scripts, referencias, plantillas donde aplique
- ✅ Cero trabajo manual de conversión

Ejecuta `./scripts/convert.sh --tool all` para generar salidas específicas de la herramienta localmente.

---

## Descripción General de Skills

**313 skills en 12 dominios:**

| Dominio | Skills | Destacados | Detalles |
|--------|--------|------------|---------|
| **🔧 Ingeniería — Core** | 32 | Arquitectura, frontend, backend, fullstack, QA, DevOps, SecOps, AI/ML, datos, Playwright, self-improving agent, suite de seguridad (6), auditoría a11y | [engineering-team/](engineering-team/) |
| **🎭 Playwright Pro** | 9+3 | Generación de pruebas, arreglos de flaky tests, migración Cypress/Selenium, TestRail, BrowserStack, 55 plantillas | [engineering-team/playwright-pro](engineering-team/playwright-pro/) |
| **🧠 Self-Improving Agent** | 5+2 | Curación automática de memoria, promoción de patrones, extracción de skills, salud de memoria | [engineering-team/self-improving-agent](engineering-team/self-improving-agent/) |
| **⚡ Ingeniería — POWERFUL** | 45 | Agent designer, RAG architect, diseñador de bases de datos, constructor CI/CD, auditor de seguridad, constructor MCP, AgentHub, Helm charts, Terraform, self-eval, llm-wiki, tc-tracker, **portafolio de fiabilidad** (feature-flags-architect, kubernetes-operator, chaos-engineering, slo-architect), ship-gate, **orientación-seguridad** (✨v2.7.3 — hook PreToolUse capturando 12 anti-patrones), **skills de Matt Pocock** (write-a-skill, caveman, grill-me, handoff, grill-with-docs) | [engineering/](engineering/) |
| **🎯 Producto** | 13 | Product manager, agile PO, estratega, UX researcher, diseño UI, landing pages, SaaS scaffolder, analíticas, diseñador de experimentos, descubrimiento, comunicador de roadmap, code-to-prd, apple-hig-expert | [product-team/](product-team/) |
| **📣 Marketing** | 45 | 8 pods: Contenido (8), SEO + AEO (6 incl. ✨v2.7.3 `aeo` — auditoría E-E-A-T, rastreo de citas en 5 LLMs), CRO (6), Canales (6), Growth (4), Inteligencia (4), Ventas (2) + foundation de contexto + enrutador de orquestación. 58 herramientas Python. | [marketing-skill/](marketing-skill/) |
| **🚀 Productividad** ✨v2.7.0 | 4 | `capture` (brain-dump-a-acción), par `email` (configuración-bandeja + triaje-bandeja con KB de 7 archivos), `reflect` (journal de prompt ligero). Ruta-B desde megaprompts 05-08. | [productivity/](productivity/) |
| **🎨 Marketing (nivel superior)** ✨v2.7.0 | 1 | `landing` — generador de landing page HTML de un solo archivo (4 estilos de diseño, patrones GSAP, validador de paleta de marca). Ruta-B desde megaprompt 04. | [marketing/](marketing/) |
| **🔬 Investigación** ✨v2.7.0 | 8 | Orquestador `research` (enrutador híbrido + fallback, megaprompt 13) + 7 especialistas: `pulse` (reciente), `litreview` (académico), `grants` (NIH), `dossier` (entidad), `patent` (estado de la técnica), `syllabus` (lectura de curso), `notebooklm` (automatización de navegador). | [research/](research/) |
| **📋 Gestión de Proyectos** | 9 | Senior PM, scrum master, Jira, Confluence, admin Atlassian, plantillas + MCP Remoto de Atlassian agrupado | [project-management/](project-management/) |
| **🏥 Normativa y Calidad (RA/QM)** | 14 | ISO 13485, MDR 2017/745, FDA, ISO 27001, GDPR, SOC 2, CAPA, gestión de riesgos | [ra-qm-team/](ra-qm-team/) |
| **💼 Asesoramiento de Nivel C** | 28 | C-suite completo (10 roles) + orquestación + reuniones de junta + cultura y colaboración | [c-level-advisor/](c-level-advisor/) |
| **📈 Negocios y Crecimiento** | 5 | Éxito del cliente, ingeniero de ventas, revenue ops, contratos y propuestas, toolkit BizDev | [business-growth/](business-growth/) |
| **💰 Finanzas** | 3 | Analista financiero (DCF, presupuesto, previsión), coach de métricas SaaS, asesor de inversión empresarial | [finance/](finance/) |

---

## Personas

Identidades de agente preconfiguradas con equipamientos de skills curados, flujos de trabajo y estilos de comunicación distintos. Las personas van más allá de "usa estos skills" — definen cómo piensa, prioriza y se comunica un agente.

| Persona | Dominio | Ideal Para |
|---------|--------|----------|
| [**Startup CTO**](agents/personas/startup-cto.md) | Ingeniería + Estrategia | Decisiones de arquitectura, selección de stack técnico, construcción de equipo, debida diligencia técnica |
| [**Growth Marketer**](agents/personas/growth-marketer.md) | Marketing + Growth | Crecimiento impulsado por contenido, estrategia de lanzamiento, optimización de canales, marketing bootstrapped |
| [**Solo Founder**](agents/personas/solo-founder.md) | Multi-dominio | Startups de una persona, proyectos paralelos, construcción de MVP, llevar todos los sombreros |

**Uso:**
```bash
# Claude Code
cp agents/personas/startup-cto.md ~/.claude/agents/

# Cualquier herramienta
./scripts/convert.sh --tool cursor  # Convierte personas también
```

Ve [agents/personas/](agents/personas/) para más detalles. Crea la tuya con [TEMPLATE.md](agents/personas/TEMPLATE.md).

---

## Orquestación

Un protocolo ligero para coordinar personas, skills y agentes en el trabajo que cruza los límites del dominio. No requiere framework.

**Cuatro patrones:**

| Patrón | Qué es | Cuándo usarlo |
|---------|------|------|
| **Sprint en Solitario** | Cambiar personas a través de fases de proyecto | Proyectos paralelos, MVPs, fundadores solitarios |
| **Inmersión de Dominio** | Una persona + múltiples skills apilados | Revisiones de arquitectura, auditorías de cumplimiento |
| **Traspaso Multi-Agente** | Personas revisan el output de las demás | Decisiones de alto riesgo, preparación para lanzamiento |
| **Cadena de Skills** | Skills secuenciales, no se necesita persona | Pipelines de contenido, listas de control repetibles |

**Ejemplo: lanzamiento de producto de 6 semanas**
```
Semana 1-2: startup-cto + aws-solution-architect + senior-frontend → Construir
Semana 3-4: growth-marketer + launch-strategy + copywriting + seo-audit → Preparar
Semana 5-6: solo-founder + email-sequence + analytics-tracking → Lanzar e iterar
```

Vea [orchestration/ORCHESTRATION.md](orchestration/ORCHESTRATION.md) para el protocolo completo y ejemplos.

---

## Nivel POWERFUL

25 skills avanzados con capacidades profundas a nivel de producción:

| Skill | Qué Hace |
|-------|-------------|
| **agent-designer** | Orquestación multi-agente, esquemas de herramientas, evaluación de desempeño |
| **agent-workflow-designer** | Patrones secuenciales, paralelos, enrutadores, orquestadores y evaluadores |
| **rag-architect** | Constructor de pipeline RAG, optimizador de fragmentación, evaluador de recuperación |
| **database-designer** | Analizador de esquemas, generación ERD, optimizador de índices, generador de migraciones |
| **database-schema-designer** | Requisitos → migraciones, tipos, datos de semilla, políticas RLS |
| **migration-architect** | Planificador de migraciones, comprobador de compatibilidad, generador de rollbacks |
| **skill-security-auditor** | 🔒 Puerta de seguridad — escanea skills en busca de código malicioso antes de instalación |
| **ci-cd-pipeline-builder** | Analiza stack → genera configuraciones de GitHub Actions / GitLab CI |
| **mcp-server-builder** | Construye servidores MCP desde especificaciones OpenAPI |
| **pr-review-expert** | Análisis de radio de explosión, escaneo de seguridad, delta de cobertura |
| **api-design-reviewer** | Linter REST API, detector de cambios de ruptura, scorecard de diseño |
| **api-test-suite-builder** | Escanea rutas API → genera suites completas de prueba |
| **dependency-auditor** | Escáner multi-lenguaje, cumplimiento de licencias, planificador de actualizaciones |
| **release-manager** | Generador de changelog, actualizador de versión semántica, comprobador de preparación |
| **observability-designer** | Diseñador SLO, optimizador de alertas, generador de paneles |
| **performance-profiler** | Profiling de Node/Python/Go, análisis de bundles, pruebas de carga |
| **monorepo-navigator** | Gestión de workspaces Turborepo/Nx/pnpm y análisis de impacto |
| **changelog-generator** | Commits convencionales → changelogs estructurados |
| **codebase-onboarding** | Auto-genera documentos de onboarding desde análisis del código fuente |
| **runbook-generator** | Código fuente → runbooks operacionales con comandos |
| **git-worktree-manager** | Desarrollo paralelo con aislamiento de puerto, sincronización de entorno |
| **env-secrets-manager** | Gestión de .env, detección de fugas, flujos de rotación |
| **incident-commander** | Playbook de respuesta a incidentes, clasificador de severidad, generador PIR |
| **tech-debt-tracker** | Escáner de deuda de código, priorizador, panel de tendencias |
| **interview-system-designer** | Diseñador de ciclo de entrevistas, banco de preguntas, calibrador |

---

## 🔒 Auditor de Seguridad de Skills (Skill Security Auditor)

Nuevo en v2.0.0 — audita cualquier skill en busca de riesgos de seguridad antes de la instalación:

```bash
python3 engineering/skill-security-auditor/scripts/skill_security_auditor.py /ruta/al/skill/
```

Escanea buscando: inyección de comandos, ejecución de código, exfiltración de datos, inyección de prompts, riesgos de la cadena de suministro de dependencias, escalada de privilegios. Devuelve **PASS / WARN / FAIL** con orientación de mitigación.

**Cero dependencias.** Funciona dondequiera que funcione Python.

---

## Skills Mejorados Recientemente

Actualizaciones con calidad de producción añadidas para:

- `engineering/git-worktree-manager` — ciclo de vida de worktree + scripts de automatización de limpieza
- `engineering/mcp-server-builder` — OpenAPI -> scaffold MCP + validador de manifiesto
- `engineering/changelog-generator` — generador de notas de lanzamiento + linter de commits convencionales
- `engineering/ci-cd-pipeline-builder` — detector de stack + generador de pipelines
- `marketing-skill/prompt-engineer-toolkit` — probador A/B de prompts + administrador de versiones/diferencias de prompts

Cada uno ahora incluye `scripts/`, `references/` extraídas y un `README.md` centrado en su uso.

---

## Ejemplos de Uso

### Revisión de Arquitectura
```
Usando el skill senior-architect, revisa nuestra arquitectura de microservicios
e identifica los 3 principales riesgos de escalabilidad.
```

### Creación de Contenido
```
Usando el skill content-creator, escribe un artículo de blog sobre desarrollo
aumentado por IA. Optimiza para SEO apuntando al "tutorial de Claude Code".
```

### Auditoría de Cumplimiento
```
Usando el skill mdr-745-specialist, revisa nuestra documentación técnica
para encontrar brechas de cumplimiento del Anexo II del MDR.
```

---

## Herramientas de Análisis en Python

~402 herramientas CLI incluidas con los skills (todas verificadas, solo stdlib):

```bash
# Chequeo de salud SaaS
python3 finance/saas-metrics-coach/scripts/metrics_calculator.py --mrr 80000 --customers 200 --churned 3 --json

# Análisis de voz de marca
python3 marketing-skill/content-production/scripts/brand_voice_analyzer.py article.txt

# Puntuación de deuda técnica
python3 c-level-advisor/cto-advisor/scripts/tech_debt_analyzer.py /ruta/al/codigo/fuente

# Priorización RICE
python3 product-team/product-manager-toolkit/scripts/rice_prioritizer.py features.csv

# Auditoría de seguridad
python3 engineering/skill-security-auditor/scripts/skill_security_auditor.py /ruta/al/skill/

# Landing page (TSX + Tailwind)
python3 product-team/landing-page-generator/scripts/landing_page_scaffolder.py config.json --format tsx
```

---

## Proyectos Relacionados

| Proyecto | Descripción |
|---------|-------------|
| [**Claude Code Skills & Agents Factory**](https://github.com/alirezarezvani/claude-code-skills-agents-factory) | Metodología para construir skills a escala |
| [**Claude Code Tresor**](https://github.com/alirezarezvani/claude-code-tresor) | Toolkit de productividad con más de 60 plantillas de prompts |
| [**Product Manager Skills**](https://github.com/Digidai/product-manager-skills) | Agente de Senior PM con 6 dominios de conocimiento, 12 plantillas, 30+ frameworks — descubrimiento, estrategia, entrega, métricas SaaS, coaching de carrera, artesanía de productos de IA |
| [**toprank**](https://github.com/nowork-studio/toprank) | 9 skills de SEO y Google Ads para Claude Code — conecta Google Search Console, PageSpeed Insights y la API de Google Ads; envía arreglos de meta tags, schema markup y pujas de palabras clave a la fuente o al CMS. MIT, 107 estrellas |

---

## Preguntas Frecuentes (FAQ)

**¿Cómo instalo los plugins de Claude Code?**
Añade el marketplace con `/plugin marketplace add alirezarezvani/claude-skills`, luego instala cualquier paquete de skills con `/plugin install <nombre>@claude-code-skills`.

**¿Funcionan estos skills con OpenAI Codex / Cursor / Windsurf / Aider?**
Sí. Los skills funcionan de forma nativa con 12 herramientas: Claude Code, OpenAI Codex, Gemini CLI, OpenClaw, Hermes Agent, Cursor, Aider, Windsurf, Kilo Code, OpenCode, Augment y Antigravity. Hermes Agent utiliza el mismo estándar SKILL.md de agentskills.io — ejecuta `python scripts/sync-hermes-skills.py` para instalarlo. Para otras herramientas ejecuta `./scripts/convert.sh --tool all` y luego `./scripts/install.sh --tool <nombre>`. Ve [Integraciones Multi-Herramienta](https://alirezarezvani.github.io/claude-skills/integrations/) para más detalles.

**¿La actualización romperá mi instalación?**
No. Seguimos el control de versiones semántico y mantenemos la compatibilidad con versiones anteriores en los lanzamientos de parches. Los argumentos existentes de los scripts, rutas a fuentes de plugins y la estructura de los SKILL.md nunca se cambian en las versiones parche. Consulta el [CHANGELOG](CHANGELOG.md) para más detalles sobre cada versión.

**¿Las herramientas de Python no tienen dependencias?**
Sí. Todas las ~402 herramientas CLI de Python usan solo la biblioteca estándar — no se requiere instalación de pip. Cada script está verificado para ejecutarse con `--help`.

**¿Cómo creo mi propio skill para Claude Code?**
Cada skill es una carpeta con un `SKILL.md` (frontmatter + instrucciones), y carpetas opcionales de `scripts/`, `references/` y `assets/`. Consulta la [Fábrica de Skills y Agentes](https://github.com/alirezarezvani/claude-code-skills-agents-factory) para obtener una guía paso a paso.

---

## Contribuir

¡Aceptamos contribuciones! Lee [CONTRIBUTING.md](CONTRIBUTING.md) para ver las pautas.

**Ideas rápidas:**
- Añadir nuevos skills en dominios sub-representados
- Mejorar herramientas en Python existentes
- Añadir cobertura de pruebas para scripts
- Traducir skills para mercados de habla no inglesa

---

## Licencia

MIT — consulta [LICENSE](LICENSE) para más detalles.

---

## Historial de Estrellas

[![Star History Chart](https://api.star-history.com/svg?repos=alirezarezvani/claude-skills&type=Date)](https://star-history.com/#alirezarezvani/claude-skills&Date)

---

**Construido por [Alireza Rezvani](https://alirezarezvani.com)** · [Medium](https://alirezarezvani.medium.com) · [Twitter](https://twitter.com/nginitycloud)
