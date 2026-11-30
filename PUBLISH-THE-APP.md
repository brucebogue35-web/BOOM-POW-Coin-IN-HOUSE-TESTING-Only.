# Publish the STOMP-POW Windows app (click by click)

GitHub builds `STOMP-POW-Setup.exe` for you on its own Windows computers. You never need to build it
yourself. Every build runs the tests and an end-to-end self-test of the finished app first; if anything fails,
nothing is published.

## Step 1: Put the new files in your repository
1. Unzip `STOMP-POW-PUBLIC-RELEASE.zip` and open the `STOMP-POW` folder inside.
2. On your repository page: **Add file → Upload files**. Drag in **everything** from that folder, including
   the `.github` and `packaging` folders. Then click **Commit changes**.
   - If the `.github` folder won't drag in: click **Add file → Create new file**, type the name
     `.github/workflows/build-windows-app.yml` (the slashes create the folders), paste in the contents of that
     file, and click **Commit changes**.

## Step 2: Do a test build
1. Click the **Actions** tab at the top of your repository.
   If GitHub asks, click **"I understand my workflows, go ahead and enable them"**.
2. In the left list click **Build Windows app**, then **Run workflow → Run workflow** (green button).
3. Wait about 10-20 minutes. A **green tick** means it worked; a **red X** means a step failed (see "If it fails").
4. Click the finished run, scroll to **Artifacts**, and download **STOMP-POW-1.0.0-windows**. It's a zip
   containing the installer, a portable zip and `SHA256SUMS.txt`.
5. Install it on your own PC and try it. Windows will probably say "Windows protected your PC", because the app
   isn't code-signed yet; click **More info → Run anyway**.

## Step 3: Publish it for everyone
1. On your repository page, in the right-hand sidebar, click **Releases → Create a new release**
   (or **Draft a new release**).
2. **Choose a tag** → type `v1.0.0` → click **Create new tag: v1.0.0 on publish**.
3. **Release title:** `STOMP-POW 1.0.0`.
4. **Description:** paste the contents of `packaging/RELEASE-NOTES.md`.
5. Click **Publish release**.
6. The **Actions** tab shows the build starting. When it turns green (10-20 minutes), the installer, the
   portable zip and `SHA256SUMS.txt` appear on the release page automatically.

Your download link to share is:
`https://github.com/YOUR-GITHUB-USERNAME/STOMP-POW/releases/latest`
Put it on both websites in place of the GitHub link.

## Next versions
Change `APP_VERSION` in `src/stomp_pow_app.py`, upload the changed files, and publish a new release with a new tag
(`v1.0.1`, `v1.1.0`, ...). Never reuse an old tag.

## If it fails (red X)
Click the failed run, then the red step, and copy the last 30 or so lines of its log. Send them to me with your
`naughty_engine.txt` and I'll fix it.

## Good to know
- **Where the app keeps your data:** `%LOCALAPPDATA%\STOMP-POW` (wallet, chain, error log). Uninstalling
  doesn't delete it.
- **SmartScreen warning:** it goes away for good once the app is code-signed, which needs a certificate
  (a paid one, or a free one for open-source projects through programs such as SignPath). Until then the
  warning is normal.
- **Downloaders can check the file:** they compare it with `SHA256SUMS.txt`; the release notes explain how.
