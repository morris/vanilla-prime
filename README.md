# Vanilla Prime

A simpler, more sustainable way of web development. A spiritual successor to [VANILLA TODO](https://github.com/morris/vanilla-todo), further into real-world practice.

No frameworks, no bundlers, no required dependencies.
Just web standards, patterns, a unix-style toolset, and some elbow grease.

Vanilla Prime is not meant to be _easy_.
From a developer's perspective,
it is certainly less ergonomic than your fully integrated framework du jour.

But it can be learned,
and you will acquire deep knowledge of the web platform,
and your websites will be performant
and lightweight
and timeless
and independent
and hackable (in a good way),
and respect your users' and the world's resources.

> Vanilla Prime is the Dark Souls of web development stacks:<br>
> Difficult to get into, hard to master, but incredibly rewarding.

This repository serves as a guide to Vanilla Prime,
as well as boilerplate for adopting it in new projects,
lest we eternally suffer from framework churn,
and never shake the ghastly, over-engineered coil
of contemporary web development.

## Quick Start

- Install [Node.js](https://nodejs.org/) LTS.
- Open a terminal.
- Run `git clone --depth=1 https://github.com/morris/vanilla-prime.git my-website`.
- Run `cd my-website`.
- Run `npm install`.
- Derive `.env` from `.env-example`
- Run `npm run dev`.
- Visit http://localhost:8080.
- Work on `./src`, `./public`, and anything else really.
- Run `npm run build`.
- Deploy `./dist` somewhere.

---

Only differentiating or novel concepts are explained in this guide.
Intermediate understanding of the web platform, and a curious mind, are wanted.
Inspect and experiment with the given boilerplate along the way.
**Happy hacking!**

## Toolset

- [Node.js](https://nodejs.org/) to run most other tools listed here.
- [TypeScript](https://www.typescriptlang.org/) for JavaScript type safety and correctness.
- [SCSS](https://sass-lang.com/) for CSS preprocessing.
- [s4d](https://github.com/morris/s4d) as a local development server with live reload and SPA support.
- [exdom](https://github.com/morris/exdom) as a supporting runtime library.
- [Playwright](https://playwright.dev/) for end-to-end and unit testing.
- [c8](https://github.com/bcoe/c8) for test coverage.
- [terser](https://terser.org/) for JavaScript minification.
- [cbst](https://github.com/morris/cbst) for cache busting.
- [Prettier](https://prettier.io/) for code formatting.
- [ESLint](https://eslint.org/) for JavaScript/TypeScript linting.
- [Stylelint](https://stylelint.io/) for CSS linting.

All of these are optional.
In particular, TypeScript and SCSS are not strictly vanilla,
and may be dropped for even more purity.

You will need to get familiar with the terminal and shell scripting,
which serves as the tooling's glue.

## Public Directory

The `./public` directory is the root directory for standard static files and assets,
e.g. HTML, CSS, JavaScript, images, and so on.

The public directory is served during local development,
and should be deployable to a static web server as-is.

Some files in the public directory may be generated from source files.
Further production optimizations may use the public directory as input.

## Source Directory

The `./src` directory is for non-standard source files that need to be compiled (if any),
e.g. TypeScript and SCSS files.

The source directory has the same structure as the public directory.

## Scripts Directory

The `./scripts` directory contains shell scripts for development, testing and
building the project.

It is recommended reading through the shell scripts
(and the various config files in the project root)
to understand their purpose, and to be able to adapt them as you see fit.

## Reasonable System for CSS Stylesheet Structure (rscss)

Follow [rscss](https://rstacruz.github.io/rscss/) when authoring HTML and CSS.
It strikes a balance between structure and flexibility and aligns
well with the rest of Vanilla Prime's architecture.

## Large Module Files

Write rather _large module files_, e.g. capturing a complete feature or domain.
This reduces network calls and simplifies
[speculative loading](https://developer.mozilla.org/en-US/docs/Web/Performance/Speculative_loading).

Do not create one file per function or class or other code unit.
Do not use barrel indexes.
Use code folding to navigate large files.

## Mount Functions

Use _mount functions_ to organize UI code,
e.g. interactive components and dynamic behaviors.

Mount functions accept a DOM element as their first argument.
Their responsibility is setting up initial state, adding event listeners,
and providing behavior
and rendering for the target element (all of which are optional).

Mount functions do not create or own their target elements.
Target elements must be created before mounting.

A mount function for a component will often set some rigid initial HTML
and define an idempotent update function
that updates the dynamic parts of the component's DOM.
The update function is usually called in response to certain DOM events.

Avoid manipulating the DOM directly from event handlers.

Consider toggling visibility
instead of constructing different DOM trees based on some state.

## Communicate via DOM Events

Use [DOM events](https://developer.mozilla.org/en-US/docs/Web/Events/Creating_and_triggering_events)
to communicate across the user interface.
Use `CustomEvent` with `detail` to transmit data.

_Data events_ flow from parent components to child components
and do not bubble up.
Data events are in noun form.

_Action events_ bubble up the DOM,
usually resulting in some parent component state change,
which is in turn propagated downwards through data events.
Action events are in verb form.

## Reconciliation

_Reconciliation_ is the rendering and re-rendering of a variable number of
dynamic elements in a given container.

Alas, for reconciliation we have not yet discovered an efficient vanilla form.
For now, use `reconcile` from [exdom](https://github.com/morris/exdom).

## Vendoring

Use _vendoring_ when importing third-party libraries,
i.e. copy library files into a project's source or public directory
so that there's no need for bundling.

To get pinned versions and type safety, install packages with `npm` first,
and copy the necessary files from `./node_modules/<package>` to `./src/js/vendor`.

Then, create a `./src/js/vendor/<package>.d.ts` file containing `export * from '<package>';`.
Automate this in `./scripts/vendor.sh`.

## Tests

Use [Playwright](https://playwright.dev/) for unit and end-to-end tests.
The provided test setup supports test coverage for both.

- Run `npx playwright install` to install Playwright browsers (once).
- Run `npm run test` for unit and E2E tests on Chromium.
- Run `npm run test-coverage` for test coverage.
- Run `npm run test-e2e` for E2E tests on mainstream browsers.
- Run `npm run test-ui` for interactive tests via the Playwright UI.

Hack on scripts and config files as needed.

## Environment Variables

Environment variables starting with `PRIME_`
are automatically injected into `window.env`
during development and at build time.
Adjust `src/env.d.ts` for type-safe environment variables.

The `scripts/env.sh` may also be run separately,
e.g. when the environment variables are determined at runtime.
See `Dockerfile` for an example.

## For Library Authors

### JavaScript

Consider writing your entire library in one large ES module file.
Otherwise, provide individual ES modules, as well as a bundled ES module.

Provide TypeScript typings (`*.d.ts`) or use [JSDoc](https://jsdoc.app/)
to provide typings.

Avoid dependencies. If necessary, accept dependencies as function or constructor arguments.

### CSS

- Find a unique prefix fitting to the library.
- Prefix component and helper class names.
- Do not prefix element and variant class names.
- Prefix CSS variables.
- Provide individual CSS files.
- Provide a bundled CSS file.

## Resources

- [MDN Web Docs](https://developer.mozilla.org/) for all things web platform.
- [Can I use...](https://caniuse.com) for checking feature compatibility.
- [rscss](https://rstacruz.github.io/rscss/) for organizing CSS (and HTML).
- [VANILLA TODO](https://github.com/morris/vanilla-todo) (supporting research).

## Beyond

Vanilla Prime still has some gaps and rough edges.
Notable open questions include:

- Can routing be done reasonably well with vanilla means?
- Can vendoring be reasonably automated?
- What is our stance on server-side generation?

The work continues...
