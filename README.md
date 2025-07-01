# 🚀 Dewwow Open Solutions

[![License: Unlicense](https://img.shields.io/badge/license-Unlicense-blue.svg)](http://unlicense.org/)
[![Salesforce API Version](https://img.shields.io/badge/Salesforce%20API-v60.0-blue.svg)](https://developer.salesforce.com/)
[![CumulusCI](https://img.shields.io/badge/CumulusCI-Ready-green.svg)](https://cumulusci.readthedocs.io/)

> 🌟 **A powerful, open-source Salesforce solution designed to accelerate your development journey**

## 📋 Table of Contents

- [✨ Features](#-features)
- [🛠️ Prerequisites](#️-prerequisites)
- [🚀 Quick Start](#-quick-start)
- [📊 Project Structure](#-project-structure)
- [🧪 Testing](#-testing)
- [📦 Data Management](#-data-management)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)
- [🆘 Support](#-support)

## ✨ Features

🎯 **Core Capabilities:**
- 📱 **Salesforce DX Ready** - Modern development experience with source-driven development
- 🔄 **CumulusCI Integration** - Automated build, test, and deployment workflows
- 🤖 **Robot Framework Testing** - Comprehensive automated testing suite
- 📊 **Sample Data Sets** - Pre-configured Account and Contact data for quick setup
- 🌐 **Open Source** - Public domain license for maximum flexibility

## 🛠️ Prerequisites

Before you begin, ensure you have the following installed:

- **Salesforce CLI** (`sf` or `sfdx`) - [Install Guide](https://developer.salesforce.com/tools/sfdxcli)
- **CumulusCI** - [Installation Instructions](https://cumulusci.readthedocs.io/en/stable/install.html)
- **Python 3.8+** - Required for CumulusCI and Robot Framework
- **Git** - For version control

```bash
# Quick installation check
sf --version
cci version
python --version
```

## 🚀 Quick Start

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/your-org/dewwow-open-solutions.git
cd dewwow-open-solutions
```

### 2️⃣ Set Up Your Environment

```bash
# Initialize CumulusCI project
cci project init

# Create a scratch org for development
cci org scratch dev dev_org --days 30
```

### 3️⃣ Deploy to Your Org

```bash
# Deploy all metadata
cci flow run dev_org --org dev_org

# Or deploy specific components
sf project deploy start --target-org dev_org
```

### 4️⃣ Load Sample Data

```bash
# Load pre-configured sample data
cci task run generate_and_load_from_yaml --org dev_org
```

## 📊 Project Structure

```
dewwow-open-solutions/
├── 📁 force-app/           # Salesforce source code
│   └── main/default/       # Standard Salesforce components
├── 📁 datasets/            # Sample data configurations
│   └── mapping.yml         # Data mapping definitions
├── 📁 robot/               # Automated test suites
│   └── dewwow-open-solutions/
│       └── tests/          # Robot Framework tests
├── 📁 orgs/               # Org configuration files
├── 📄 cumulusci.yml       # CumulusCI project configuration
├── 📄 sfdx-project.json   # Salesforce DX project file
└── 📄 README.md           # You are here! 👋
```

## 🧪 Testing

This project includes comprehensive automated testing using Robot Framework.

### Run All Tests

```bash
# Execute the complete test suite
cci task run robot --org dev_org
```

### Generate Test Documentation

```bash
# Create HTML documentation for tests
cci task run robot_testdoc
```

### View Test Results

Test results are automatically generated in:
- `robot/dewwow-open-solutions/results/` - Test execution reports
- `robot/dewwow-open-solutions/doc/` - Test documentation

## 📦 Data Management

### Sample Data Sets

The project includes pre-configured data mappings for:

- **👥 Accounts** - Company records with billing/shipping addresses
- **👤 Contacts** - Individual contacts linked to accounts

### Custom Data Loading

```bash
# Load your own data using the mapping configuration
cci task run load_dataset --org dev_org --dataset path/to/your/data.yml
```

## 🤝 Contributing

We welcome contributions from the community! Here's how you can help:

### 🐛 Reporting Issues

Found a bug? [Open an issue](../../issues/new) with:
- Clear description of the problem
- Steps to reproduce
- Expected vs actual behavior
- Environment details

### 💡 Feature Requests

Have an idea? [Start a discussion](../../discussions) or [open a feature request](../../issues/new)!

### 🔧 Development Workflow

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### 📝 Pull Request Guidelines

- Use the provided PR template
- Ensure tests pass (`cci task run robot`)
- Update documentation if needed
- Keep changes focused and atomic

## 📄 License

This project is released into the **public domain** under the [Unlicense](LICENSE).

```
This is free and unencumbered software released into the public domain.
Anyone is free to copy, modify, publish, use, compile, sell, or distribute
this software for any purpose, commercial or non-commercial.
```

## 🆘 Support

### 📚 Resources

- [Salesforce Developer Documentation](https://developer.salesforce.com/docs)
- [CumulusCI Documentation](https://cumulusci.readthedocs.io/)
- [Robot Framework User Guide](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html)

### 💬 Community

- 🐛 **Issues**: [GitHub Issues](../../issues)
- 💡 **Discussions**: [GitHub Discussions](../../discussions)
- 📧 **Email**: [Contact Us](mailto:your-email@example.com)

---

<div align="center">

**⭐ Star this repo if you find it useful! ⭐**

Made with ❤️ by the Salesforce community

[🔝 Back to Top](#-dewwow-open-solutions)

</div>
