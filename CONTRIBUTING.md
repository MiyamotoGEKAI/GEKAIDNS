# GEKAI DNS Optimizer - Contributing Guidelines

Thank you for your interest in contributing to GEKAI DNS Optimizer! This document provides guidelines and instructions for contributors.

## Table of Contents

- [Getting Started](#getting-started)
- [Code of Conduct](#code-of-conduct)
- [How to Contribute](#how-to-contribute)
- [Development Guidelines](#development-guidelines)
- [Testing Guidelines](#testing-guidelines)
- [Documentation Guidelines](#documentation-guidelines)
- [Pull Request Process](#pull-request-process)
- [Issue Reporting](#issue-reporting)

## Getting Started

### Prerequisites

- Windows operating system (7/8/10/11)
- Basic knowledge of batch scripting or PowerShell
- Git installed
- GitHub account

### Setting Up Development Environment

1. **Fork the Repository**
   ```bash
   # Fork the repository on GitHub
   # Clone your fork locally
   git clone https://github.com/YOUR_USERNAME/GEKAI-DNS-Optimizer.git
   cd GEKAI-DNS-Optimizer
   ```

2. **Set Upstream Remote**
   ```bash
   git remote add upstream https://github.com/GEKAI/GEKAI-DNS-Optimizer.git
   ```

3. **Create a New Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Code of Conduct

### Our Pledge

We as members, contributors, and leaders pledge to make participation in our community a harassment-free experience for everyone, regardless of age, body size, visible or invisible disability, ethnicity, sex characteristics, gender identity and expression, level of experience, education, socio-economic status, nationality, personal appearance, race, religion, or sexual identity and orientation.

### Our Standards

Examples of behavior that contributes to creating a positive environment include:

- Using welcoming and inclusive language
- Being respectful of differing viewpoints and experiences
- Gracefully accepting constructive criticism
- Focusing on what is best for the community
- Showing empathy towards other community members

Examples of unacceptable behavior include:

- The use of sexualized language or imagery and unwelcome sexual attention or advances
- Trolling, insulting/derogatory comments, and personal or political attacks
- Public or private harassment
- Publishing others' private information, such as a physical or electronic address, without explicit permission
- Other conduct which could reasonably be considered inappropriate in a professional setting

## How to Contribute

### 1. Reporting Bugs

Before creating bug reports, please check the existing issues as you might find that the problem has already been reported. When creating a bug report, please include the following information:

- **Bug Description**: A clear and concise description of the bug
- **Steps to Reproduce**: Steps to reproduce the behavior
- **Expected Behavior**: What you expected to happen
- **Actual Behavior**: What actually happened
- **Environment**: Windows version, architecture (32/64-bit)
- **Screenshots**: If applicable, add screenshots to help explain your problem
- **Additional Context**: Any other context about the problem

### 2. Suggesting Features

We welcome feature suggestions! When suggesting a feature, please:

- **Use a clear title**: Make it easy to understand what you're suggesting
- **Provide a detailed description**: Explain the feature and why it would be useful
- **Describe the use case**: How would this feature help users?
- **Consider alternatives**: Are there other ways to achieve the same goal?

### 3. Code Contributions

#### Small Changes
For small changes (typos, minor fixes), you can directly create a pull request.

#### Significant Changes
For significant changes, please open an issue first to discuss the change you want to make. This helps ensure that your change aligns with the project's goals and avoids duplication of effort.

## Development Guidelines

### Batch Script Guidelines

#### Naming Conventions
- Use uppercase for variable names: `SET VARIABLE_NAME=value`
- Use descriptive names: `SET BEST_DNS=1.1.1.1`
- Use consistent naming throughout the script

#### Code Structure
```batch
@echo off
:: GEKAI DNS Optimizer - Feature Description
:: Brief description of what this script does

:: Enable delayed expansion
setlocal enabledelayedexpansion

:: Configuration variables
set CONFIG_VAR=value

:: Main functions
:MAIN_FUNCTION
    echo [+] Processing...
    goto :EOF

:ERROR_HANDLER
    echo [!] Error occurred
    goto :EOF

:: Main execution
call :MAIN_FUNCTION
if %errorlevel% neq 0 call :ERROR_HANDLER
```

#### Error Handling
- Always check error levels: `if %errorlevel% neq 0`
- Provide meaningful error messages
- Include error recovery mechanisms when possible

#### Comments
- Use `::` for comments (preferred over `REM`)
- Comment complex logic
- Explain the purpose of functions and sections

### PowerShell Guidelines

#### Naming Conventions
- Use PascalCase for functions: `function Test-DNSConnection`
- Use camelCase for variables: `$dnsServer = "1.1.1.1"`
- Use meaningful and descriptive names

#### Code Structure
```powershell
<#
.SYNOPSIS
    Brief description of the function

.DESCRIPTION
    Detailed description of what the function does

.PARAMETER ParameterName
    Description of the parameter

.EXAMPLE
    Example of how to use the function
#>
function Get-BestDNSServer {
    [CmdletBinding()]
    param(
        [string[]]$Servers
    )
    
    begin {
        # Initialization code
    }
    
    process {
        # Main logic
    }
    
    end {
        # Cleanup and return
    }
}
```

#### Error Handling
- Use try-catch blocks for error handling
- Provide meaningful error messages
- Use Write-Error for errors, Write-Warning for warnings

#### Comments
- Use comment-based help for functions
- Comment complex logic
- Explain the purpose of code sections

## Testing Guidelines

### Testing Environment
- Test on multiple Windows versions (7, 8, 10, 11)
- Test both 32-bit and 64-bit architectures
- Test with different network configurations (Ethernet, Wi-Fi)
- Test with and without administrator privileges

### Test Cases
#### Positive Test Cases
- Normal operation with admin privileges
- All DNS servers reachable
- Multiple network interfaces available

#### Negative Test Cases
- No administrator privileges
- No internet connection
- DNS servers unreachable
- Network interface not found

#### Edge Cases
- Multiple network interfaces
- VPN connections active
- Different language versions of Windows

### Testing Checklist
- [ ] Script runs without errors
- [ ] DNS settings are correctly applied
- [ ] Original settings are restored on exit
- [ ] Error messages are clear and helpful
- [ ] Script works on target Windows versions
- [ ] Script handles edge cases gracefully

## Documentation Guidelines

### README Updates
- Update version numbers
- Add new features to the feature list
- Update installation instructions if needed
- Add new screenshots if UI changes

### Inline Documentation
- Document all functions with comment-based help (PowerShell)
- Add comments explaining complex logic
- Include examples in function documentation

### User Documentation
- Write clear, step-by-step instructions
- Include screenshots where helpful
- Provide troubleshooting information
- Keep language simple and accessible

## Pull Request Process

### 1. Before Submitting
- Ensure your code follows the style guidelines
- Test your changes thoroughly
- Update documentation if needed
- Check that all tests pass

### 2. Creating the Pull Request
1. **Update Your Fork**
   ```bash
   git fetch upstream
   git rebase upstream/main
   ```

2. **Commit Your Changes**
   ```bash
   git add .
   git commit -m "feat: add new feature description"
   ```

3. **Push to Your Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

4. **Create Pull Request**
   - Go to your repository on GitHub
   - Click "New Pull Request"
   - Select your branch and target `main`
   - Fill in the PR template
   - Submit the PR

### 3. Pull Request Template

```markdown
## Changes Made
- [ ] Bug fix
- [ ] New feature
- [ ] Documentation update
- [ ] Other: _______

## Description
Brief description of changes made.

## Testing
- [ ] Tested on Windows 10
- [ ] Tested on Windows 11
- [ ] Tested with admin privileges
- [ ] Tested without admin privileges
- [ ] Edge cases tested

## Checklist
- [ ] Code follows style guidelines
- [ ] Documentation updated
- [ ] Tests pass
- [ ] No breaking changes
- [ ] Ready for review

## Additional Notes
Any additional information for reviewers.
```

### 4. Review Process
- All PRs must be reviewed by at least one maintainer
- Automated tests must pass
- Code must follow style guidelines
- Documentation must be updated if needed
- PRs may require changes before merging

## Issue Reporting

### Bug Report Template

```markdown
## Bug Description
A clear and concise description of the bug.

## Steps to Reproduce
1. Go to '...'
2. Click on '....'
3. Scroll down to '....'
4. See error

## Expected Behavior
A clear and concise description of what you expected to happen.

## Actual Behavior
A clear and concise description of what actually happened.

## Screenshots
If applicable, add screenshots to help explain your problem.

## Environment
- OS: [e.g. Windows 10 21H2]
- Architecture: [e.g. 64-bit]
- Script Version: [e.g. 2.0]
- Network: [e.g. Wi-Fi/Ethernet]

## Additional Context
Add any other context about the problem here.

## Logs
If applicable, add error logs or console output.
```

### Feature Request Template

```markdown
## Feature Description
A clear and concise description of the feature you'd like to see.

## Problem Statement
What problem would this feature solve? Why is it needed?

## Proposed Solution
How do you envision this feature working?

## Alternatives Considered
Are there other ways to solve this problem?

## Additional Context
Add any other context or screenshots about the feature request here.
```

## Recognition

Contributors will be recognized in:
- The contributors section of the README
- Release notes for their contributions
- The project's commit history

Thank you for helping improve GEKAI DNS Optimizer! 🚀