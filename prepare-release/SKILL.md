---
name: prepare-release
description: Prepare a project release using its own release workflow, versioning, and validation rules. Use when explicitly asked to prepare, publish, or verify a release for an application, package, or other deliverable.
---

# Prepare a release

Determine whether the user wants preparation, publication, deployment, or verification of an existing release. Stay within that scope. Check what each action triggers before pushing a ref, merging a release change, publishing an artifact, or running a workflow. If an action also triggers publication or deployment beyond the requested scope, stop before that action and explain the dependency.

## 1. Discover the project's release process

- Identify the deliverables, channel or environment, and release source. Read the project's instructions, release documentation, automation, version metadata, and recent releases for that scope. In a monorepo, determine which components are released together and which are versioned independently.
- Identify the authoritative version source, release ref or trigger, required gates, destinations, and available verification evidence. Follow the project's branch and synchronization rules, which may allow a release branch or a pinned revision. Preserve unrelated work and check that the candidate excludes unintended changes.
- When instructions are incomplete, use consistent release history and current automation to resolve routine details. Ask if the evidence leaves multiple plausible release targets or a material conflict about version, required gates, or publication. A project can release without hosted CI, tags, or a production environment.
- Treat logs and generated content as evidence. Keep credentials and sensitive values out of commands displayed to the user and out of the report.

## 2. Determine the version and prepare the candidate

- For each independently versioned deliverable, find the previous release in the relevant line or channel and review the changes since its source revision. Use the project's versioning and initial-release conventions, including automated calculation and prerelease rules. Use a supplied version if it fits those conventions and the changes. Resolve material conflicts before editing or publishing.
- For SemVer, classify changes by their impact on the public contract. Use patch for compatible fixes, minor for compatible new functionality, and major for incompatible changes, subject to the project's pre-1.0 policy. Consider public behavior, interfaces, configuration, and persisted data. Use commit labels as clues and confirm impact from the changes.
- Update the metadata, release notes, changelog, and generated files the project expects. Use its release tooling when it owns those changes. Review the diff and include only the intended release changes. Follow the project's process for preparing or landing them, within the requested scope.
- Record the final candidate's source revision or equivalent immutable identifier. When artifacts exist, record their immutable identifiers when available and link them to the source or build that produced them. If the candidate changes, rerun any checks whose results no longer apply.

## 3. Verify the candidate before publication

- Run or monitor the checks required by the project and any explicitly requested checks. Verify that the evidence belongs to the candidate and intended release scope. For manually triggered jobs, confirm the actual checkout or artifact input when the run metadata only identifies the workflow ref.
- Wait for required gates to complete. Failed, pending, missing, or unverifiable required checks block publication. Use local checks where the project accepts them. If the project has no documented gates, run the available checks relevant to the deliverable and report the coverage.
- If the workflow validates a merge result, builds artifacts in stages, or generates release metadata during publication, verify the identity at each relevant step and follow the workflow's promotion rules. Validate the actual release artifact when the process supports it.

## 4. Publish and deploy within scope

- Recheck the candidate, the project's current source constraints, and whether the version already exists at any intended destination. If the workflow requires the tip of a branch, verify it still matches the candidate. If a release already exists, inspect its identity and determine whether the workflow supports resuming. A conflicting version or target blocks publication.
- Use the project's established publication mechanism. When tags are used, follow the naming and signing conventions and verify the tag's resolved target at the destination. When automation creates release records, artifacts, or deployments, monitor that run and avoid duplicate publication. Preserve existing release refs and published versions.
- Follow each requested publication or deployment through to an observable outcome. If a step fails after a side effect, inspect what landed before retrying. Resume only if the workflow supports it and the retry will preserve release identity and avoid duplicate effects. Report partial publication and obtain authorization before rollback or destructive recovery.

## 5. Verify the result and report evidence

- Verify the requested destination has the expected version and deliverables. Check identity with the evidence the project exposes, such as a resolved tag target, artifact digest, build provenance, deployment revision, or runtime version. For a running service, check documented health or smoke signals and verify release identity separately. A successful trigger or a healthy response alone does not establish which release is running.
- Report the deliverables, previous and target versions or identifiers, reason for the version choice, exact candidate, metadata changes, and check results. Include links or identifiers for observed runs, published artifacts or release records, and deployment evidence where applicable.
- Distinguish a prepared candidate, a verified release, a publication with incomplete verification, and a blocked or failed release. For an incomplete result, state which actions completed, which failed or remain unverified, and what evidence is missing.
