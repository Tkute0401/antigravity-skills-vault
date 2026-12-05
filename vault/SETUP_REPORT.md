# Antigravity Skills Vault — Setup & Verification Report

Generated: 2026-12-05T18:19+05:30  
Vault path: `C:\Users\Lenovo\Documents\skills-vault`  
Remote URL (private): `https://github.com/Tkute0401/antigravity-skills-vault.git` (verified non-public: HTTP `404` on unauthenticated `HEAD`/`GET`)

---

## 1. Skill Roots Discovered & Counts

| Root ID | Path | Kind | Enabled | Source `SKILL.md` Count | Mirrored in Vault (`MANIFEST.json`) | Notes |
| :--- | :--- | :--- | :--- | ---: | ---: | :--- |
| `global-skills` | `C:\Users\Lenovo\.gemini\config\skills` | `global` | `true` | 1,321 (1,306 top-level + 15 nested) | 1,291 | 30 `SKILL.md` files dropped by secret scanner |
| `global-plugins` | `C:\Users\Lenovo\.gemini\config\plugins` | `plugin` | `true` | 0 | 0 | Empty |
| `legacy-skills` | `C:\Users\Lenovo\.gemini\antigravity\skills` | `legacy` | `false` | 1,321 (Junction) | 0 | Junction -> `C:\Users\Lenovo\.gemini\config\skills` |
| `agents-home` | `C:\Users\Lenovo\.agents\skills` | `global` | `true` | 0 (`NOT AVAILABLE` — folder does not exist) | 0 | — |
| `digital-supremacy` | `C:\Users\Lenovo\Documents\Digital Supremacy\skills` | `workspace` | `true` | 222 | 222 | Clean |
| `digital-supremacy-agents` | `C:\Users\Lenovo\Documents\Digital Supremacy\.agents\skills` | `workspace` | `true` | 0 (`NOT AVAILABLE` — folder does not exist) | 0 | — |
| `digital-supremacy-agent` | `C:\Users\Lenovo\Documents\Digital Supremacy\.agent\skills` | `workspace` | `true` | 0 (`NOT AVAILABLE` — folder does not exist) | 0 | — |
| `global-rules-gemini-md` | `C:\Users\Lenovo\.gemini\GEMINI.md` | `rules` | `true` | 1 file (`0` bytes) | 1 file | Empty rules file |
| `opt-ppt` | `C:\Users\Lenovo\Documents\PPT\.agents\skills` | `workspace` | `false` | 1 | 0 | OPTIONAL (disabled by default) |
| `opt-twe-lp` | `C:\Users\Lenovo\Documents\TWE-LP\.agents\skills` | `workspace` | `false` | 1 | 0 | OPTIONAL (disabled by default) |
| `opt-whatsapp` | `C:\Users\Lenovo\Documents\whatsapp\.agents\skills` | `workspace` | `false` | 1 | 0 | OPTIONAL (disabled by default) |

- **Total mirrored skill entries (`MANIFEST.json`):** `1,513`
- **Total unique skill names:** `1,291`
- **Cross-origin differing duplicates (`DUPLICATES.md`):** `29` (`aj-wilcox`, `aleyda-solis`, `allan-peters`, `alok-kumar-badatia`, `ben-heath`, `chaaya-baradhwaaj`, `chris-kane`, `cody-plofker`, `femke-van-schoonhoven`, `gareth-david`, `gary-simon`, `harshil-karia`, `helene-parker`, `isaac-rudansky`, `jessica-walsh`, `jon-loomer`, `kirk-williams`, `lily-ray`, `lucas-okeefe`, `mihir-koltharkar`, `navah-hopkins`, `piyush-kukreja`, `rajeev-mehta`, `santosh-padhi`, `saptarshi-prakash`, `saurabh-uboweja`, `shrenik-gandhi`, `tejinder-gill`, `umar-tazkeer`)
- **First live commit hash:** `c88e464` (`sync: +1513 added, ~0 modified, -0 removed`)
- **Push status:** `PUSHED_OK` (`git push -u origin main` succeeded on attempt 1)

---

## 2. Secret Findings & Skipped Large Files

