# Outpost Roleplay (ORP)

The roleplay framework for [Day8](https://day8.steelhullstudio.nl), the platform for modded 7 Days to Die servers. ORP is a set of Lua resources with the `orp-` prefix, like ESX or QBCore on FiveM:
- identity and characters, money, jobs, permissions;
- its own HTML interface: HUD, inventory, phone.

It runs on a normal Day8 server: the base is the vanilla game with every system on, and each ORP resource switches off only the vanilla system it replaces (orp-trader the vanilla traders), and turns it back on when it stops.

## Status
Early development. The roadmap is in this repository's [milestones](https://github.com/RuisSoftware/day8-outpost-roleplay/milestones):
- **ORP 0.1:** orp-core, plus bridges for the Feel mods.
- **ORP 0.2:** the ORP UI.

## Resources
| Resource | What | Docs |
|---|---|---|
| `orp-core` | characters, money (cash, bank, black), jobs and grades, duty, society accounts, paychecks | [docs/CORE.md](docs/CORE.md) |
| `orp-logs` | ORP logs to Discord webhooks, in batches | [docs/LOGS.md](docs/LOGS.md) |
| `orp-admin` | /report, staff list, announcements, kick, ban | [docs/ADMIN.md](docs/ADMIN.md) |
| `orp-identity` | character registration (name, date of birth), unique names | [docs/IDENTITY.md](docs/IDENTITY.md) |
| `orp-bank` | banks and ATMs: deposit, withdraw, transfer, statement | [docs/BANK.md](docs/BANK.md) |
| `orp-jobcenter` | job centre (public jobs) and hiring, firing and promotion by bosses | [docs/JOBCENTER.md](docs/JOBCENTER.md) |
| `orp-dispatch` | calls to jobs (/911, /ems, /mechanic, /taxi), /calls, /respond, /panic | [docs/DISPATCH.md](docs/DISPATCH.md) |
| `orp-police` | cuffs, search, fines, jail, police record | [docs/POLICE.md](docs/POLICE.md) |
| `orp-ems` | death alerts, hospital bill, medical supplies, revives (later) | [docs/EMS.md](docs/EMS.md) |
| `orp-billing` | invoices from EMS, mechanics and taxi drivers, paid into the job account | [docs/BILLING.md](docs/BILLING.md) |
| `orp-vehicles` | dealer, gas stations, registration papers, plates, car keys and locks | [docs/VEHICLES.md](docs/VEHICLES.md) |
| `orp-housing` | houses and rooms to rent or buy, keys, rent and eviction, protection and a break-in alarm | [docs/HOUSING.md](docs/HOUSING.md) |
| `orp-jobs` | trucker deliveries and job lockers | [docs/JOBS.md](docs/JOBS.md) |
| `orp-daily` | a daily reward with a streak: more for every day in a row, in a week screen | [docs/DAILY.md](docs/DAILY.md) |
| `orp-trader` | traders, shops, black market and job buyers: stock, moving prices, deals, reputation, licences, robberies | [docs/TRADER.md](docs/TRADER.md) |
| `orp-ui` | the shared look of every ORP screen (colours, type, panels, buttons, fields) | |
| `orp-hud` | the HUD in place of the vanilla one: vitals, compass, place and time, money, job and duty | [docs/UI.md](docs/UI.md) |
| `orp-notify` | notifications and Press-E prompts in the ORP style | [docs/UI.md](docs/UI.md) |
| `orp-chat` | the chat window, roleplay chat (local range, /me, /do, /ooc) | [docs/UI.md](docs/UI.md) |

Ensure them in this order: `orp-core`, `orp-logs`, `orp-admin`, `orp-identity`, `orp-bank`, `orp-jobcenter`, `orp-dispatch`, `orp-police`, `orp-ems`, `orp-billing`, `orp-vehicles`, `orp-housing`, `orp-jobs`, `orp-trader`, `orp-daily`, then `orp-ui`, `orp-hud`, `orp-notify`, `orp-chat`. Each resource's database tables are in its `sql/` folder.

## Places in the world
Every ORP place has a spot to stand on with "Press E" (Day8Core 0.7.26 or newer): banks and ATMs, the job centre, duty at the police
station and hospital (for that job only), supplies, the depot and delivery points, job lockers, the vehicle dealer, gas stations,
every home, and every shop. Messages show as short notifications. The spots are in each resource's `config.lua` (`point`).

## Configuration
Each ORP resource has a `config.lua` with commented settings: prices, jobs, cooldowns, texts. Server owners change those and never the code. See day8-core `docs/RESOURCES.md` for how config files work.

## License
MIT, see [LICENSE](LICENSE). Everyone may change ORP for their own server, also privately.

## Models, icons and sounds
ORP ships only assets that can be MIT licensed with it: our own work, or assets under CC0 or MIT.
- ORP does not bundle or depend on the Feel models or other asset-pack models. Their licences do not allow redistribution or relicensing.
- Feel is a separate Day8 content pack that works without ORP. A server may run it next to ORP; ORP can mention it as an optional extra, never require it.
