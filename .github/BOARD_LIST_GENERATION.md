# Board list generation

## Manual upload and first run

1. On `main` (the default branch), upload `.github/scripts/` including this
   guide, both Python scripts, the schema and `requirements.txt`. Preserve the
   directory structure. Do not upload local `.git/` or `.quartus/` directories.
2. Upload the [shared workflow](../workflows/update-board-list.yml) and
   [optional email workflow](../workflows/notify-board-list.yml) under
   `.github/workflows/` on `main`. Enable Actions and ensure repository rules
   allow the workflow's `contents: write` token to push to participating branches.
3. Upload the [trigger](../workflows/generate-board-list.yml) last, on `main`
   and each existing target branch. New branches based on `main` inherit it.
   Only the trigger needs maintenance outside `main`. The generator and
   schema always come from `main`.
4. Open **Actions > Generate board list**. Verify the log and the generated
   `board_list.json` and `downloads/` at the target branch root. No manual
   upload of generated files is needed.

## Automatic and manual runs

Each branch push runs the generator against the pushed commit. To regenerate
without a push, choose **Actions > Generate board list > Run workflow**, then
select the target branch. Changes to the shared generator do not automatically
refresh other branches. Run those branches manually to pick up changes.
Changes to `board_list.json` and `downloads/` are committed together, even
when only a board's supporting files changed. The default Actions token's push
does not start another push workflow.

## Optional contributor email

Disabled by default. Use a team distribution list or maintain an explicit
recipient list. GitHub does not expose a reliable email address for every
contributor. Do not put addresses or credentials in the repository.

In **Settings > Secrets and variables > Actions**, create these **repository
secrets** under **Secrets**:

| Secret | Value |
| --- | --- |
| `SMTP_HOST` | SMTP hostname reachable from GitHub-hosted runners |
| `SMTP_PORT` | Optional; defaults to `587` with STARTTLS. `465` uses implicit TLS. |
| `SMTP_USERNAME` | SMTP login |
| `SMTP_PASSWORD` | SMTP password or provider-issued app password |
| `SMTP_FROM` | Sender email address authorized by the provider |
| `BOARD_EMAIL_TO` | Distribution list address or comma-separated email addresses |

Under **Variables**, create the repository variable `BOARD_EMAIL_ENABLED`
with value `true`. Set it to `false` to disable. Use a mail account permitted
to send via authenticated SMTP. Restrict repository write access to trusted
contributors: users who can modify workflows may be able to access secrets.

Run **Generate board list** manually to test. The separate **Board list email**
workflow on the default branch listens for `workflow_run` events. Keep its
workflow name filter in sync if you rename **Generate board list**.

| Subject prefix | When |
| --- | --- |
| `[STARTED]` | The run enters `in_progress`, not while queued |
| `[COMPLETED]` | The run succeeds, including when nothing changed |
| `[ERROR]` | The run finishes unsuccessfully, including cancellation or skipped invalid boards |

Subjects include the repository, branch and run number. Messages link to the
run logs. Mail delivery is independent of publishing and may be delayed.
Check **Actions > Board list email** for SMTP errors. If Actions cannot start
the generation workflow or SMTP fails, an email is not guaranteed.

## Production configuration

Edit the constants at the top of [generate_board_list.py](generate_board_list.py):

| Constant | Purpose |
| --- | --- |
| `BOARD_PACKAGE_REPO` | Default `owner/repository` for local runs. Actions passes the running repository via `--repository`. |
| `RAW_BASE_URL` | Raw file host. Adjust the schema URL patterns if changing hosts. |
| `SCHEMA_FILE`, `BOARD_FILE` | Schema beside the script and case-sensitive XML filename |
| `OUTPUT_FILE`, `DOWNLOADS_DIR` | Root output filename and ZIP directory. The publish step uses these values. Update the schema's `download_url` pattern if renaming `downloads`. |
| `LIST_ELEMENTS` | XML tags that always become arrays |
| `ARCHIVE_MARKER` | ZIP ownership marker for cleanup. Keep stable across releases. |

When moving repositories, also replace `altera-fpga-sandbox/board_package`
in the trigger's `uses:` line on each participating branch. GitHub requires a
literal workflow reference there. If the default branch changes, update `@main`
in the trigger and `refs/heads/main` in the shared workflow.

## Local preview

From a checkout containing the scripts, with Python 3.13:

```powershell
python -m pip install -r .github\scripts\requirements.txt
python .github\scripts\generate_board_list.py --branch (git branch --show-current)
```

For a manually downloaded folder without Git, replace `(git branch --show-current)`
with a branch name such as `main` or `26.3`. `--root` selects the checkout to
scan and write (default: current directory). `--branch` controls the raw
image and download URLs; it does not switch branches. Each array entry represents one XML
file, even when names repeat. Attributes become ordinary fields; `ip`, `slot`,
and `card` are arrays even for a single element.

## Output and validation

Each valid board directory becomes `downloads/<relative-directory>.zip`.
The ZIP contains the board folder and its files, including subdirectories.
Reserve `downloads/` for generated files. The generator removes its own obsolete
ZIPs when boards are deleted, renamed or invalid. `download_url` is generated,
not required in XML. Raw URLs bypass the REST API but may still be throttled;
cache responses when downloading repeatedly.

Example URLs for `main` (replace `main` with `26.3` for that branch):

```text
https://raw.githubusercontent.com/altera-fpga-sandbox/board_package/refs/heads/main/board_list.json
https://raw.githubusercontent.com/altera-fpga-sandbox/board_package/refs/heads/main/downloads/DK-A5E065AB32AEA.zip
```

Edit `items.required` in the [schema](board_list.schema.json) to change mandatory
fields. XML must supply `schema_version`, `vendor`, `name`, `version`,
`display_name`, `device_family` and `device_part`. Images are optional, but
must reference an existing file beside the XML when supplied. Invalid files
are logged and omitted. If none pass, the list is `[]`. **After publishing
valid results**, Actions marks the run failed if any boards were skipped.
Fix the files identified in the generation log and push again.
