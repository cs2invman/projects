# Projects - Project Context

## Overview
Projects is a simple Project and Task Management System to keep track of projects around the home.

**Current Status:** Frontend mockup for development team handoff

## Tech Stack
- **Framework:** Symfony 7.4 (PHP 8.4)
- **Frontend:** Tailwind CSS v3.4 + Alpine.js v3.15
- **Server:** Nginx + PHP-FPM (Docker)
- **Database:** MariaDB 11 (dev environment)
- **Build:** npm scripts running through Docker

## Design System

### Colors
- **Primary Red:** `#DC2626` (scout-red) - Buttons, alerts, high-risk indicators
- **Background:** `#F5F5F5` (scout-gray) - Page background
- **Cards:** White (`#FFFFFF`) with subtle shadows
- **Text:** Dark gray/black for primary, gray-400 for secondary
- **Status Colors:**
  - Green (`green-500`) - Strong/positive indicators
  - Yellow (`yellow-400`) - Weak/warning indicators
  - Red (`scout-red`) - Missing/critical indicators

### Typography
- System font stack via Tailwind defaults
- Bold weights for headings and labels
- Mixed weights for visual hierarchy

### Component Patterns
- **Cards:** White background, rounded corners (`rounded-lg`), subtle shadow (`shadow-sm`)
- **Buttons Primary:** Red background, white text, rounded, hover state darker
- **Buttons Secondary:** White background, gray border, hover state gray background
- **Form Inputs:** Gray border, rounded corners, focus ring in red
- **Badges:** Small, rounded, colored background (red for alerts)

## Critical Development Decisions

### Asset Pipeline
- **CSS:** Tailwind compiled via CLI to `/public/build/app.css`
- **Images:** Copied from `/assets/img/` to `/public/assets/img/` during build
- **Build Command:** `npm run build` or `make assets`
- **Watch Mode:** `npm run watch` or `make watch-assets`
- **All commands run through Docker** - never use local npm/node

### Docker Commands
```bash
# Start services
cp compose.dev.yaml compose.override.yaml
docker compose up -d

# Build assets (runs both CSS and image copy)
docker compose --profile tools run --rm node npm run build

# Watch CSS changes
docker compose --profile tools run --rm node npm run watch

# Or use Makefile shortcuts
make up          # Start services
make assets      # Build everything
make watch-assets # Watch mode
```

### Tailwind Configuration
- Content paths: `./templates/**/*.html.twig`, `./assets/**/*.js`
- Custom colors defined in `tailwind.config.js`
- PostCSS configured with autoprefixer

### Alpine.js Usage
- Loaded via CDN in base template
- Currently used for dropdown toggle on opportunities page
- Available globally for future interactive components

## Important Notes
- **Always use Docker** for npm/node commands (via `--profile tools`)
- Build output (`public/build/`, `public/assets/`) is committed to git
- `node_modules/` is gitignored