- **Skipped large files (> 50 MB):** `0` (see `vault/SKIPPED_LARGE.md`)
- **Secret findings (`vault/SECRET_FINDINGS.md`):** `39` files (`57` line-level findings) were detected by `scripts/scan-secrets.ps1` and **dropped from the vault before commit** (zero secret values logged or committed). Affected paths:
  - `vault/global/skills/api-design-principles/references/rest-best-practices.md` (`BearerAuth`, line 240)
  - `vault/global/skills/api-design-principles/resources/implementation-playbook.md` (`SecretAssignment`, line 414)
  - `vault/global/skills/api-security-best-practices/SKILL.md` (`SecretAssignment`, line 734)
  - `vault/global/skills/azure-eventgrid-dotnet/SKILL.md` (`SecretAssignment`, line 89)
  - `vault/global/skills/azure-identity-ts/SKILL.md` (`SecretAssignment`, line 232)
  - `vault/global/skills/azure-keyvault-py/SKILL.md` (`SecretAssignment`, line 186)
  - `vault/global/skills/azure-resource-manager-mysql-dotnet/SKILL.md` (`SecretAssignment`, lines 78, 364)
  - `vault/global/skills/azure-resource-manager-postgresql-dotnet/SKILL.md` (`SecretAssignment`, lines 78, 403)
  - `vault/global/skills/azure-resource-manager-sql-dotnet/SKILL.md` (`SecretAssignment`, line 87)
  - `vault/global/skills/azure-security-keyvault-secrets-java/SKILL.md` (`SecretAssignment`, lines 49, 73, 90, 117, 140, 264, 276)
  - `vault/global/skills/azure-speech-to-text-rest-py/SKILL.md` (`SecretAssignment`, line 211)
  - `vault/global/skills/azure-storage-blob-py/SKILL.md` (`SecretAssignment`, line 157)
  - `vault/global/skills/azure-storage-blob-ts/SKILL.md` (`SecretAssignment`, lines 307, 326, 346)
  - `vault/global/skills/azure-storage-file-share-ts/SKILL.md` (`SecretAssignment`, lines 382, 400)
  - `vault/global/skills/azure-storage-queue-ts/SKILL.md` (`SecretAssignment`, lines 397, 420)
  - `vault/global/skills/backend-dev-guidelines/resources/configuration.md` (`SecretAssignment`, lines 172, 183, 196)
  - `vault/global/skills/broken-authentication/SKILL.md` (`BearerAuth` lines 434, 446; `SecretAssignment` lines 459, 467)
  - `vault/global/skills/bun-development/SKILL.md` (`SecretAssignment`, line 379)
  - `vault/global/skills/code-review-checklist/SKILL.md` (`SecretAssignment`, line 179)
  - `vault/global/skills/deep-research/SKILL.md` (`SecretAssignment`, line 33)
  - `vault/global/skills/defi-protocol-templates/SKILL.md` (`SecretAssignment`, line 306)
  - `vault/global/skills/environment-setup-guide/SKILL.md` (`SecretAssignment`, line 144)
  - `vault/global/skills/javascript-testing-patterns/resources/implementation-playbook.md` (`SecretAssignment`, line 619)
  - `vault/global/skills/javascript-typescript-typescript-scaffold/SKILL.md` (`SecretAssignment`, line 320)
  - `vault/global/skills/k8s-manifest-generator/resources/implementation-playbook.md` (`PrivateKeyBlock`, line 214)
  - `vault/global/skills/linear-claude-skill/SKILL.md` (`SecretAssignment`, lines 137, 140)
  - `vault/global/skills/m365-agents-py/SKILL.md` (`SecretAssignment`, line 295)
  - `vault/global/skills/moodle-external-api-development/SKILL.md` (`SecretAssignment`, line 406)
  - `vault/global/skills/paypal-integration/SKILL.md` (`SecretAssignment`, line 142)
  - `vault/global/skills/pinme-auth/SKILL.md` (`SecretAssignment`, line 260)
  - `vault/global/skills/production-code-audit/SKILL.md` (`SecretAssignment`, line 283)
  - `vault/global/skills/python-testing-patterns/resources/implementation-playbook.md` (`SecretAssignment`, line 447)
  - `vault/global/skills/rag-implementation/SKILL.md` (`SecretAssignment`, line 244)
  - `vault/global/skills/rust-async-patterns/resources/implementation-playbook.md` (`SecretAssignment`, line 253)
  - `vault/global/skills/secrets-management/SKILL.md` (`SecretAssignment`, line 256)
  - `vault/global/skills/security/aws-iam-best-practices/SKILL.md` (`AWSKeyID`, line 115)
  - `vault/global/skills/security/aws-secrets-rotation/SKILL.md` (`SecretAssignment`, line 130)
  - `vault/global/skills/shopify-development/scripts/shopify_graphql.py` (`SecretAssignment`, line 69)
  - `vault/global/skills/team-collaboration-issue/resources/implementation-playbook.md` (`SecretAssignment`, line 182)

