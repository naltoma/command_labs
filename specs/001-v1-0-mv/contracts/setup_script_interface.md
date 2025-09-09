# Setup Script Interface Contract

## Command: setup_linux_labs.sh

### Synopsis
```bash
setup_linux_labs.sh [SESSION_ID] [OPTIONS]
```

### Description
Initialize a complete Linux command learning laboratory environment with customized flags and progressive challenge stages.

### Parameters

#### Positional Parameters
- `SESSION_ID` (required): Unique identifier string to embed in all flags
  - Type: string
  - Pattern: `[a-zA-Z0-9_-]+`
  - Examples: "2025hoge", "class2025", "student123"
  - Used in flag format: `FLAG{ACTION:SESSION_ID}`

#### Options
- `--help, -h`: Display usage information and exit
- `--version, -v`: Display version information and exit
- `--quiet, -q`: Suppress progress output during setup
- `--force, -f`: Overwrite existing lab environment if present

### Exit Codes
- `0`: Success - Lab environment created successfully
- `1`: Error - Invalid arguments or parameters
- `2`: Error - Insufficient permissions or disk space
- `3`: Error - Lab directory already exists (use --force to overwrite)

### Output Behavior

#### Success Output (stdout)
```
Lab environment initialized successfully!
Session ID: [SESSION_ID]
Lab directory: ./labs/
Total stages: 19
Next steps:
1. cd labs
2. mkdir session
3. Read README.md for instructions
```

#### Progress Output (stderr, unless --quiet)
```
[INFO] Creating lab directory structure...
[INFO] Generating stage 01: ls_hidden
[INFO] Generating stage 02: simple_less
...
[INFO] Creating grading script...
[INFO] Setup complete in 3.2 seconds
```

#### Error Output (stderr)
```
[ERROR] Session ID cannot be empty
[ERROR] Lab directory ./labs already exists (use --force to overwrite)
[ERROR] Insufficient disk space (need 50MB, have 10MB)
```

### Generated File Structure
```
labs/
├── README.md                 # Game instructions and workflow
├── session/                  # Directory for student progress (empty)
├── grade.sh                  # Validation script
├── 01_ls_hidden/            # Basic ls -a command
│   ├── README.md
│   ├── .hidden_flag
│   └── normal_file.txt
├── 02_simple_less/          # Basic less/head command  
│   ├── README.md
│   └── content.txt
├── 03_complex_less/         # Advanced text viewing
│   ├── README.md
│   └── large_content.txt
...
└── 19_final_challenge/      # Integration challenge
    ├── README.md
    ├── puzzle_data/
    └── validation.sh
```

### Validation Requirements
- All stage directories must be created
- Each stage must have README.md with instructions
- All flags must contain provided SESSION_ID
- Grading script must be executable
- Main README.md must explain complete workflow
- Stages 01-02 use plain text flags
- Stages 03+ use hash-encrypted flags

### Example Usage
```bash
# Basic setup
./setup_linux_labs.sh 2025hoge

# Quiet setup with force overwrite
./setup_linux_labs.sh class2025 --quiet --force

# Display help
./setup_linux_labs.sh --help
```