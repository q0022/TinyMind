# TinyMind 🚀

**TinyMind** is a lightweight, locally‑run AI‑enhanced keyboard input tool for macOS. It captures your keystrokes, applies on‑the‑fly layout correction using a compact LLM (Qwen2.5-1.5B-Instruct) running on Apple Metal, and delivers a smoother typing experience without any network latency.

---

## ✨ Features

- **Local AI inference** – No internet required; runs entirely on your Mac’s GPU (Apple Metal).
- **Layout-Aware Backspace Deletion** – Dynamically adjusts backspace counts using grapheme clusters (for Thai) or code points (for English) to perfectly clear original typed text without over-deleting.
- **CJK Keyboard Layout Support** – Includes layout-swapping mappers for Korean (Dubeolsik), Japanese (JIS Kana), and Chinese (Pinyin validation) in addition to English/Thai layout correction.
- **Modular Slash Commands** – Type `/t <text>` or `/translate <text>` to translate text instantly between English and Thai on-the-fly.
- **Deferred buffer clearing** – Allows hot‑key‑triggered correction immediately after a space or enter.
- **Smart Deferred Dictionary Learning & Safety Guard** – Postpones saving swapped or hotkey-converted words into your personal dictionary until the word is completed (`Space` + next character or `Enter`). Pressing `Backspace`, arrow/navigation keys, or undo immediately cancels learning so typos and partial words are never memorized. Built-in safety validation also blocks wrong-layout gibberish (such as Thai typed on an English keyboard or malformed Thai vowel stacks) from polluting your user dictionary.
- **Fast, low‑memory footprint** – Efficient memory usage (~1.04 GiB of GPU VRAM for Qwen 2.5 1.5B).
- **Easy hot‑key configuration** – Customize hot‑keys via the macOS menu bar.
- **Open‑source** – Fully available on GitHub, ready for you to fork or contribute.

---

## 📦 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/q0022/TinyMind.git
   cd TinyMind
   ```
2. **Install Flutter** (if you haven’t already). Follow the official guide: https://flutter.dev/docs/get-started/install
3. **Fetch dependencies**
   ```bash
   flutter pub get
   ```
4. **Run the app on macOS**
   ```bash
   flutter run -d macos
   ```
   The app will appear as a menu‑bar item.

---

## 📦 Download

Pre‑built release binaries are available as **.dmg** and **.zip** files. Download the latest version from the GitHub Releases page.

[Download latest release](https://github.com/q0022/TinyMind/releases/latest)

---

## 🛠️ Usage

- Type normally; the AI will suggest corrections based on the previous buffer.
- Press your configured hot‑key (default: `⌥` + `Space`) to accept the suggestion.
- **Translate On-The-Fly**: Type `/t <text>` or `/translate <text>` and press `Enter` to translate between English and Thai. The command prefix and text will be replaced instantly with the translated string.
- The **deferred buffer clear** ensures that a space does **not** clear the buffer until the first character of the next word is typed, preserving hot‑key responsiveness.
- **Safe Auto-Learning**: Words corrected automatically or via hot-key are only added to your personal dictionary once you finish typing the word without pressing `Backspace` or navigating away, keeping your dictionary clean from accidental typos.

---

## 🙏 Credits

- **เจน (Gemini Antigravity)** – Conceptual design, AI model integration, and buffer‑handling logic.
- **คุณพี่บอย** – Project vision, UI/UX decisions, and testing.

---

## 📜 License

This project is licensed under the **MIT License**. See the [LICENSE](LICENSE) file for details.

---

## 🎉 Contributing

We welcome pull requests! If you’d like to improve the AI model, add new hot‑keys, or polish the UI, feel free to fork the repo and submit a PR.

---

*Happy typing with TinyMind!*
