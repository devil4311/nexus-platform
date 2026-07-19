# Contributing to Nexus Platform

Thank you for your interest in contributing to Nexus Platform! This document provides guidelines and instructions for contributing.

## 📋 Code of Conduct

We are committed to providing a welcoming and inspiring community for all. Please read and adhere to our Code of Conduct:

- Be respectful and inclusive
- Welcome newcomers and help them get started
- Focus on constructive criticism
- Report harassment to maintainers

## 🚀 Getting Started

### Prerequisites
- Git
- Python 3.11+
- Node.js 20+
- Docker & Docker Compose
- Familiarity with Git workflow

### Fork & Clone

1. Fork the repository on GitHub
2. Clone your fork:
   ```bash
   git clone https://github.com/YOUR_USERNAME/nexus-platform.git
   cd nexus-platform
   ```
3. Add upstream remote:
   ```bash
   git remote add upstream https://github.com/devil4311/nexus-platform.git
   ```

### Setting Up Development Environment

```bash
# Create feature branch
git checkout -b feature/your-feature-name

# Copy environment files
cp .env.example .env
cp backend/.env.example backend/.env

# Install dependencies
cd backend
python -m venv venv
source venv/bin/activate
pip install -r requirements-dev.txt

cd ../frontend
npm install
```

## 🔄 Development Workflow

### 1. Create Feature Branch

```bash
git checkout -b feature/feature-name
# or
git checkout -b fix/bug-name
# or
git checkout -b docs/documentation-update
```

Branch naming convention:
- `feature/` - New features
- `fix/` - Bug fixes
- `docs/` - Documentation updates
- `refactor/` - Code refactoring
- `test/` - Test additions
- `chore/` - Maintenance tasks

### 2. Make Changes

- Keep changes focused and atomic
- Follow the coding standards (see below)
- Write clear, descriptive commit messages
- Update tests as needed
- Update documentation if applicable

### 3. Commit & Push

```bash
# Stage changes
git add .

# Commit with descriptive message
git commit -m "feat: add new feature"
# or
git commit -m "fix: resolve issue with XYZ"

# Push to your fork
git push origin feature/your-feature-name
```

Commit message format:
```
<type>(<scope>): <subject>

<body>

<footer>
```

Types:
- `feat` - New feature
- `fix` - Bug fix
- `docs` - Documentation
- `style` - Code style (formatting, missing semicolons, etc.)
- `refactor` - Code refactoring
- `perf` - Performance improvement
- `test` - Adding tests
- `chore` - Maintenance

### 4. Create Pull Request

1. Push your branch to your fork
2. Go to https://github.com/devil4311/nexus-platform/compare
3. Select your branch
4. Fill in the PR template:
   - Clear description of changes
   - Related issues
   - Testing performed
   - Screenshots (if applicable)
   - Breaking changes (if any)

### 5. Code Review

- Address feedback from reviewers
- Re-request review after making changes
- Be respectful and constructive

### 6. Merge

- Ensure all CI checks pass
- Squash commits if requested
- Merge to main branch

## 📝 Coding Standards

### Python (Backend)

```python
# Follow PEP 8 and PEP 257
# Use type hints
# Use docstrings for all public functions/classes

def get_user_by_id(user_id: int) -> Optional[User]:
    """Retrieve a user by their ID.
    
    Args:
        user_id: The unique identifier of the user.
    
    Returns:
        The User object if found, None otherwise.
    """
    return db.session.query(User).filter(User.id == user_id).first()
```

Tools:
- Black for code formatting
- isort for import sorting
- Ruff for linting
- mypy for type checking
- pytest for testing

### TypeScript/JavaScript (Frontend)

```typescript
// Follow ESLint configuration
// Use Prettier for formatting
// Use TypeScript strict mode
// Functional components with hooks

interface Props {
  userId: number;
  onLoad?: (user: User) => void;
}

const UserProfile: React.FC<Props> = ({ userId, onLoad }) => {
  const [user, setUser] = useState<User | null>(null);
  
  useEffect(() => {
    const fetchUser = async () => {
      const response = await fetch(`/api/users/${userId}`);
      const data = await response.json();
      setUser(data);
      onLoad?.(data);
    };
    
    fetchUser();
  }, [userId, onLoad]);
  
  return <div>{user?.name}</div>;
};
```

Tools:
- ESLint for linting
- Prettier for formatting
- TypeScript for type checking
- Jest for testing
- Cypress for E2E testing

### Dart (Mobile)

```dart
// Follow Dart Style Guide
// Use meaningful variable names
// Add documentation comments

/// Fetches a user by their ID.
///
/// Throws [HttpException] if the request fails.
Future<User> getUserById(int userId) async {
  final response = await http.get(
    Uri.parse('$baseUrl/users/$userId'),
  );
  
  if (response.statusCode == 200) {
    return User.fromJson(jsonDecode(response.body));
  } else {
    throw HttpException('Failed to load user');
  }
}
```

Tools:
- `dart format` for formatting
- `dart analyze` for linting
- `flutter test` for testing

## 🧪 Testing

### Backend Tests

```bash
cd backend

# Run all tests
pytest

# Run with coverage
pytest --cov=app --cov-report=html

# Run specific test file
pytest tests/test_users.py

# Run specific test
pytest tests/test_users.py::test_get_user_by_id
```

### Frontend Tests

```bash
cd frontend

# Run all tests
npm test

# Run with coverage
npm run test:coverage

# Run in watch mode
npm test -- --watch

# E2E tests
npm run test:e2e
```

### Mobile Tests

```bash
cd mobile

# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

## 📚 Documentation

- Update README.md if adding new features
- Add docstrings to all public functions
- Update API documentation in OpenAPI/Swagger
- Add comments for complex logic
- Update CHANGELOG.md with significant changes

## 🔍 Code Review Process

### For Reviewers
- Check code quality and adherence to standards
- Verify tests are included and passing
- Ensure documentation is updated
- Look for potential security issues
- Verify performance implications

### For Authors
- Respond to all feedback
- Make requested changes in new commits
- Re-request review after changes
- Keep discussions professional

## 🐛 Bug Reports

If you find a bug, please create an issue on GitHub:

1. Go to [Issues](https://github.com/devil4311/nexus-platform/issues)
2. Click "New Issue"
3. Fill in:
   - Clear title
   - Reproduction steps
   - Expected behavior
   - Actual behavior
   - System information (OS, version, etc.)
   - Screenshots/logs if applicable

## 💡 Feature Requests

1. Go to [Discussions](https://github.com/devil4311/nexus-platform/discussions)
2. Start a new discussion
3. Describe the feature and use case
4. Discuss with community

## ✨ Pull Request Template

```markdown
## Description
Brief description of what this PR does.

## Related Issues
Closes #123

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
Describe how to test these changes:
1. Step 1
2. Step 2
3. ...

## Checklist
- [ ] Code follows style guidelines
- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] No breaking changes (or documented)
- [ ] Passes all checks

## Screenshots (if applicable)
Add screenshots for UI changes.
```

## 🚢 Release Process

Maintainers will handle releases following [Semantic Versioning](https://semver.org/):

1. Update CHANGELOG.md
2. Update version numbers
3. Create release on GitHub
4. Build and deploy

## 📞 Questions?

- 📧 Email: dev@nexus-platform.com
- 💬 Discord: [Join our server](https://discord.gg/nexus)
- 💭 GitHub Discussions: [Start a discussion](https://github.com/devil4311/nexus-platform/discussions)

## 🎉 Thank You!

Thank you for contributing to Nexus Platform! Your efforts help make this project better.
