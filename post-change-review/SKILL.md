---
name: post-change-review
description: Post-change review after completing a feature or bug fix, or when preparing a commit. Inspect changed Java/Quarkus code for regressions, NQEQ conventions, clean code, needless complexity, and focused test coverage.
---

# Post-Change Review

Review completed change before commit. Goal: confirm changed surface is correct,
consistent with this repository, and no heavier than needed. Review only; edit
only after user asks.

## 1. Set review range

Use explicit user range when given. Otherwise:

1. For a commit request, inspect all changes from `HEAD`, staged and unstaged.
2. For a finished feature or bug fix, inspect its uncommitted diff.
3. If neither exists, inspect user-named commit or range.

Collect changed files, tests, configuration/dependency changes, and affected
user-facing or workflow surfaces. Read callers and neighboring implementations for every changed shared Resource,
RN, DAO, mapper, converter, entity, TO, or helper.

**Done:** every changed file is classified as Resource, RN, DAO, entity/TO,
mapper/converter, test, configuration/dependency, migration/database, or
generated/unrelated.

## 2. Run smallest relevant gate

Always run `git diff --check`.

Run relevant checks:

- `mvn test -Dtest=<ChangedTest>` when focused unit tests exist.
- `mvn test` when behavior changed without a focused target, tests changed, or
  source/configuration/dependency changes need broader confidence.
- `mvn package -DskipTests` when packaging, Quarkus build configuration,
  dependencies, native-image configuration, or runtime resources changed.
- `mvn package -Pnative -DskipTests` only when native build compatibility is
  directly affected or explicitly requested.

Report unavailable or failing checks as validation gaps; never call them a pass.
Do not run `mvn compile` before `mvn test`; Maven's `test` phase already runs
required compilation phases.

**Done:** every applicable check has a pass, failure, or unavailable result.

## 3. Review changed behavior

Check changed code and its callers for:

- altered quality-event workflow gates, especially `StatusEtapa`,
  `StatusEvento`, delegation, approval, implantation, and efficacy states;
- Resource → RN → DAO boundary violations, missing `@Transactional`,
  `@RequestScoped`, audit interceptor, or required `@Seguranca` protection;
- endpoint path, HTTP status, header (`cd-Usuario`), request validation,
  multipart, exception mapping, or response-serialization regressions;
- writes that bypass required PL/SQL stored procedures, or reads that bypass
  established JPQL Named Queries;
- incorrect `PlSqlCursorConfig` parameter names, directions, types, package
  prefix, returned identifiers, cursor handling, or transaction scope;
- unsafe lazy relation serialization, incorrect MapStruct relation mapping, or
  entity/TO contract drift;
- `%dev.`/production configuration, datasource, environment-variable,
  OpenTelemetry, or native-image regressions;
- data loss, authorization bypass, secrets, SQL/PLSQL injection, or unsafe
  user input handling.

Read behavior tests when present. Require a focused test for a bug fix or new
observable behavior unless existing Mockito/JUnit coverage demonstrably
exercises it. Tests must remain pure unit tests: no `@QuarkusTest`; Resources
and DAOs use existing reflection injection patterns.

**Done:** each behavior change has an evidence-backed result or finding.

## 4. Apply clean cut

Use repository precedent before proposing new code. Flag only issues with a
concrete cost:

- duplicated conditions, TO/entity mapping, PL/SQL call setup, validation, or
  business rules that can drift;
- dead code, stale comments, unused imports, or obsolete compatibility paths;
- names, Resource/RN/DAO boundaries, or mixed responsibilities that hide
  business intent;
- new dependencies where Java, Quarkus, Jakarta, or installed libraries
  already cover the need;
- helpers, services, factories, interfaces, wrappers, flags, or configuration
  introduced for one current use without a concrete near-term need;
- abstractions that obscure a straightforward JAX-RS, CDI, JPA, or PL/SQL flow.

Do not demand extraction merely for short one-off logic. Preserve abstractions
that encode existing NQEQ workflow, audit, security, persistence, or shared
framework behavior.

**Done:** every complexity finding identifies code to remove, reuse, or simplify
and explains its concrete cost.

## 5. Report findings

Use compact output:

```markdown
## Post-change review

Range: <range>
Gate: <pass | fail | partial>

### Findings
- [BLOCKING] <file:line> — <impact>. <smallest fix>. [<evidence>]
- [SHOULD-FIX] <file:line> — <maintenance or test risk>. <smallest fix>. [<evidence>]
- [NIT] <file:line> — <safe cleanup>. [<evidence>]

### Verified
- <behavior or convention verified>

### Validation gaps
- <failed or unavailable check, if any>
```

Use `BLOCKING` only for likely regressions, security flaws, data loss,
authorization/workflow bypasses, failing gates, or reproducible flaky tests.
Use `SHOULD-FIX` for drift risk, missing behavior coverage, or needless
complexity with a concrete maintenance cost. Use `NIT` for safe deferrable
cleanup. Omit empty sections.

State `No findings` when none exist. Do not approve, commit, or modify code
until user explicitly asks.