---

## 3. Passive Scheduled Tasks & How to Verify / Disable

- **`SkillsVault-Watcher`:** State = `Running` (triggers at logon, runs `scripts/watch-skills.ps1` hidden with 90s debounce, restarts up to 3 times on stop).
- **`SkillsVault-Periodic`:** State = `Ready` (runs `scripts/periodic-sync.ps1` every 30 minutes; skips if laptop is on battery `< 20%`).

**How to prove passivity:**
1. Create or install one new skill through Antigravity (e.g., inside `C:\Users\Lenovo\.gemini\config\skills\`).
2. Wait ~2 minutes (90s watcher debounce + commit/push).
3. Run:
```powershell
git -C C:\Users\Lenovo\Documents\skills-vault log -1
Get-ScheduledTask SkillsVault-*
```

**How to disable / remove the scheduled tasks:**
```powershell
Unregister-ScheduledTask -TaskName SkillsVault-* -Confirm:$false
```

---

## 4. Isolated `TestMode` Verification Output

```text
=== TEST 1: Initial sync of 3 skills ===
COMMITTED 07622ef : sync: +3 added, ~0 modified, -0 removed: skill-gamma, skill-alpha, skill-beta
LOG_1: 07622ef sync: +3 added, ~0 modified, -0 removed: skill-gamma, skill-alpha, skill-beta

=== TEST 2: +1 added, ~1 modified, -1 removed ===
COMMITTED 66abdfb : sync: +1 added, ~1 modified, -1 removed: skill-delta, skill-alpha, skill-gamma
LOG_2: 66abdfb sync: +1 added, ~1 modified, -1 removed: skill-delta, skill-alpha, skill-gamma

=== TEST 3: Secret detection & exclusion ===
COMMITTED 1c99937 : sync: +1 added, ~0 modified, -0 removed: skill-leaky
config.txt_in_vault=False | secret_value_in_findings=False
| `vault/global/skills/skill-leaky/config.txt` | `GoogleAPIKey` | 1 |

=== TEST 4: Lock file blocks overlapping run ===
LOCKED: Another sync is in progress.

=== TEST 5: RESTORE.ps1 -DryRun ===
restore_dry_exists=False

=== TEST 6: RESTORE.ps1 real into temp target ===
global-skills : 4 / 4 -> MATCH
Restart Antigravity, then check the Customizations menu.
```

---

## 5. Items `NOT AVAILABLE` & Remaining Risks

- **Items `NOT AVAILABLE`:**
  - `gitleaks`: not installed on this machine (secret scanner uses regex rules; `gitleaks` hook runs automatically if ever installed).
  - `gh` CLI: not installed on this machine.
  - `%USERPROFILE%\.agents\skills`, `Digital Supremacy\.agents\skills`, `Digital Supremacy\.agent\skills`: directories do not exist on disk.
- **Remaining Risks:**
  - Regex-based secret scanning can miss novel, base64-encoded, or multi-line secrets — review `vault/SECRET_FINDINGS.md` periodically.
  - 30 `SKILL.md` files (mostly Azure/API/security docs with example key assignments) were dropped by the strict secret filter; they remain untouched in the live folders but are omitted from the remote mirror.
