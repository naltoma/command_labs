# Implementation Plan: Linux Command Learning Lab System Improvements

**Branch**: `001-v1-0-mv` | **Date**: 2025-09-08 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/001-v1-0-mv/spec.md`

## Execution Flow (/plan command scope)
```
1. Load feature spec from Input path
   → ✅ Feature spec loaded successfully
2. Fill Technical Context (scan for NEEDS CLARIFICATION)
   → Shell scripting project with educational focus
   → Set Structure Decision based on project type
3. Evaluate Constitution Check section below
   → Simple educational tool, minimal architecture complexity
   → Update Progress Tracking: Initial Constitution Check
4. Execute Phase 0 → research.md
   → Research Linux command pedagogy and security best practices
5. Execute Phase 1 → contracts, data-model.md, quickstart.md, CLAUDE.md
6. Re-evaluate Constitution Check section
   → Validate design simplicity
   → Update Progress Tracking: Post-Design Constitution Check
7. Plan Phase 2 → Describe task generation approach (DO NOT create tasks.md)
8. STOP - Ready for /tasks command
```

**IMPORTANT**: The /plan command STOPS at step 7. Phases 2-4 are executed by other commands:
- Phase 2: /tasks command creates tasks.md
- Phase 3-4: Implementation execution (manual or via tools)

## Summary
Comprehensive overhaul of the Linux Command Learning Lab system to create a progressive, secure educational environment where students discover flags through proper command execution. Key improvements include custom flag generation, anti-cheating measures via hash encryption, enhanced documentation, and reorganized stage progression from basic to advanced Linux commands.

## Technical Context
**Language/Version**: Bash 4.0+ (shell scripting)
**Primary Dependencies**: Standard Unix utilities (grep, sed, awk, find, md5/shasum for macOS, md5sum/sha256sum for Linux)
**Storage**: File system based (text files, directory structures)
**Testing**: Manual testing with sample flag discovery scenarios
**Target Platform**: Linux/Unix environments (educational lab systems)
**Project Type**: single (shell script based educational tool)
**Performance Goals**: Instant setup (<30 seconds), fast flag validation (<1 second)
**Constraints**: Must work in restricted educational environments, no external dependencies
**Scale/Scope**: 18-19 progressive challenge stages, support for 50+ concurrent students

## Constitution Check
*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

**Simplicity**:
- Projects: 1 (setup script with challenge stages)
- Using framework directly? (direct shell scripting, no wrappers)
- Single data model? (file-based flag system)
- Avoiding patterns? (simple directory structure, no complex abstractions)

**Architecture**:
- EVERY feature as library? (N/A - educational content generator)
- Libraries listed: setup_linux_labs.sh (main setup), grade.sh (validation)
- CLI per library: setup_linux_labs.sh --help, grade.sh --help
- Library docs: README.md format for educational purposes

**Testing (NON-NEGOTIABLE)**:
- RED-GREEN-Refactor cycle enforced? (test scenarios → validate they fail → implement stages)
- Git commits show tests before implementation? (validation scenarios before stage content)
- Order: Scenario validation → Stage content → Integration testing
- Real dependencies used? (actual Linux commands, real file system)
- Integration tests for: flag discovery workflows, grading system, stage progression
- FORBIDDEN: Creating stages without validating discovery mechanisms first

**Observability**:
- Structured logging included? (setup progress logs, grading validation logs)
- Frontend logs → backend? (N/A - educational tool)
- Error context sufficient? (clear error messages for setup/grading failures)

**Versioning**:
- Version number assigned? (v1.1.0 - major improvements to v1.0)
- BUILD increments on every change? (stage modifications increment build)
- Breaking changes handled? (migration from v1.0 structure documented)

## Project Structure

### Documentation (this feature)
```
specs/001-v1-0-mv/
├── plan.md              # This file (/plan command output)
├── research.md          # Phase 0 output (/plan command)
├── data-model.md        # Phase 1 output (/plan command)
├── quickstart.md        # Phase 1 output (/plan command)
├── contracts/           # Phase 1 output (/plan command)
└── tasks.md             # Phase 2 output (/tasks command - NOT created by /plan)
```

### Source Code (repository root)
```
# Single project structure (educational script system)
scripts/
├── setup_linux_labs.sh     # Main setup script
├── grade.sh                 # Grading validation
└── stage_generators/        # Individual stage creation modules

labs/                        # Generated lab environment
├── README.md               # Game instructions
├── session/                # Student progress tracking
├── 01_ls_hidden/           # Basic ls command stage
├── 02_simple_less/         # Basic less/head command stage
├── 03_complex_less/        # Advanced text viewing
├── 04_tr_convert/          # Text transformation basics
├── 05_tr_rot13/            # ROT13 decryption
├── ...                     # Progressive stages
└── grade.sh                # Per-session grading script

