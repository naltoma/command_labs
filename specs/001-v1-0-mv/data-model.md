# Data Model: Linux Command Learning Lab System

## Core Entities

### Lab Environment
**Purpose**: Complete educational environment containing all challenge stages
**Attributes**:
- `session_id`: string - Unique identifier provided during setup (e.g., "2025hoge")
- `creation_timestamp`: datetime - When environment was initialized
- `total_stages`: integer - Number of challenge stages (19)
- `base_directory`: path - Root directory of lab environment (/labs)
- `grade_script_path`: path - Location of validation script

**Relationships**: Contains multiple Challenge Stages and one Student Session

### Challenge Stage  
**Purpose**: Individual learning module focused on specific Linux commands
**Attributes**:
- `stage_id`: string - Sequential identifier (01, 02, ..., 19)
- `stage_name`: string - Descriptive name (e.g., "ls_hidden", "tr_rot13")
- `command_focus`: string[] - Primary commands taught (e.g., ["ls", "-a"])
- `difficulty_level`: enum - BASIC | INTERMEDIATE | ADVANCED
- `flag_encrypted`: boolean - Whether flag uses hash encryption (stages 3+)
- `directory_path`: path - Stage-specific directory location
- `readme_content`: text - Educational instructions and hints
- `expected_flag`: string - Correct flag format with session_id embedded

**Validation Rules**:
- stage_id must be zero-padded 2-digit format
- flag_encrypted = true for stage_id >= "03"
- expected_flag must contain session_id for all stages
- command_focus cannot be empty

**State Transitions**: CREATED → ACCESSIBLE → COMPLETED

### Flag
**Purpose**: Proof of challenge completion discoverable through command execution
**Attributes**:
- `flag_id`: string - Unique identifier per stage
- `format`: string - Template format "FLAG{[ACTION]:[SESSION_ID]}"
- `content`: string - Full flag text (e.g., "FLAG{HIDDEN_LISTING_OK:2025hoge}")
- `hash_value`: string - MD5 hash for encrypted stages (stages 3+, using md5 on macOS or md5sum on Linux)
- `discovery_method`: string - Required command sequence for discovery
- `stage_reference`: string - Associated challenge stage ID

**Validation Rules**:
- format must follow "FLAG{[ACTION]:[SESSION_ID]}" pattern
- hash_value required when stage_reference >= "03"
- discovery_method must be executable command sequence
- content must be unique per session_id

### Student Session
**Purpose**: Progress tracking system for individual student or class session
**Attributes**:
- `session_identifier`: string - User-provided ID from setup command
- `start_time`: datetime - When session began
- `current_stage`: string - Last completed stage ID
- `completed_stages`: string[] - Array of completed stage IDs
- `flag_submissions`: object[] - Array of {stage_id, submitted_flag, timestamp, valid}
- `session_directory`: path - Location of session tracking files

**Relationships**: Belongs to one Lab Environment, tracks multiple Flag submissions

**State Transitions**: INITIALIZED → IN_PROGRESS → COMPLETED

### Grading System
**Purpose**: Validation mechanism ensuring correct flag discovery and preventing cheating
**Attributes**:
- `script_path`: path - Location of grading script
- `validation_rules`: object[] - Array of {stage_id, expected_flag, hash_check}
- `session_config`: object - Session-specific validation parameters
- `last_validation`: datetime - Timestamp of most recent grade check
- `validation_log`: string[] - History of validation attempts

**Methods**:
- `validate_flag(stage_id, submitted_flag)` → boolean
- `check_progression(session)` → boolean  
- `generate_report(session)` → object

## Data Relationships

```
Lab Environment (1) ──── contains ──── (19) Challenge Stage
Lab Environment (1) ──── manages ──── (1) Student Session  
Challenge Stage (1) ──── defines ──── (1) Flag
Student Session (1) ──── submits ──── (N) Flag
Grading System (1) ──── validates ──── (N) Flag
```

## File System Mapping

### Session Data Storage
```
labs/session/
├── session.conf           # Student Session entity data
├── progress.log           # Completion history  
├── 01.txt                 # Flag submission for stage 01
├── 02.txt                 # Flag submission for stage 02
└── ...                    # One file per stage
```

### Stage Data Storage
```
labs/[STAGE_ID]_[STAGE_NAME]/
├── README.md              # Challenge Stage instructions
├── .hidden_flag           # Flag entity (if simple discovery)
├── script.sh              # Executable content (if applicable)
├── data.txt               # Challenge data files
└── ...                    # Stage-specific content
```

### Configuration Storage
```
labs/
├── README.md              # Lab Environment instructions
├── grade.sh               # Grading System script
└── lab_config.sh          # Lab Environment metadata
```

## Validation Schema

### Flag Format Validation
```bash
# Pattern: FLAG{ACTION_DESCRIPTION:SESSION_ID}
# Examples:
# - FLAG{HIDDEN_LISTING_OK:2025hoge}
# - FLAG{TEXT_DECODED_ROT13:class2025}
# - FLAG{PERMISSION_CHANGED:student123}

validate_flag_format() {
    local flag="$1"
    local session_id="$2"
    
    # Must start with FLAG{
    [[ "$flag" =~ ^FLAG\{ ]] || return 1
    
    # Must end with }
    [[ "$flag" =~ \}$ ]] || return 1
    
    # Must contain session_id
    [[ "$flag" == *":$session_id"* ]] || return 1
    
    return 0
}
```

### Hash Validation (Stages 3+)
```bash
validate_encrypted_flag() {
    local stage_id="$1"
    local submitted_flag="$2"
    local expected_hash="$3"
    
    # Only for stages 03 and above
    [[ "$stage_id" -ge "03" ]] || return 1
    
    # Calculate hash of submitted flag (platform-specific)
    local submitted_hash
    if command -v md5 >/dev/null 2>&1; then
        # macOS
        submitted_hash=$(echo -n "$submitted_flag" | md5)
    else
        # Linux
        submitted_hash=$(echo -n "$submitted_flag" | md5sum | cut -d' ' -f1)
    fi
    
    # Compare with expected hash
    [[ "$submitted_hash" == "$expected_hash" ]]
}
```