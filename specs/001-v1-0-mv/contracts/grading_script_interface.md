# Grading Script Interface Contract

## Command: grade.sh

### Synopsis
```bash
grade.sh [STAGE_ID] [OPTIONS]
```

### Description
Validate flag submissions for Linux command learning lab stages. Provides exact match validation with support for hash-encrypted flags in advanced stages.

### Parameters

#### Positional Parameters
- `STAGE_ID` (optional): Specific stage to validate
  - Type: string
  - Pattern: `[0-9]{2}` (zero-padded two digits)
  - Examples: "01", "05", "19"
  - Default: validate all completed stages

#### Options
- `--help, -h`: Display usage information and exit
- `--stage STAGE_ID, -s STAGE_ID`: Validate specific stage (same as positional)
- `--all, -a`: Validate all stages regardless of completion status
- `--verbose, -v`: Show detailed validation results
- `--session-dir DIR`: Specify custom session directory (default: ./session)

### Exit Codes
- `0`: Success - All validations passed
- `1`: Error - One or more flag validations failed
- `2`: Error - Invalid arguments or missing session files
- `3`: Error - Grading script configuration error

### Input Requirements

#### Session File Structure
```
session/
├── 01.txt                   # Contains flag for stage 01
├── 02.txt                   # Contains flag for stage 02
├── ...                      # One file per completed stage
└── session.conf             # Session metadata (optional)
```

#### Flag File Format
Each stage file (`XX.txt`) must contain exactly one line with the flag:
```
FLAG{HIDDEN_LISTING_OK:2025hoge}
```

### Output Behavior

#### Success Output (stdout)
```bash
# Single stage validation
./grade.sh 01
✅ Stage 01: PASS

# All stages validation  
./grade.sh
✅ Stage 01: PASS
✅ Stage 02: PASS
❌ Stage 03: FAIL - Expected hash does not match
📝 Summary: 2/3 stages passed

Next: Complete stage 03 and run 'grade.sh 03'
```

#### Verbose Output (--verbose)
```bash
./grade.sh 01 --verbose
[INFO] Validating stage 01: ls_hidden
[INFO] Reading flag from session/01.txt
[INFO] Expected format: FLAG{HIDDEN_LISTING_OK:SESSION_ID}
[INFO] Submitted flag: FLAG{HIDDEN_LISTING_OK:2025hoge}
[INFO] Session ID validation: PASS
[INFO] Flag format validation: PASS
✅ Stage 01: PASS
```

#### Error Output (stderr)
```bash
[ERROR] Stage file session/01.txt not found
[ERROR] Invalid flag format in session/01.txt
[ERROR] Session ID mismatch in flag
[ERROR] Hash validation failed for stage 03
```

### Validation Logic

#### Stages 01-02 (Plain Text)
1. Read flag from `session/XX.txt`
2. Validate format: `FLAG{ACTION:SESSION_ID}`
3. Check session ID matches lab configuration
4. Verify action matches expected stage action

#### Stages 03+ (Hash Encrypted)
1. Read submitted flag from `session/XX.txt`
2. Validate flag format
3. Calculate MD5 hash of submitted flag (using md5 on macOS or md5sum on Linux)
4. Compare hash with expected hash stored in stage configuration
5. Verify session ID embedded in original flag

### Configuration Interface

#### Expected Hash Storage
For encrypted stages, expected hashes are stored in:
```bash
# In grade.sh or sourced configuration file
STAGE_03_HASH="a1b2c3d4e5f6789..."
STAGE_04_HASH="f6e5d4c3b2a1098..."
SESSION_ID="2025hoge"
```

#### Session Metadata
Optional `session/session.conf`:
```bash
SESSION_ID=2025hoge
START_TIME=1625097600
COMPLETED_STAGES=(01 02)
```

### Example Usage
```bash
# Validate specific stage
./grade.sh 01

# Validate all completed stages
./grade.sh

# Validate all stages with verbose output
./grade.sh --all --verbose

# Custom session directory
./grade.sh --session-dir ../student_work/session
```

### Integration with Learning Flow
1. Student discovers flag through command execution
2. Student saves flag to `session/XX.txt`
3. Student runs `./grade.sh XX` to validate
4. If validation passes, student proceeds to next stage
5. If validation fails, student reviews stage instructions and retries