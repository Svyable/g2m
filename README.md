# Geek to Me · α → ∞

**An open, interactive atlas of mathematics — from the meaning of a symbol to the structure, history, experiments and formal evidence behind a theorem.**

[Open Geek to Me](https://svyable.github.io/geek-to-me/) · [Explore the Universe](https://svyable.github.io/geek-to-me/#/universe) · [Browse the Formal Library](https://svyable.github.io/geek-to-me/#/formal-library) · [Start an investigation](https://svyable.github.io/geek-to-me/#/investigations)

Free to use, no account required. A static React/TypeScript/Vite application with KaTeX, mobile-friendly interactive tools and shareable hash routes.

## One project, three public deployments

| Role | Repository | GitHub Pages | Deployment history |
| --- | --- | --- | --- |
| Canonical source | [Svyable/geek-to-me](https://github.com/Svyable/geek-to-me) | [geek-to-me](https://svyable.github.io/geek-to-me/) | [Actions](https://github.com/Svyable/geek-to-me/actions) |
| Read-only mirror | [Svyable/geek2me](https://github.com/Svyable/geek2me) | [geek2me](https://svyable.github.io/geek2me/) | [Actions](https://github.com/Svyable/geek2me/actions) |
| Read-only mirror | [Svyable/g2m](https://github.com/Svyable/g2m) | [g2m](https://svyable.github.io/g2m/) | [Actions](https://github.com/Svyable/g2m/actions) |

All three serve the same application from the same source history; a mirror may briefly lag behind the canonical deployment. All links below use the canonical address, but the same hash routes work on either mirror.

**Contribute only to [Svyable/geek-to-me](https://github.com/Svyable/geek-to-me).** The two mirrors pull from canonical `main` and are not separate editions. This README is deliberately identical across all three repositories.

## Explore mathematics

| Destination | What you can do |
| --- | --- |
| [Greek alphabet](https://svyable.github.io/geek-to-me/#/alphabet), [symbols](https://svyable.github.io/geek-to-me/#/symbols) and [Latin notation](https://svyable.github.io/geek-to-me/#/latin) | Look up glyphs, meanings, usage and contextual mathematical notation. |
| [Mathematical Atlas](https://svyable.github.io/geek-to-me/#/atlas) | Explore equations and mathematical objects through five lenses: anatomy, history, people, experiments and formal proof. Follow curated expeditions and inspect coverage gaps. |
| [Mathematical Universe](https://svyable.github.io/geek-to-me/#/universe) | Navigate the knowledge graph of fields, objects, notation, contextual meanings, people, history, reading, experiments, formal evidence and frontier problems. Explore neighborhoods, zoom maps and discipline directories. |
| [Notation Lab](https://svyable.github.io/geek-to-me/#/lab) | Dissect equations with interactive KaTeX component callouts; experiment with complex rotation, Fourier/Gibbs, finite countermodels, prime counting and bounded notation translation. |
| [Library of Mathematics](https://svyable.github.io/geek-to-me/#/library) | Search curated books, archival sources and formal mathematics projects; browse object-specific reading lists. |
| [Formal Library](https://svyable.github.io/geek-to-me/#/formal-library) | Inspect registered Lean statements, exact scope, source references, axiom audits and published replay evidence. |
| [Investigation Studio](https://svyable.github.io/geek-to-me/#/investigations) | Keep local research notebooks with specifications, conjectures, obligations, graph references and reproducible bounded experiments. Import/export notebook data. |
| [Research Frontier](https://svyable.github.io/geek-to-me/#/frontier) | Study the seven Millennium Prize Problem dossiers, dated evidence status, official sources and surrounding mathematics. |
| [Mathematical Time Machine](https://svyable.github.io/geek-to-me/#/math-history) and [notation timeline](https://svyable.github.io/geek-to-me/#/timeline) | Navigate curated historical milestones, equation anatomy and the MacTutor chronology index. |
| [Quiz](https://svyable.github.io/geek-to-me/#/quiz) and [keyboard](https://svyable.github.io/geek-to-me/#/keyboard) | Practice recognizing notation and copy mathematical characters. |

The homepage retains the equation ticker, mathematical iceberg, original visual language and multilingual reference interface. Equation anatomy uses a structured LaTeX registry with live HTML/MathML and measured connectors, rather than static equation screenshots.

### Sister project: mAIth

[Study and practice with mAIth](https://maith.lovable.app/) · [Source](https://github.com/Svyable/maith)

The Atlas and reading library include curated concept-to-topic links into mAIth. These are educational connections, not proof dependencies or user mastery claims. mAIth is a separate project, not a deployment mirror of Geek to Me.

## Open mathematical data

The build publishes versioned JSON generated from the same registries as the application:

| Resource | Contents |
| --- | --- |
| [manifest.json](https://svyable.github.io/geek-to-me/data/manifest.json) | Resource index, schema versions and current counts. |
| [graph-v3.json](https://svyable.github.io/geek-to-me/data/graph-v3.json) | Typed object relationships and provenance. |
| [universe-v1.json](https://svyable.github.io/geek-to-me/data/universe-v1.json) | Universe nodes and edges. |
| [library-v1.json](https://svyable.github.io/geek-to-me/data/library-v1.json) | Reading catalogue and shelves. |
| [coverage-v1.json](https://svyable.github.io/geek-to-me/data/coverage-v1.json) | Atlas coverage and explicit gaps. |
| [proof-catalogue-v1.json](https://svyable.github.io/geek-to-me/data/proof-catalogue-v1.json) | CI-generated Lean replay records for the registered catalogue. |
| [proof-replay-v1.json](https://svyable.github.io/geek-to-me/data/proof-replay-v1.json) | Backward-compatible Cantor diagonal replay record. |

Use the manifest for current counts instead of relying on fixed numbers in this README. The graph distinguishes editorial navigation, historical associations and mathematical assertions; a graph edge alone is not a proof. External works retain their original reuse conditions.

## Formal verification and research integrity

Lean is the arbiter for statements that are presented as formally verified. The checked-in [formal catalogue](formal/catalogue.json) includes Cantor diagonalization, Euclidean algorithm results and square-residue/periodicity theorems.

The [replay script](scripts/replay-proof.sh) downloads Lean 4.19.0, elaborates each source and independently checks the exact registered statement against its theorem, records the source commit and SHA-256, and audits the printed axioms. Only `propext`, `Classical.choice` and `Quot.sound` are permitted; admitted proofs fail the replay. The complete catalogue is published only after the checks pass.

- A registered statement is not itself a certificate; inspect the matching published replay record.
- Pinned upstream references and starter Lean snippets are not local Lean proofs.
- Numerical experiments illustrate; a valid counterexample can refute a universal statement; a proof establishes the theorem.
- Conjectures, conditional results, missing coverage and unresolved obligations remain explicitly labelled.
- Neither the browser nor its JavaScript implementations are certified merely because a related Lean theorem is checked.

## Development

Use Node.js 22 (the CI version) and npm:

```sh
git clone https://github.com/Svyable/geek-to-me.git
cd geek-to-me
npm ci
npm run dev
npm test
npm run build
```

Vite builds to `docs/` with relative assets, `index.html` and `.nojekyll`. Source lives in `src/`; do not hand-edit generated assets. Hash routing preserves deep links on every Pages URL. The static application needs no application server, database or API keys. Local notebook storage is specific to the browser and origin: export notebooks before switching mirrors.

For the same proof and link checks as the publishing workflow (Linux with Python, curl and zstd-capable tar):

```sh
bash scripts/replay-proof.sh docs/data/proof-replay-v1.json
node scripts/inject-canonical.mjs
node scripts/check-links.mjs
node scripts/check-links.mjs --live
```

The last command additionally requests every configured public Pages URL.

## Deployment and mirror architecture

- [`.github/pages-sites.json`](.github/pages-sites.json) is the source of truth for the canonical repository, branch and deployment URLs.
- [`pages-deploy.yml`](.github/workflows/pages-deploy.yml) installs dependencies, runs tests and the static build, replays the Lean catalogue, checks generated artifacts and links, and publishes the Pages artifact. It runs on pushes to `main` and manual dispatch.
- [`pages-sync.yml`](.github/workflows/pages-sync.yml) lets replicas fetch canonical `main`, reset to its commit and update their own branch. It rebuilds and deploys changed mirrors (or on manual dispatch); the mirror schedule requests runs every 15 minutes, subject to GitHub Actions scheduling. Canonical runs validate configuration and links.
- [`inject-canonical.mjs`](scripts/inject-canonical.mjs) writes the canonical HTML link; mirror pages point search engines back to the canonical site.
- [`check-links.mjs`](scripts/check-links.mjs) checks relative static references and canonical tags; `--live` additionally checks HTTP responses from the configured URLs.

To add a mirror, register its repository and URL in the canonical configuration, initialize the repository from canonical history, enable Actions and set **Settings → Pages → Source → GitHub Actions** there. Do not make independent content commits on mirrors: synchronization intentionally replaces their branch with canonical history.

The default Actions token cannot update workflow files in a mirror. If canonical workflow definitions change, advance the mirror ref once with authorized credentials (or an appropriately scoped token) before resuming automated sync.

## Attribution and license

Originally developed as [chedawg/greektome](https://github.com/chedawg/greektome), imported from [56d8178](https://github.com/chedawg/greektome/commit/56d8178e23813d9e8bbaeea94fa10c0c911944bb). Preserve original attribution and third-party licenses. Application code is MIT licensed; see [LICENSE](LICENSE).

The MacTutor chronology index is attributed to DJF/JOC/EFR, University of St Andrews, with separate [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) terms and [source rights](https://mathshistory.st-andrews.ac.uk/Miscellaneous/copyright/). Its importer refreshes the chronology and biography indexes without copying biography prose or photographs:

```sh
python scripts/import_mactutor.py
python -m unittest discover -s scripts -p 'test_import_mactutor.py'
```

See [ROADMAP.md](ROADMAP.md) for research architecture and future work. Contributions should include precise mathematical assumptions, references, reproducible tests and honest evidence status.
