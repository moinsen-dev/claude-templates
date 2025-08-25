# Claude Templates 🏗️

Template collection for [Claude Wizard](https://github.com/moinsen-dev/claude-wizard) - Bootstrap templates for various programming languages and frameworks.

## Available Templates

### Languages & Frameworks

- **🐍 Python** - Clean project structure with uv, pytest, ruff, and mypy
- **📱 Flutter** - Complete Flutter app with Bloc architecture, Domain-driven design, and Patrol testing
- **⚡ JavaScript** - Modern JavaScript project with testing framework

## Template Structure

Each template contains:
- `BOOTSTRAP.md` - Template metadata and instructions
- Complete project structure with example files
- Configuration files (package.json, pyproject.toml, etc.)
- Testing setup and examples
- Documentation and README templates

## Usage

Templates are automatically discovered and used by Claude Wizard:

```bash
# Install Claude Wizard
npm install -g claude-wizard

# Bootstrap a new project from template
claude-wizard bootstrap
```

## Contributing

We welcome contributions of new templates! Please see:
- [Template Creation Guide](./BOOTSTRAP_TEMPLATE_GUIDE.md) - How to create templates
- [Examples](./examples/) - Template examples and patterns

### Template Requirements

- Must include `BOOTSTRAP.md` with proper metadata
- Should follow the variable substitution patterns ({{project-name}}, {{ProjectName}}, etc.)
- Include comprehensive README and setup instructions
- Provide working examples and tests

## Repository Structure

```
claude-templates/
├── python/                 # Python template
│   ├── BOOTSTRAP.md        # Template metadata
│   ├── pyproject.toml      # Python project config
│   └── ...
├── flutter_bloc_patrol/    # Flutter template with Bloc + Patrol
│   ├── BOOTSTRAP.md        # Template metadata
│   ├── pubspec.yaml        # Flutter dependencies
│   └── ...
├── javascript/             # JavaScript template
│   ├── BOOTSTRAP.md        # Template metadata
│   ├── package.json        # NPM config
│   └── ...
├── examples/               # Template examples
└── BOOTSTRAP_TEMPLATE_GUIDE.md  # Template creation guide
```

## Integration

This repository is designed to work with:
- [Claude Wizard](https://github.com/moinsen-dev/claude-wizard) - Main CLI tool
- [Claude Code](https://claude.ai/code) - AI-powered development environment

## License

MIT License - see the main [Claude Wizard repository](https://github.com/moinsen-dev/claude-wizard) for details.