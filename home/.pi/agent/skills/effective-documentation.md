---
name: effective-documentation
description: Analyze a codebase and produce terse, verified documentation that explains architecture, behavior, workflows, interfaces and constraints with no filler. Use when documenting a repo or subsystem, writing an implementation guide, creating onboarding material, or updating docs after code changes.
---

# Effective Codebase Documentation

Write docs that answer "how do I use this" and "what do I need to know" with zero padding. Every sentence must carry a fact, a step or a decision.

## Style: minimal

Hard rules. A draft is not done until it passes all of them.

* Delete every sentence that survives removal without losing information.
* Steps, tables, bullets, snippets, checklists. Prose only when a list cannot express it.
* No intro, no motivation, no benefits pitch, no closing summary.
* No throat-clearing: "es importante", "cabe mencionar", "en este documento veremos", "de esta manera", "a continuación".
* No unsupported adjectives: robusto, escalable, simple, poderoso, eficiente, sinergia.
* Do not restate the title, the obvious, or what a code block already says.
* One paragraph is one line. Never hard-wrap prose.
* Imperative in steps: "Abre", "Llama", "Ciérralo".
* Explain a decision only when it changes what the reader does. Otherwise omit.
* Name things as the code names them. No invented synonyms.
* If a section would contain one filler sentence, delete the section.
* Shortest runnable snippet. Trim logging, error handling and boilerplate that does not teach the contract.

Do:

```text
El stream no marca nada. Leer es siempre una llamada aparte.
```

Do not:

```text
Es importante destacar que el sistema, gracias a su diseño, permite mantener
la bandeja sincronizada de manera robusta y sencilla para el usuario final.
```

## Workflow

1. Define target: subsystem, audience, the questions the doc answers, output location and form.
2. Map the repo: entry points, boundaries, persistence, config, tests, migrations, CI, existing docs. Read files, never guess from names.
3. Trace execution: what triggers, who receives, where data moves, where decisions happen, side effects, results and failures. Include concurrency and cleanup.
4. Read tests, fixtures and migrations. They state expected behavior more precisely than code.
5. Write the doc using the structures below.
6. Verify every claim against code, tests or config. Mark what you could not verify.
7. Revision pass: remove filler, then re-read each heading and ask if it earns its place.

## Structures

Pick one, then cut sections that do not apply.

**Implementation guide** (the default for a new client or integration):

1. Lo que necesitas: endpoints, auth, permissions, preconditions.
2. Pasos numerados, uno por acción.
3. Contrato: request, response, payloads, frames, códigos de error.
4. Ejemplos mínimos por plataforma.
5. Errores comunes.
6. Checklist.

**Subsystem guide**:

1. Responsabilidad en una línea.
2. Interfaz pública: entradas, salidas, errores, auth.
3. Flujo: disparador, componentes, estado, efectos.
4. Modelo de datos y persistencia.
5. Configuración y valores por defecto.
6. Límites, invariantes y modos de falla.
7. Pruebas y cómo correrlas.
8. Mapa de archivos.

**README**:

1. Qué es y para qué.
2. Requisitos.
3. Instalar, correr, probar: comandos verificados con su directorio.
4. Configuración.
5. Límites conocidos.
6. Dónde seguir leyendo.

**ADR**:

1. Contexto.
2. Decisión.
3. Alternativas descartadas y por qué.
4. Consecuencias y cuándo se revisa.

## Content rules

* Commands: exact text, directory, prerequisite, expected result. Never present an unverified command.
* Interfaces: purpose, inputs, outputs, errors, auth, side effects, one minimal example, file path.
* Data: structures, ownership, lifecycle, constraints, defaults, migrations.
* Failure modes: symptom, cause, where it surfaces, log or diagnostic, recovery, retry semantics.
* Constraints: ordering, thread safety, ownership, naming, performance limits, protocol assumptions. These outrank file narration.
* Source references: exact paths, symbols when useful. Link to canonical definitions instead of copying code.
* Diagrams only when they beat a list. Mermaid, names matching the code.
* Uncertainty labels: **Confirmed**, **Inferred**, **Unverified**, **Outdated**, **Open question**. Never promote an inference to a fact.

## Length targets

* Implementation guide: 60 to 150 lines.
* Subsystem guide: 80 to 250 lines.
* README: 40 to 120 lines.
* ADR: 20 to 60 lines.

Over budget means filler or duplicated code. Cut before adding sections.

## Output

When writing docs, return:

1. The document.
2. Source map: files and symbols the claims rest on.
3. Uncertainties and conflicts found, one line each.

When auditing existing docs, return:

1. Stale or wrong claims, with evidence.
2. Missing critical information.
3. Structure and usability issues.
4. Prioritized fixes, highest impact first.

## Constraints

* Do not modify code unless asked.
* Do not claim to have run commands you did not run.
* Do not infer behavior from filenames.
* Do not expose secrets, tokens or personal data.
* Do not narrate files one by one unless asked.
* Do not keep wrong docs for consistency. Fix or delete.
* Do not hide contradicting evidence.
