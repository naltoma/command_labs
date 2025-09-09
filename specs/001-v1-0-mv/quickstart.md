# Quickstart: Linux Command Learning Labs

## 🚀 Quick Setup (5 minutes)

### Prerequisites
- Linux/Unix environment with bash 4.0+
- Basic command line access
- ~50MB free disk space

### Step 1: Initialize Lab Environment
```bash
# Clone or download the setup script
# Replace "your_session_id" with a unique identifier
bash setup_linux_labs.sh your_session_id

# Expected output:
# Lab environment initialized successfully!
# Session ID: your_session_id
# Lab directory: ./labs/
```

### Step 2: Enter Lab Environment
```bash
cd labs
mkdir session
ls -la
# You should see: README.md, grade.sh, and numbered stage directories
```

### Step 3: Start First Challenge
```bash
cd 01_ls_hidden
cat README.md
# Read the instructions, then discover the hidden flag
```

### Step 4: Complete Your First Stage
```bash
# After discovering the flag (e.g., FLAG{HIDDEN_LISTING_OK:your_session_id})
cd ../session
echo "FLAG{HIDDEN_LISTING_OK:your_session_id}" > 01.txt

# Validate your flag
cd ..
bash grade.sh 01
# Expected: ✅ Stage 01: PASS
```

## 🎯 Learning Workflow

### Stage Progression Pattern
1. **Enter Stage Directory**: `cd XX_stage_name/`
2. **Read Instructions**: `cat README.md`
3. **Execute Commands**: Follow hints to discover flag
4. **Save Flag**: `echo "FLAG{...}" > ../session/XX.txt`
5. **Validate**: `cd .. && bash grade.sh XX`
6. **Next Stage**: Proceed to next numbered directory

### Example Complete Flow
```bash
# Stage 1: Hidden files discovery
cd 01_ls_hidden
cat README.md          # Learn about ls -a command
ls -a                  # Discover hidden files
cat .hidden_flag       # Find the flag
cd ../session
echo "FLAG{HIDDEN_LISTING_OK:your_session_id}" > 01.txt
cd ..
bash grade.sh 01       # Validate completion
# ✅ Stage 01: PASS

# Stage 2: Text file viewing
cd 02_simple_less
cat README.md          # Learn about less command
less content.txt       # View content (press 'q' to exit)
# Flag appears at top of file
cd ../session  
echo "FLAG{SIMPLE_VIEW_OK:your_session_id}" > 02.txt
cd ..
bash grade.sh 02       # Validate completion
# ✅ Stage 02: PASS
```

## 📚 Stage Overview

### Beginner Stages (1-6)
- **01_ls_hidden**: Discover hidden files with `ls -a`
- **02_simple_less**: View text content with `less/head`
- **03_complex_less**: Navigate large files effectively
- **04_tr_convert**: Basic text transformation
- **05_tr_rot13**: Decode ROT13 cipher
- **06_grep_basics**: Search within files

### Intermediate Stages (7-12)
- **07_grep_recursive**: Search directory trees
- **08_pipes_simple**: Basic pipe operations
- **09_redirects_basic**: Output redirection
- **10_chmod_basics**: File permissions
- **11_ps_processes**: Process management
- **12_sort_basics**: Data sorting

### Advanced Stages (13-19)
- **13_complex_pipes**: Multi-command pipelines
- **14_find_exec**: File finding with execution
- **15_advanced_grep**: Pattern matching mastery
- **16_system_integration**: Multiple command integration
- **17_advanced_permissions**: Complex permission scenarios
- **18_data_processing**: Advanced text processing
- **19_final_challenge**: Integration of all skills

## 🔒 Security Features

### Anti-Cheating Measures (Stages 3+)
```bash
# These stages use encrypted flags
# You cannot simply grep for FLAG{ in files
# You must execute the proper commands to reveal flags

# Example - this WON'T work for stage 3+:
grep -r "FLAG" 03_complex_less/
# Output: Binary hash data, not readable flags

# This WILL work:
cd 03_complex_less
# Follow README.md instructions to properly discover flag
```

## 🏆 Progress Tracking

### Check Your Progress
```bash
# From labs directory
bash grade.sh          # Validate all completed stages
bash grade.sh --all    # See status of all stages
bash grade.sh --verbose # Detailed validation information
```

### Session Files
Your progress is saved in `session/` directory:
```
session/
├── 01.txt              # Your stage 1 flag
├── 02.txt              # Your stage 2 flag
├── ...                 # Additional completed stages
└── session.conf        # Session metadata (optional)
```

## 🛟 Troubleshooting

### Common Issues

#### "Stage file not found"
```bash
# Make sure you saved the flag correctly:
cd session
ls -la                  # Check if XX.txt files exist
cat 01.txt              # Verify flag format
```

#### "Flag validation failed"
```bash
# Check flag format - must be exact:
# Correct:   FLAG{HIDDEN_LISTING_OK:your_session_id}
# Incorrect: Flag{HIDDEN_LISTING_OK:your_session_id}
# Incorrect: FLAG{HIDDEN_LISTING_OK: your_session_id}
```

#### "Permission denied on grade.sh"
```bash
chmod +x grade.sh       # Make grading script executable
```

### Getting Help
- Each stage has detailed `README.md` with hints
- Use `--help` flag on scripts: `bash grade.sh --help`
- Check example commands in stage instructions
- Start with verbose validation: `bash grade.sh XX --verbose`

## 🎓 Learning Tips

1. **Read carefully**: Every README.md contains essential information
2. **Start simple**: Master basic commands before trying combinations  
3. **Practice examples**: Try the example commands shown in instructions
4. **Save frequently**: Save flags immediately after discovery
5. **Validate often**: Use grade.sh to confirm your progress
6. **Don't skip stages**: Each builds on previous knowledge

## ⏱️ Expected Time Investment
- **Stages 1-6**: 5-10 minutes each (total: 30-60 minutes)
- **Stages 7-12**: 10-15 minutes each (total: 60-90 minutes)  
- **Stages 13-19**: 15-25 minutes each (total: 105-175 minutes)
- **Complete lab**: 3-5 hours for thorough learning

Ready to start? `cd 01_ls_hidden && cat README.md`