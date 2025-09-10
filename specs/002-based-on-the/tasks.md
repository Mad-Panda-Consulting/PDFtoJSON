# Tasks: N8N Workflow Templates

**Input**: Design documents from `/Users/murodos/Documents/_Mad Panda_/Proyectos/PDFtoJSON/specs/002-based-on-the/`
**Prerequisites**: plan.md (required), research.md, data-model.md, contracts/

## Execution Flow (main)
```
1. Load plan.md from feature directory
   → If not found: ERROR "No implementation plan found"
   → Extract: tech stack, libraries, structure
2. Load optional design documents:
   → data-model.md: Extract entities → model tasks
   → contracts/: Each file → contract test task
   → research.md: Extract decisions → setup tasks
3. Generate tasks by category:
   → Setup: project init, dependencies, linting
   → Tests: contract tests, integration tests
   → Core: models, services, CLI commands
   → Integration: DB, middleware, logging
   → Polish: unit tests, performance, docs
4. Apply task rules:
   → Different files = mark [P] for parallel
   → Same file = sequential (no [P])
   → Tests before implementation (TDD)
5. Number tasks sequentially (T001, T002...)
6. Generate dependency graph
7. Create parallel execution examples
8. Validate task completeness:
   → All contracts have tests?
   → All entities have models?
   → All endpoints implemented?
9. Return: SUCCESS (tasks ready for execution)
```

## Format: `[ID] [P?] Description`
- **[P]**: Can run in parallel (different files, no dependencies)
- Include exact file paths in descriptions

## Path Conventions
- **N/A for this plan**

## Phase 3.1: Setup
- [ ] T001: Set up N8N environment with Supabase and OpenAI credentials.
- [ ] T002: Import the initial workflow JSON files from `contracts/` into N8N.

## Phase 3.2: Core Implementation
- [ ] T003: **Single Document Processing Workflow**:
    - Implement the webhook trigger.
    - Add a Supabase node to fetch the pattern definition.
    - Add a "Function" node to apply the extraction pattern.
    - Add an "If" node to check if the extraction was successful.
    - If successful, add a Supabase node to save the result to the `extractions` table.
    - If it fails, add a "Workflow" node to trigger the "AI Fallback" workflow.
- [ ] T004: **AI Fallback Workflow**:
    - Implement the workflow trigger.
    - Add an OpenAI node to perform structured extraction.
    - Add a Supabase node to save the AI-generated result to the `extractions` table.
- [ ] T005: **Batch Processing Workflow**:
    - Implement a webhook trigger to start the batch process.
    - Add a Supabase node to fetch the documents for the batch.
    - Add a "Split in Batches" node to process documents one by one.
    - For each document, call the "Single Document Processing" workflow.
    - Implement error handling and retries for failed extractions.
- [ ] T006: **Pattern Testing Workflow**:
    - Implement a webhook trigger for real-time testing.
    - Add a "Function" node to apply the extraction pattern to the sample text.
    - Return the extraction preview and validation results in the webhook response.

## Phase 3.3: Integration
- [ ] T007: Configure Supabase nodes in all workflows to connect to the correct tables and functions.
- [ ] T008: Configure OpenAI nodes with the correct API key and prompt.
- [ ] T009: Configure webhook security with secret URLs and authentication tokens.

## Phase 3.4: Polish
- [ ] T010: [P] Add detailed logging to all workflows.
- [ ] T011: [P] Implement performance monitoring for batch processing.
- [ ] T012: [P] Create documentation for each workflow, explaining how to use and configure it.

## Dependencies
- T001, T002 must be done before all other tasks.
- T003 depends on T004.
- T005 depends on T003.

## Parallel Example
```
# Launch T010-T012 together:
Task: "Add detailed logging to all workflows."
Task: "Implement performance monitoring for batch processing."
Task: "Create documentation for each workflow, explaining how to use and configure it."
```
