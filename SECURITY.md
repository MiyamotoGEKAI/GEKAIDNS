# Security Policy

## Supported Versions

| Version | Supported | Security Updates |
|---------|-----------|------------------|
| 2.0.x   | ✅        | ✅               |
| 1.0.x   | ⚠️        | ✅               |
| < 1.0   | ❌        | ❌               |

**Note:** Version 1.0.x is currently supported but will reach end-of-life soon. We recommend upgrading to version 2.0.x for the latest security updates and features.

## Reporting a Vulnerability

We take security seriously and appreciate your efforts to responsibly disclose any vulnerabilities you may discover.

### How to Report

If you discover a security vulnerability, please send an email to **security@gekai.com**. All security vulnerabilities will be addressed promptly.

### What to Include

Please include the following information in your report:

1. **Description**: A detailed description of the vulnerability
2. **Steps to Reproduce**: Clear steps to reproduce the vulnerability
3. **Affected Versions**: Which versions are affected
4. **Impact**: The potential impact of the vulnerability
5. **Proof of Concept**: If possible, include a proof of concept
6. **Suggested Fix**: Any suggestions for fixing the vulnerability

### What to Expect

Once we receive your report, you can expect:

1. **Acknowledgment**: We will acknowledge receipt of your report within 48 hours
2. **Initial Assessment**: We will assess the vulnerability within 5 business days
3. **Resolution**: We will work on a fix and provide an estimated timeline
4. **Coordination**: We may need to coordinate with you to validate the fix
5. **Credit**: With your permission, we will credit you in the security advisory

### Security Update Process

1. **Vulnerability Assessment**: Our security team assesses the reported vulnerability
2. **Fix Development**: Developers create a patch for the vulnerability
3. **Testing**: The fix is thoroughly tested
4. **Security Release**: A security update is released
5. **Public Disclosure**: After the fix is deployed, we may publicly disclose the vulnerability (with your permission)

## Security Best Practices

### For Users

1. **Download from Official Sources**: Always download GEKAI DNS Optimizer from the official GitHub repository
2. **Verify Integrity**: Check file hashes when available
3. **Run as Administrator**: Only run the script when necessary and with administrator privileges
4. **Review Source Code**: Review the source code before running if you have concerns
5. **Keep Updated**: Use the latest version for the most recent security patches

### For Developers

1. **Input Validation**: Always validate user input and system commands
2. **Least Privilege**: Run with minimum necessary privileges
3. **Error Handling**: Implement proper error handling to avoid information disclosure
4. **Code Review**: All code changes must undergo security review
5. **Dependencies**: Keep all dependencies up to date

## Security Features

### Built-in Security

- **No Data Collection**: The script does not collect or transmit any personal data
- **Temporary Changes**: All DNS changes are temporary and revert on system restart
- **Source Code Available**: Full source code is available for review
- **No Network Services**: The script does not open any network ports or services
- **Minimal Dependencies**: Uses only built-in Windows commands

### Risk Mitigation

- **Administrator Requirements**: Requires administrator privileges to modify system settings
- **Reversible Changes**: All changes can be easily reversed
- **Limited Scope**: Only modifies DNS settings, no other system changes
- **Clear Logging**: Provides clear feedback about all actions performed

## Known Security Considerations

### Current Limitations

1. **Administrator Privileges**: The script requires administrator privileges to modify DNS settings
2. **System Configuration**: Modifies system network configuration
3. **Temporary Files**: May create temporary files in system directories
4. **Command Execution**: Executes system commands (netsh, ipconfig)

### Mitigation Strategies

1. **User Confirmation**: Requires user confirmation before making changes
2. **Reversible Actions**: All actions can be easily reversed
3. **Clear Warnings**: Provides clear warnings about system changes
4. **Source Transparency**: Full source code available for review

## Responsible Disclosure Policy

We follow a responsible disclosure policy for security vulnerabilities:

1. **Private Reporting**: Report vulnerabilities privately to security@gekai.com
2. **No Public Disclosure**: Do not disclose vulnerabilities publicly until fixed
3. **Reasonable Timeline**: We will fix vulnerabilities in a reasonable timeframe
4. **Credit**: With your permission, we will credit you for discovering the vulnerability
5. **Legal Protection**: We will not take legal action against researchers who follow this policy

## Contact Information

### Security Team
- **Email**: security@gekai.com
- **PGP Key**: Available upon request
- **Response Time**: Within 48 hours

### General Inquiries
- **Email**: dev@gekai.com
- **GitHub Issues**: For non-security related issues

## Security Updates

### How to Stay Updated

1. **Watch the Repository**: Click "Watch" on GitHub to receive notifications
2. **Subscribe to Releases**: Subscribe to release notifications
3. **Check Regularly**: Periodically check for updates in the repository

### Update Process

1. **Download Latest Version**: Get the latest version from the releases page
2. **Review Changelog**: Check the changelog for security updates
3. **Replace Old Files**: Replace old script files with new ones
4. **Test**: Test the new version in your environment

## Security Audits

### Past Audits

- **Initial Security Review**: Version 1.0.0 (January 2024)
- **Comprehensive Audit**: Version 2.0.0 (January 2024)

### Future Audits

We plan to conduct regular security audits:
- **Annual Full Audit**: Comprehensive security assessment
- **Version Audits**: Security review before major releases
- **Vulnerability Scans**: Regular automated vulnerability scanning

## Third-Party Dependencies

### Current Dependencies

- **Windows Built-in Commands**: netsh, ipconfig, ping, nslookup
- **PowerShell**: For PowerShell version (Windows built-in)
- **No External Dependencies**: No third-party libraries or executables

### Dependency Security

- **Built-in Commands**: All dependencies are part of Windows OS
- **No Downloads**: The script does not download any external files
- **No Internet Connection**: Works offline after initial download

## Incident Response

### Incident Categories

1. **Critical**: Remote code execution, privilege escalation
2. **High**: Data exposure, system compromise
3. **Medium**: Information disclosure, denial of service
4. **Low**: Minor security issues, best practice violations

### Response Timeline

- **Critical**: Within 24 hours
- **High**: Within 48 hours
- **Medium**: Within 5 business days
- **Low**: Within 10 business days

### Communication

- **Public Disclosure**: After fix is deployed
- **User Notification**: Through GitHub releases and announcements
- **Detailed Advisory**: Available in the repository

---

Thank you for helping keep GEKAI DNS Optimizer secure! 🛡️