tests/
├── setup_validation/       # Setup process testing
├── stage_discovery/        # Flag discovery testing
└── grading_accuracy/       # Grading system validation
```

**Structure Decision**: Option 1 (Single project) - Educational shell script tool with generated content structure

## Phase 0: Outline & Research
*✅ Phase 0 COMPLETE - See research.md*

**Completed Research Areas**:
1. **Hash Algorithm Selection**: md5sum chosen for universal compatibility
2. **Progressive Learning Methodology**: Scaffolded 19-stage progression designed
3. **Anti-Cheating Security**: Multi-layer approach with hash encryption
4. **Educational Content Progression**: Cognitive load based organization
5. **File System Design**: Hierarchical structure with educational elements
6. **Session Management**: File-based tracking with validation checksums

**Key Decisions Made**:
- Use md5 (macOS) or md5sum (Linux) for stage 3+ flag encryption
- Implement 19-stage progression (added 2 beginner, removed 2-3 advanced)
- File-based session tracking for classroom compatibility
- Multi-layer security preventing grep-based shortcuts

## Phase 1: Design & Contracts
*✅ Phase 1 COMPLETE - See data-model.md, contracts/, quickstart.md*

**Generated Artifacts**:
1. **data-model.md**: Core entities (Lab Environment, Challenge Stage, Flag, Student Session, Grading System)
2. **contracts/setup_script_interface.md**: Complete setup script API specification
3. **contracts/grading_script_interface.md**: Validation system interface
4. **quickstart.md**: 5-minute start guide with complete workflow
5. **CLAUDE.md**: Agent context file with current project state

**Design Validation**:
- All entities have clear validation rules and state transitions
- Contracts specify exact input/output behaviors with examples
- File system mapping provides clear storage strategy
- Educational progression validated against cognitive load research

## Phase 2: Task Planning Approach
*Phase 2 planning approach described - Ready for /tasks command*

**Task Generation Strategy**:
The `/tasks` command will generate implementation tasks using this approach:

1. **Load Design Artifacts**: Parse data-model.md and contracts/ for implementation requirements

2. **Generate Core Infrastructure Tasks**:
   - Create main setup_linux_labs.sh script structure [P]
   - Implement session ID validation and flag generation [P]
   - Create grading script framework with hash validation [P]
   - Build stage generator utility functions [P]

3. **Generate Stage-Specific Tasks** (19 stages):
   - Stage 01: Basic ls -a hidden file discovery [P]
   - Stage 02: Simple less/head text viewing [P]
   - Stage 03: Complex large file navigation + hash encryption [P]
   - Stage 04: Basic tr text transformation [P]  
   - Stage 05: ROT13 decryption challenge [P]
   - Stages 06-19: Progressive command complexity [P]

4. **Generate Validation Tasks**:
   - Create test scenarios for each stage's flag discovery
   - Implement grading system accuracy tests
   - Build setup script integration tests
   - Create student workflow validation

5. **Generate Documentation Tasks**:
   - Main lab README.md with complete game instructions
   - Individual stage README.md files with hints and examples
   - Error handling and troubleshooting documentation

**Task Ordering Strategy**:
- **TDD Order**: Test scenarios before implementation (constitutional requirement)
- **Dependency Order**: Core infrastructure → Stage generators → Individual stages
- **Parallel Execution**: Mark [P] for independent stage creation tasks
- **Educational Order**: Stages 1-2 (confidence building) → 3+ (encryption) → Advanced combinations

**Estimated Task Breakdown**:
- Core infrastructure: 8-10 tasks
- Stage generation: 19 tasks (one per stage)
- Validation and testing: 6-8 tasks
- Documentation: 4-5 tasks
- **Total**: ~40-45 numbered, ordered tasks in tasks.md

**Integration Points**:
- Each stage task includes: directory creation, content generation, README creation, flag embedding
- All tasks must validate against contracts (setup script interface, grading interface)
- Final integration task validates complete student workflow from quickstart.md

## Phase 3+: Future Implementation
*These phases are beyond the scope of the /plan command*

**Phase 3**: Task execution (/tasks command creates tasks.md)  
**Phase 4**: Implementation (execute tasks.md following constitutional principles)  
**Phase 5**: Validation (run tests, execute quickstart.md, performance validation)

## Complexity Tracking
*No constitutional violations identified - educational tool maintains simplicity*

All complexity justified by educational requirements:
- 19 stages necessary for progressive skill building
- Hash encryption required for academic integrity
- File-based storage appropriate for classroom environments

## Progress Tracking
*✅ All planning phases complete*

**Phase Status**:
- [x] Phase 0: Research complete (/plan command)
- [x] Phase 1: Design complete (/plan command)
- [x] Phase 2: Task planning complete (/plan command - describe approach only)
- [ ] Phase 3: Tasks generated (/tasks command)
- [ ] Phase 4: Implementation complete
- [ ] Phase 5: Validation passed

**Gate Status**:
- [x] Initial Constitution Check: PASS
- [x] Post-Design Constitution Check: PASS  
- [x] All NEEDS CLARIFICATION resolved
- [x] Complexity deviations documented (none required)

---
*Implementation plan complete - Ready for /tasks command execution*
*Based on Constitution v2.1.1 - See `/memory/constitution.md`*