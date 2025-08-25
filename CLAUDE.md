# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Purpose

This is a template collection for [Claude Wizard](https://github.com/moinsen-dev/claude-wizard) - a CLI tool that bootstraps projects from templates. The repository contains bootstrap templates for various programming languages and frameworks that follow the **vibe-coding-templates** format.

## Architecture Overview

### Template Structure
- **Language Directories**: Each template lives in a directory named after the programming language (e.g., `python/`, `flutter_bloc_patrol/`, `javascript/`)
- **BOOTSTRAP.md**: Every template contains this required metadata file with template description, features, dependencies, and setup commands
- **Variable Substitution**: Templates use `{{variable}}` syntax for dynamic content replacement (e.g., `{{project-name}}`, `{{ProjectName}}`, `{{author}}`)

### Key Components
- **BOOTSTRAP_TEMPLATE_GUIDE.md**: Comprehensive guide for creating new templates
- **examples/**: Template examples and patterns for reference
- Individual template directories with complete project structures

## Available Templates

- **Python**: Clean project with uv, pytest, ruff, mypy
- **Flutter (flutter_bloc_patrol/)**: Complete Flutter app with Bloc architecture, DDD, Patrol testing
- **JavaScript**: Modern Node.js Express application with testing

## Template Development Commands

### Testing Templates Locally
```bash
# Test template discovery
npx claude-wizard bootstrap --list-templates

# Test template with dry run
npx claude-wizard bootstrap -t template-name --dry-run
```

### Template Validation
```bash
# Flutter template validation
cd flutter_bloc_patrol/
flutter pub get
flutter analyze
flutter test

# Python template validation  
cd python/
uv init test-project
cd test-project
uv add --dev pytest ruff mypy
uv run pytest

# JavaScript template validation
cd javascript/
npm install
npm run lint
npm test
```

## Template Creation Guidelines

When creating new templates:
1. Follow the structure outlined in BOOTSTRAP_TEMPLATE_GUIDE.md
2. Include proper BOOTSTRAP.md with title, description, features, dependencies, and setup commands
3. Use variable substitution appropriately (`{{project-name}}`, `{{ProjectName}}`, etc.)
4. Test template generation and setup commands thoroughly
5. Include comprehensive testing setup and examples
6. Follow language-specific best practices and modern tooling

## Variable Substitution Patterns

- `{{project-name}}`: "My Awesome App"
- `{{project_name}}`: "my_awesome_app"  
- `{{projectName}}`: "myAwesomeApp"
- `{{ProjectName}}`: "MyAwesomeApp"
- `{{project-name-kebab}}`: "my-awesome-app"
- `{{language}}`: "python"
- `{{Language}}`: "Python"
- `{{author}}`: System username
- `{{year}}`: Current year