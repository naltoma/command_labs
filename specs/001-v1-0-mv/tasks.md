# Tasks: Linux Command Learning Lab System Improvements

**Input**: Design documents from `/specs/001-v1-0-mv/`
**Prerequisites**: plan.md (required), research.md, data-model.md, contracts/

## Execution Flow (main)
```
1. Load plan.md from feature directory
   → ✅ Implementation plan loaded successfully
   → Tech stack: Bash 4.0+, Unix utilities, md5/md5sum
   → Structure: Single project with educational script system
2. Load optional design documents:
   → data-model.md: 5 entities → Lab Environment, Challenge Stage, Flag, Student Session, Grading System
   → contracts/: 2 files → setup_script_interface, grading_script_interface
   → research.md: Platform decisions, security measures, educational progression
3. Generate tasks by category:
   → Setup: project structure, script foundations, platform detection
   → Tests: validation scenarios, flag discovery tests, setup verification
   → Core: setup script, grading system, stage generators
   → Integration: stage creation, flag embedding, hash encryption
   → Polish: documentation, error handling, performance validation
4. Apply task rules:
   → Stage generation tasks marked [P] for parallel execution
   → Setup scripts sequential (shared configuration)
   → Tests before implementation (TDD constitutional requirement)
5. Number tasks sequentially (T001, T002...)
6. Generate dependency graph
7. Create parallel execution examples
8. Validate task completeness:
   → ✅ All contracts have test scenarios
   → ✅ All entities have implementation tasks  
   → ✅ All 19 stages have generation tasks
9. Return: SUCCESS (tasks ready for execution)
```

## Format: `[ID] [P?] Description`
- **[P]**: Can run in parallel (different files, no dependencies)
- Include exact file paths in descriptions

## Path Conventions
- **Single project structure** per implementation plan:
  - `scripts/` for main implementation
  - `tests/` for validation scenarios  
  - `labs/` for generated content (created by scripts)

## Phase 3.1: Setup & Infrastructure

- [ ] **T001** Create project directory structure with `scripts/`, `tests/`, and prepare for `labs/` generation
- [ ] **T002** Initialize shell script project with executable permissions and shebang headers  
- [ ] **T003** [P] Create platform detection utility in `scripts/utils/platform_detect.sh` for md5/md5sum compatibility
- [ ] **T004** [P] Create session ID validation utility in `scripts/utils/validate_session.sh` with regex pattern matching
- [ ] **T005** [P] Create flag generation utility in `scripts/utils/flag_generator.sh` with session ID embedding

## Phase 3.2: Tests First (TDD) ⚠️ MUST COMPLETE BEFORE 3.3

**CRITICAL: These tests MUST be written and MUST FAIL before ANY implementation**

- [ ] **T006** [P] Contract test for setup_linux_labs.sh in `tests/contract/test_setup_script.sh` validating all exit codes and output formats
- [ ] **T007** [P] Contract test for grade.sh in `tests/contract/test_grading_script.sh` validating flag validation logic
- [ ] **T008** [P] Integration test for complete student workflow in `tests/integration/test_student_workflow.sh` following quickstart.md scenarios
- [ ] **T009** [P] Integration test for session isolation in `tests/integration/test_session_isolation.sh` verifying multiple concurrent sessions
- [ ] **T010** [P] Validation test for flag discovery in `tests/validation/test_flag_discovery.sh` for each stage type (plain/encrypted)
- [ ] **T011** [P] Security test for anti-cheating measures in `tests/security/test_anti_cheat.sh` validating grep prevention

## Phase 3.3: Core Implementation (ONLY after tests are failing)

- [ ] **T012** Main setup script framework in `scripts/setup_linux_labs.sh` with argument parsing and validation
- [ ] **T013** Session management system in `scripts/setup_linux_labs.sh` with session ID embedding and storage
- [ ] **T014** Lab directory structure creation in `scripts/setup_linux_labs.sh` with proper permissions
- [ ] **T015** Main grading script framework in `scripts/grade.sh` with stage validation logic  
- [ ] **T016** Hash validation system in `scripts/grade.sh` with platform-specific md5/md5sum detection
- [ ] **T017** [P] Stage generator base class in `scripts/generators/stage_base.sh` with common functionality
- [ ] **T018** [P] Flag embedding system in `scripts/generators/flag_embedder.sh` with encryption support

## Phase 3.4: Stage Generation (19 Stages) - All [P] tasks

**Beginner Stages (1-6)**
- [ ] **T019** [P] Stage 01 generator in `scripts/generators/stage_01_ls_hidden.sh` - Basic ls -a discovery with hidden files
- [ ] **T020** [P] Stage 02 generator in `scripts/generators/stage_02_simple_less.sh` - Simple less/head text viewing
- [ ] **T021** [P] Stage 03 generator in `scripts/generators/stage_03_complex_less.sh` - Large file navigation + first hash encryption
- [ ] **T022** [P] Stage 04 generator in `scripts/generators/stage_04_tr_convert.sh` - Basic text transformation (upper/lower case)
- [ ] **T023** [P] Stage 05 generator in `scripts/generators/stage_05_tr_rot13.sh` - ROT13 decryption with cipher explanation
- [ ] **T024** [P] Stage 06 generator in `scripts/generators/stage_06_grep_basics.sh` - Simple file content searching

