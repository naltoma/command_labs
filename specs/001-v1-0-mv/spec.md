# Feature Specification: Linux Command Learning Lab System Improvements

**Feature Branch**: `001-v1-0-mv`  
**Created**: 2025-09-08  
**Status**: Draft  
**Input**: User description: "v1.0.mvをベースにsetup_linux_labs.shはを用意しました。但し修正したい箇所が多数あります。v1.1.mdを参考に修正したいです。"

## Execution Flow (main)
```
1. Parse user description from Input
   → Modifying existing setup_linux_labs.sh based on v1.0.md requirements with v1.1.md improvements
2. Extract key concepts from description
   → Actors: Students learning Linux commands, Instructors setting up labs
   → Actions: Initialize lab environments, complete challenges, grade submissions
   → Data: Challenge stages, flags, grading results
   → Constraints: Must be educational, progressive difficulty, secure from cheating
3. For each unclear aspect:
   → Reorganization will result in approximately 18-19 stages (adding 2 new beginner stages, deleting 2-3 advanced stages)
   → Hash algorithm will use standard command-line tools (md5sum/sha256sum) available on target systems
4. Fill User Scenarios & Testing section
   → Clear user flow from setup to completion identified
5. Generate Functional Requirements
   → All requirements are testable and measurable
6. Identify Key Entities
   → Lab Environment, Challenge Stage, Flag, Student Session, Grading System
7. Run Review Checklist
   → Spec focuses on user needs without implementation details
8. Return: SUCCESS (spec ready for planning)
```

---

## ⚡ Quick Guidelines
- ✅ Focus on WHAT users need and WHY
- ❌ Avoid HOW to implement (no tech stack, APIs, code structure)
- 👥 Written for business stakeholders, not developers

---

## User Scenarios & Testing *(mandatory)*

### Primary User Story
An instructor runs the setup script with a custom identifier to create a progressive Linux command learning environment. Students work through increasingly difficult challenges, discovering flags by executing proper Linux commands. Each flag must be saved to verify progress and unlock subsequent stages.

### Acceptance Scenarios
1. **Given** an instructor wants to set up labs, **When** they run `bash setup_linux_labs.sh 2025hoge`, **Then** a complete lab environment is created with custom flags containing "2025hoge"
2. **Given** a student completes stage 1, **When** they save the flag to session/01.txt and run grade.sh, **Then** the system validates the flag and allows progression to stage 2
3. **Given** a student attempts to cheat by searching for flags, **When** they use grep on stage 3+ files, **Then** they find only encrypted hash values, not readable flags
4. **Given** a student needs guidance, **When** they read any stage README.md, **Then** they understand the situation, clear conditions, and receive helpful hints with examples

### Edge Cases
- What happens when students try to bypass challenges by directly accessing solution files?
- How does the system handle incorrect flag submissions?
- What occurs if students attempt to modify grading scripts?

## Requirements *(mandatory)*

### Functional Requirements
- **FR-001**: System MUST generate custom flags incorporating user-provided identifier (e.g., FLAG{HIDDEN_LISTING_OK:2025hoge})
- **FR-002**: System MUST create comprehensive README.md explaining game purpose, flag discovery process, and submission workflow
- **FR-003**: System MUST provide clear stage progression from basic commands to advanced combinations
- **FR-004**: System MUST encrypt flags in stages 3+ using hash values to prevent grep-based cheating
- **FR-005**: System MUST generate strict grading script that validates exact flag matches
- **FR-006**: System MUST create session directory structure for flag storage and progress tracking
- **FR-007**: Each stage MUST provide detailed README with situation, clear conditions, and educational hints
- **FR-008**: System MUST organize stages in logical learning progression from simple to complex commands
- **FR-009**: System MUST prevent challenge bypass by requiring actual command execution for flag discovery
- **FR-010**: System MUST support both individual command practice and command combination challenges

### Key Entities *(include if feature involves data)*
- **Lab Environment**: Complete directory structure with all challenge stages and support files
- **Challenge Stage**: Individual learning module with specific Linux command focus and difficulty level
- **Flag**: Unique identifier string that proves challenge completion, may be encrypted in advanced stages
- **Student Session**: Progress tracking system storing discovered flags and completion status
- **Grading System**: Validation mechanism ensuring correct flag discovery and preventing cheating

---

## Review & Acceptance Checklist
*GATE: Automated checks run during main() execution*

### Content Quality
- [x] No implementation details (languages, frameworks, APIs)
- [x] Focused on user value and business needs
- [x] Written for non-technical stakeholders
- [x] All mandatory sections completed

### Requirement Completeness
- [x] No [NEEDS CLARIFICATION] markers remain
- [x] Requirements are testable and unambiguous  
- [x] Success criteria are measurable
- [x] Scope is clearly bounded
- [x] Dependencies and assumptions identified

---

## Execution Status
*Updated by main() during processing*

- [x] User description parsed
- [x] Key concepts extracted
- [x] Ambiguities marked
- [x] User scenarios defined
- [x] Requirements generated
- [x] Entities identified
- [x] Review checklist passed

---