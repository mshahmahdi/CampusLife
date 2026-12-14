# Provisional design decisions and gaps

The GitHub repository was available and its `DATABASE_SCHEMA.md` read. The GitHub PDF preview only returned a loading placeholder; raw URLs on the main branch and pinned commit were inaccessible. The binary `CampusLife_inspect.figcraft` raw link was inaccessible. Container DNS to raw.githubusercontent.com failed. The logo file was listed but could not be fetched in this environment. Therefore the official screens, colors, typography, interactions and component dimensions remain unverified. No visual accuracy claim is made.

| Decision | Basis / rationale | Remaining check |
|---|---|---|
| Persian, RTL, Jalali dates, Saturday-first weeks, 24-hour time | Persian assignment and schema examples, including explicit Saturday-first variant | Confirm against Figcraft and overview |
| Blue (#2563EB), muted background, rounded cards, Material icons, system font | Schema color example; other tokens are provisional | Replace with measured tokens and official assets |
| Five bottom destinations + profile app bar | Compact navigation for the six top-level functions | Check actual tab order and profile entry |
| Day chips and weekly overview | Readable long names and intentional overlaps on compact screens | Compare approved grid/recurrence |
| Scrollable dedicated forms, Jalali text date picker | Avoid keyboard overlap; no unverified custom screen assumptions | Check actual form layouts and validation |
| Project phases grouped by project name, one checklist per phase | Local model approximation of schema | Separate project entity / phase ordering if required |
| SharedPreferences JSON, one active editable term | PDF permits local/mock state; schema suggests relational Drift | Add archival UI and richer normalized entities if overview requires |
| Export to clipboard, default Android launcher icon | Avoid external storage permission; original logo unavailable | Replace with original logo; implement file export if specified |

No simulator/device or actual design screenshots were available. Compact and enlarged text test source is included but unexecuted. Any reference-driven refinements remain outstanding.
