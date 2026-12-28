# Changelog - andybateman/tap

## [2026-12-28] - Whack-a-Hamster cask

- Added `Casks/whack-a-hamster.rb` for our own game, 1.0.0, and its entry in `bump.py`. It's Developer ID signed and notarised, so there's no quarantine step. `zap` clears the best score and the chosen look.

## [2026-12-22] - SolidCraft quarantine step removed

- Removed the `postflight_steps` quarantine step from `Casks/solidcraft.rb`. On macOS 27.3 `xattr` failed with "Operation not permitted" on the installed app, so the 0.68.0 upgrade rolled back to 0.67.1.
- The step is no longer needed: 0.67.1 and 0.68.0 are both Developer ID signed and notarised (checked with `spctl` and `stapler`). README and caveats updated to match.

## [2026-12-09] - CueRecord cask removed

- Removed `Casks/cuerecord.rb` and its `bump.py` entry. CueRecord was replaced on the MacBook by Lectern, a local build, so the cask is no longer used.

## [2026-12-08] - CueRecord cask

- Added `Casks/cuerecord.rb` for CueRecord 2.0.4 (nolangz/CueRecord, Apache 2.0), a screen recorder with a built-in teleprompter. The build is Developer ID signed and notarised, so the cask has no quarantine step. Requires macOS 14; `zap` clears its sandbox container.
- Added it to `CASKS` in `bump.py` (asset `CueRecord-v{v}.dmg`); `--dry-run` passes with nothing to bump.
- `brew style` and `brew audit --cask --online` pass. Newer Homebrew refuses casks from untrusted taps, so the cask was trusted on the MacBook with `brew trust --cask andybateman/tap/cuerecord`.

## [2026-11-11] - Documentation

- Pulled `main` forward from `a3fd224` to `a258214` (fast-forward; the working tree was clean). This brought in the `termlogo` formula (moved from the termlogo repo's own tap), its style fix, and the SolidCraft and iOpenPod bumps to 0.30.1 and 2.1.3.
- README now documents the `termlogo` formula: install command, what the formula does, and that the scheduled bump covers casks only so formula bumps are by hand.

## [2026-11-02]

- Added `Formula/termlogo.rb`, moved from the termlogo repo's own tap so there is one tap. Formula bumps are manual.

## [2026-10-21] - Tap created

- Casks for SolidCraft 0.18.2 (app and `solidcraft-cli`) and iOpenPod 2.0.14.
- Scheduled GitHub Action bumps both from upstream releases using GitHub asset digests. First manual run succeeded with nothing to bump.
- Casks use `postflight_steps` with `{{appdir}}` tokens (current Homebrew style); iOpenPod declares its macOS 12 minimum. `brew style` and `brew audit --online` pass.
- `bump.py` tested by rolling both casks back on a scratch copy: it restored the exact versions and hashes.
