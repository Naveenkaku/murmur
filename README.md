# Murmur: free hold-to-talk dictation for Mac

This is just a Mac port of [Voxa](https://github.com/bennettc1213/voxa) by Ben c Studio ([bennettc1213](https://github.com/bennettc1213)). Voxa is the original; I only ported it to macOS, live-coded with AI (Claude). The actual owner of Voxa is Ben c Studio, not me.

**Credits:** Murmur is a Mac port of Voxa by Ben c Studio ([github.com/bennettc1213/voxa](https://github.com/bennettc1213/voxa)), inspired by the video ["I Rebuilt Wispr Flow for Free"](https://www.youtube.com/watch?v=_vME_ky2FFA). All credit for the original idea and design goes to them.
Voxa's repo has no license, so Murmur doesn't copy its code: it is a fresh Swift rewrite of Voxa's feature design, with its own prompt wording.

**Hold a key, speak, let go.** Clean text pastes wherever your cursor is. Uses Groq's free tier with your own key:
Whisper large-v3-turbo for speech, an LLM for clean-up.

## [⬇ Download for Mac](../../releases/latest)

Open the link and download **Murmur-mac.zip** under *Assets*.

## Install
1. Unzip it and drag **Murmur.app** into your **Applications** folder.
2. **First open:** Murmur isn't notarized by Apple, so macOS blocks it the first time. Open it once, then go to
   **System Settings → Privacy & Security**, scroll down and click **Open Anyway**.
   (On older macOS you can instead right-click Murmur.app → **Open**.)
   Terminal users can do this instead: `xattr -dr com.apple.quarantine /Applications/Murmur.app`
3. Get a free Groq key at [console.groq.com/keys](https://console.groq.com/keys) and paste it in Murmur's Settings.
4. Allow **Microphone** when asked.
5. Allow **Accessibility** (called "Device Control and Data Access" on newer macOS) so Murmur can hear the talk key and paste for you.
6. Hold **Right Option**, speak, let go. Murmur lives in the menu bar (mic icon).

## Features
- Hold-to-talk dictation that pastes at your cursor in any app (or copies, if Accessibility is off)
- **Any key as the talk key**: click "Talk key" in Settings and press any key or modifier (F-keys, Right Option, Fn, …)
- **Microphone picker**: system default or a specific input; refreshes when mics are plugged in or out
- Hands-free mode (double-tap to lock, tap to stop); Esc cancels
- AI clean-up: fillers, backtracking ("actually…"), numbered lists, punctuation
- Styles: Clean, Email, Chat, AI prompt, Notes, Custom, Raw
- Voice commands: "new line", "new paragraph", "press enter"
- Command Mode: "Hey Murmur, make this more formal" on selected text
- Dictionary, Snippets, searchable History and a free-tier usage meter

## Use
- Hold **Right Option** (change it in Settings → General → Talk key), speak, release.
- A non-modifier talk key (a letter, Space, Return…) is swallowed while bound, so it won't type. F-keys or right-hand modifiers are the best picks. Esc can't be bound.
- Double-tap to go hands-free, tap again to stop. Esc cancels.
- "Coffee at 2, actually 3" → "Coffee at 3." · "one eggs two milk" → numbered list
- Select text and say "Hey Murmur, make this more formal" (Command Mode).

## Privacy
Audio goes only to Groq, using your own key, to be transcribed and cleaned up. Settings, history and your key stay on your Mac
(`~/Library/Application Support/Murmur`).

## Requirements
macOS 13 or later, Apple Silicon or Intel. A free Groq account.

## Build from source
1. `xcode-select --install` (once, for the command line tools)
2. `./build.sh` builds, installs to ~/Applications/Murmur.app and opens it.
   `./release.sh` builds the universal zip in `dist/` for a release.

After a rebuild macOS may ask for Accessibility again (remove the old Murmur entry and re-add it).

## Disclaimer
Murmur was live-coded with AI (Claude) as a Mac port of Voxa. Voxa and its design belong to Ben c Studio (bennettc1213), who is not affiliated with this port. If you're the author and want changes or want this taken down, open an issue.

- Original project: https://github.com/bennettc1213/voxa
- Original video: https://www.youtube.com/watch?v=_vME_ky2FFA

## License
MIT for Murmur's own code (see LICENSE). Voxa, its name and its design belong to Ben c Studio (bennettc1213), not to this repo.
