# SauceDemo Test Automation (Cypress + JavaScript)

End-to-end tests for https://www.saucedemo.com/

## Setup
Requires Node.js (LTS).

    npm install

## Run
    npm run cy:open       # interactive runner
    npm test              # headless run with report
    npm run test:chrome   # run in Chrome with report

Report: `cypress/reports/index.html`

## Structure
| Path | Purpose |
|---|---|
| `cypress/e2e` | Test specs: login, products, cart, checkout |
| `cypress/pages` | Page objects (locators and actions) |
| `cypress/fixtures` | Test data |
| `cypress/support` | Custom commands and reporter setup |
| `cypress.config.js` | Base URL, timeouts, retries, reporting |

## Design decisions
- Page Object Model keeps locators in one place.
- `data-test` selectors are used where the site provides them.
- No fixed waits; Cypress retries assertions until they pass or time out.
- Each test logs in itself, so tests do not depend on each other.
- One retry in headless runs, to absorb network flakiness.
- The credentials in the fixtures are the public demo logins shown on the site.
