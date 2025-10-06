# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Development Commands

### Essential Commands
```bash
# Development server (runs on localhost:5173)
npm run dev

# Production build
npm run build

# Linting
npm run lint

# Preview production build
npm run preview
```

### Version Management
```bash
# Bump version automatically
npm run version:bump

# Specific version increments
npm run version:major  # Breaking changes (x.0.0)
npm run version:minor  # New features (0.x.0)
npm run version:patch  # Bug fixes (0.0.x)

# Check current version
npm run version:info
```

### Deployment
```bash
# Deploy with automatic version bump
npm run deploy

# Deploy with specific version bump
npm run deploy:major
npm run deploy:minor
npm run deploy:patch
```

## Architecture Overview

### Core Services Architecture

The application uses a **service-based architecture** with clear separation of concerns:

1. **AI Service Layer** (`src/core/services/ai/`)
   - Central `AIService` class manages all AI provider interactions
   - Provider abstraction pattern with individual providers (OpenAI, Gemini, Anthropic, DeepSeek, Ollama, Browser AI)
   - Each provider implements a common interface for question generation and answer evaluation
   - Prompt registry system for managing prompts across languages and question types

2. **Multi-Provider AI System**
   - 6 providers supported: OpenAI, Google Gemini, Anthropic Claude, DeepSeek, Ollama (local), Browser AI
   - Provider configuration stored in local storage per provider
   - Dynamic model selection based on provider capabilities
   - Unified error handling and validation across providers

3. **Internationalization (i18n)** (`src/core/services/i18n/`)
   - Complete localization for English (en-US) and Portuguese (pt-BR)
   - Dynamic language switching with automatic prompt translation
   - Language-specific AI provider descriptions and setup instructions
   - Translations stored as TypeScript modules for type safety

4. **Storage Layer** (`src/core/services/storage/`)
   - LocalStorage-based persistence for all user data
   - Automatic corruption cleanup and data validation
   - Version control system for data migrations
   - No backend required - complete privacy

5. **Theme System** (`src/core/services/theme/`)
   - Multiple theme support with theme registry
   - CSS variable-based theming for easy customization
   - Persistent theme preferences

6. **Version Control** (`src/core/services/version/`)
   - Automatic version detection and migration
   - Data structure upgrades between versions
   - Version-specific initialization logic

### Component Structure

- **Pages** (`src/components/pages/`): Main application pages (Dashboard, StudyPage, SessionHistory, Settings)
- **Layout** (`src/components/layout/`): App-wide layout components
- **UI Components** (`src/components/ui/`): Reusable UI elements
- **Routing**: React Router v6 with typed routes

### Key Data Flows

1. **Question Generation Flow**:
   - User selects subject/context → StudyPage creates QuestionGenerationRequest
   - Request sent to AIService with provider settings
   - AIService selects appropriate prompt template based on language and type
   - Provider generates question with specific format requirements
   - Response parsed and validated before display

2. **Answer Evaluation Flow**:
   - User submits answer → AnswerEvaluationRequest created
   - AIService evaluates using same provider that generated the question
   - Evaluation includes correctness, explanation, and improvement tips
   - Results stored in session history with performance metrics

3. **Session Management**:
   - All session data stored in localStorage
   - Sessions include questions, answers, evaluations, and timestamps
   - Searchable and filterable history with performance analytics

### State Management Patterns

- React hooks for local component state
- Custom hooks for shared logic (`useLocalStorage`, `useTheme`, `useLanguage`)
- Service classes for business logic (singleton pattern)
- LocalStorage for persistence with automatic serialization

### Important Technical Decisions

1. **No Backend Architecture**: Complete client-side operation for maximum privacy
2. **Multi-Provider Abstraction**: Common interface allows easy addition of new AI providers
3. **TypeScript Throughout**: Full type safety with strict mode enabled
4. **Tailwind CSS**: Utility-first styling with custom design system
5. **Vite Build System**: Fast development and optimized production builds
6. **Service Worker Ready**: PWA capabilities for offline functionality (with local models)

### Adding New Features

When adding new AI providers:
1. Create provider class in `src/core/services/ai/providers/`
2. Implement the common provider interface
3. Add provider configuration to registry
4. Update translations for provider descriptions

When adding new languages:
1. Create translation file in `src/core/services/i18n/translations/`
2. Add language to Language type
3. Update language detector if needed
4. Ensure all UI strings use translation keys

When modifying question generation:
1. Update prompt templates in `promptRegistry.ts`
2. Ensure compatibility across all providers
3. Test with different languages
4. Validate response parsing