**Intermediate Stages (7-12)**
- [ ] **T025** [P] Stage 07 generator in `scripts/generators/stage_07_grep_recursive.sh` - Directory tree searching with complex structure
- [ ] **T026** [P] Stage 08 generator in `scripts/generators/stage_08_pipes_simple.sh` - Basic pipe operations introduction  
- [ ] **T027** [P] Stage 09 generator in `scripts/generators/stage_09_redirects_basic.sh` - Output redirection fundamentals
- [ ] **T028** [P] Stage 10 generator in `scripts/generators/stage_10_chmod_basics.sh` - File permissions with executable scripts
- [ ] **T029** [P] Stage 11 generator in `scripts/generators/stage_11_ps_processes.sh` - Process management and kill commands
- [ ] **T030** [P] Stage 12 generator in `scripts/generators/stage_12_sort_basics.sh` - Data sorting with field separators

**Advanced Stages (13-19)**
- [ ] **T031** [P] Stage 13 generator in `scripts/generators/stage_13_complex_pipes.sh` - Multi-command pipeline combinations
- [ ] **T032** [P] Stage 14 generator in `scripts/generators/stage_14_find_exec.sh` - File finding with command execution
- [ ] **T033** [P] Stage 15 generator in `scripts/generators/stage_15_advanced_grep.sh` - Pattern matching with complex regex
- [ ] **T034** [P] Stage 16 generator in `scripts/generators/stage_16_cut_uniq.sh` - Data field extraction and uniqueness
- [ ] **T035** [P] Stage 17 generator in `scripts/generators/stage_17_tail_watch.sh` - File monitoring and background processes
- [ ] **T036** [P] Stage 18 generator in `scripts/generators/stage_18_complex_integration.sh` - Advanced command integration
- [ ] **T037** [P] Stage 19 generator in `scripts/generators/stage_19_final_challenge.sh` - Comprehensive skill integration

## Phase 3.5: Integration & Documentation

- [ ] **T038** Main lab README.md generation in `scripts/generators/readme_generator.sh` with complete game instructions
- [ ] **T039** Individual stage README.md generation integrated into each stage generator with hints and examples
- [ ] **T040** Error handling and user feedback in `scripts/setup_linux_labs.sh` with clear progress reporting
- [ ] **T041** Error handling and validation feedback in `scripts/grade.sh` with detailed failure messages
- [ ] **T042** Help system implementation in both main scripts with --help flag support

## Phase 3.6: Polish & Validation

- [ ] **T043** [P] Performance optimization in `tests/performance/test_setup_speed.sh` validating <30 second setup requirement
- [ ] **T044** [P] Memory usage validation in `tests/performance/test_resource_usage.sh` for 50+ concurrent sessions
- [ ] **T045** [P] Cross-platform compatibility testing in `tests/compatibility/test_macos_linux.sh` for md5 variations
- [ ] **T046** Complete quickstart.md validation by executing full workflow scenario
- [ ] **T047** Final integration testing with all 19 stages and session workflow
- [ ] **T048** Documentation review and troubleshooting guide creation

## Dependencies

**Critical Path**:
- Setup (T001-T005) → Tests (T006-T011) → Core (T012-T018) → Stages (T019-T037) → Integration (T038-T042) → Polish (T043-T048)

**Specific Blocks**:
- T006-T011 MUST complete and FAIL before T012+ (TDD constitutional requirement)
- T003-T005 (utilities) block T012-T016 (main scripts)
- T017-T018 (generators base) block T019-T037 (individual stages)
- T019-T037 must complete before T038-T039 (documentation generation)

**Parallel Groups**:
- T003-T005: Platform utilities (independent files)
- T006-T011: Test scenarios (independent test files)
- T019-T037: All stage generators (independent stage directories)
- T043-T045: Performance tests (independent test files)

## Parallel Execution Examples

**Setup Phase Parallel**:
```bash
# Launch T003-T005 together:
Task "Create platform detection utility in scripts/utils/platform_detect.sh"
Task "Create session ID validation utility in scripts/utils/validate_session.sh"  
Task "Create flag generation utility in scripts/utils/flag_generator.sh"
```

**Test Phase Parallel**:
```bash
# Launch T006-T011 together:
Task "Contract test for setup_linux_labs.sh in tests/contract/test_setup_script.sh"
Task "Contract test for grade.sh in tests/contract/test_grading_script.sh"
Task "Integration test complete workflow in tests/integration/test_student_workflow.sh"
Task "Integration test session isolation in tests/integration/test_session_isolation.sh"
Task "Validation test flag discovery in tests/validation/test_flag_discovery.sh"
Task "Security test anti-cheating in tests/security/test_anti_cheat.sh"
```

**Stage Generation Mega-Parallel**:
```bash
# Launch T019-T037 together (19 stages):
Task "Stage 01 generator in scripts/generators/stage_01_ls_hidden.sh"
Task "Stage 02 generator in scripts/generators/stage_02_simple_less.sh"
# ... all 19 stage generators can run simultaneously
Task "Stage 19 generator in scripts/generators/stage_19_final_challenge.sh"
```

## Notes

- **[P] tasks** = Different files, no shared dependencies
- **TDD Critical**: Verify all tests (T006-T011) fail before implementing T012+
- **Platform Support**: All tasks must handle both macOS (md5) and Linux (md5sum)
- **Educational Focus**: Each stage task includes comprehensive README.md with examples
- **Security**: Hash encryption implementation starts at T021 (Stage 03)
- **Session Isolation**: Every task must support concurrent multi-student usage

## Validation Checklist
*GATE: All must be ✅ before task execution*

- [x] All contracts (setup_script_interface, grading_script_interface) have corresponding test tasks
- [x] All entities (Lab Environment, Challenge Stage, Flag, Student Session, Grading System) have implementation tasks
- [x] All tests (T006-T011) come before implementation (T012+)
- [x] Parallel tasks (marked [P]) are truly independent with different file paths
- [x] Each task specifies exact file path for implementation
- [x] No [P] task modifies same file as another [P] task
- [x] 19 stage generators align with research.md educational progression
- [x] TDD constitutional requirement enforced with failing tests first