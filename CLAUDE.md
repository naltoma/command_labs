# Claude Code Context: Linux Command Learning Labs

## Project Overview
Educational shell script system that generates progressive Linux command learning environments. Students discover flags by executing proper command sequences, with anti-cheating measures via hash encryption for advanced stages.

## Current Architecture

### Core Scripts
- `setup_linux_labs.sh`: Main initialization script accepting session IDs
- `grade.sh`: Validation system for flag submissions
- `stage_generators/`: Individual stage creation modules

### Generated Structure
```
labs/
├── README.md              # Game instructions
├── session/               # Student progress tracking
├── 01_ls_hidden/         # Basic ls -a discovery
├── 02_simple_less/       # Text viewing practice  
├── 03_complex_less/      # Advanced text navigation
└── ...                   # 19 total progressive stages
```

## Key Technical Patterns

### Flag Generation System
```bash
# Plain text flags (stages 1-2)
FLAG{ACTION_DESCRIPTION:SESSION_ID}
# Example: FLAG{HIDDEN_LISTING_OK:2025hoge}

# Hash encrypted flags (stages 3+)
# macOS: echo "FLAG{COMPLEX_DISCOVERY:SESSION_ID}" | md5
# Linux: echo "FLAG{COMPLEX_DISCOVERY:SESSION_ID}" | md5sum | cut -d' ' -f1
# Stored as hash, validated by reconstructing original
```

### Session Management
- File-based progress tracking in `session/XX.txt` 
- Session ID embedding prevents flag sharing between classes
- Validation via exact string matching with hash verification

### Educational Progression
1. **Stages 1-6**: Basic commands (ls, cat, less, tr, grep)
2. **Stages 7-12**: Intermediate operations (pipes, chmod, ps)
3. **Stages 13-19**: Advanced combinations and integration

## Development Standards

### Shell Script Conventions
- Bash 4.0+ compatibility required
- POSIX compliance for maximum compatibility
- Error handling with descriptive messages
- Progress logging to stderr, results to stdout

### Educational Design Principles  
- Scaffolded learning: each stage builds on previous
- Clear instructions with execution examples
- Immediate feedback through flag discovery
- Anti-frustration: hints before advanced challenges

### Security Requirements
- Hash encryption for stages 3+ to prevent grep shortcuts
- Execution validation: flags only discoverable through proper commands
- File permissions require specific command sequences
- Session isolation prevents cross-contamination

## Recent Changes (v1.1 Requirements)
- Added beginner-friendly stages 2 and 4 for gentler progression
- Enhanced README.md documentation with detailed examples  
- Implemented strict grading with hash validation
- Reorganized stage difficulty curve based on cognitive load
- Added ROT13 explanations and cipher examples

## Implementation Status
- ✅ Specification complete (001-v1-0-mv branch)
- ✅ Research phase: pedagogy and security analysis
- ✅ Design phase: data model and contracts defined
- 🔄 Currently: Planning implementation tasks
- ⏳ Next: Generate specific implementation tasks

## Testing Strategy
- Validation scenarios for each stage's flag discovery
- Setup script testing across different environments  
- Grading system accuracy verification
- Student workflow integration testing

## File Locations
- Specifications: `/specs/001-v1-0-mv/`
- Templates: `/templates/`
- Generated labs: `/labs/` (after setup)
- Source scripts: `/scripts/` (to be implemented)