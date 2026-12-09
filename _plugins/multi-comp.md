---
layout: plugin
title: Multi-Comp
slug: multi-comp
tagline: Multi-mode dynamics compressor
description: Professional multi-mode compressor with 7 compression styles plus 4-band multiband compression. Free VST3, LV2, and AU plugin for Linux, Windows, and macOS.
version: "1.3.11"
screenshot: /assets/images/plugins/multi-comp-screenshot.webp

features:
  - 8 compression modes (Vintage Opto, Vintage FET, Classic VCA, Bus, Studio FET, Studio VCA, Digital, Multiband)
  - 4-band multiband compression with adjustable crossovers
  - Smooth optical compression with program-dependent release
  - FET compression with All-Buttons mode
  - Bus compressor emulation with Auto Release
  - VCA compression with soft knee option
  - Hardware-accurate transformer emulation with authentic HF rolloff
  - Analog noise toggle (-80dB floor for authentic character)
  - Per-band solo buttons and gain reduction meters (Multiband mode)
  - Global sidechain HP filter (20-500Hz)
  - External sidechain input support
  - Auto-makeup gain compensation
  - Output distortion (Soft/Hard/Clip)
  - Mix control for parallel compression
  - Off/2x/4x oversampling for anti-aliased processing (or bypass for CPU savings)
  - 13 factory presets
  - Full automation support

formats:
  - "Linux: VST3, LV2, CLAP"
  - "Windows: VST3, CLAP"
  - "macOS: VST3, AU, CLAP"

requirements:
  - "Linux: Debian 12+, Ubuntu 22.04+, Fedora 36+ (glibc 2.36+)"
  - "Windows: Windows 10 or later"
  - "macOS: macOS 10.13 (High Sierra) or later"
  - "64-bit DAW with VST3, LV2, AU, or CLAP support"
  - "Sample rates: 44.1kHz to 192kHz"

changelog:
  - version: "1.3.11"
    date: "2026-12-09"
    changes:
      - "Fix CLAP delay compensation when changing compressor mode or lookahead, including edits made while bypassed (#458). Audio stays aligned while the host prepares the new delay."
      - "The global and Digital lookahead controls now deliver the full 10 ms at their maximum setting."
  - version: "1.3.10"
    date: "2026-12-02"
    changes:
      - "AU, CLAP and LV2, and VST3 when the host enables the sidechain input: the seven single-band modes now oversample and follow the Mix knob. With that input enabled (always, in AU, CLAP and LV2), 1.3.9 skipped oversampling, played 100% wet whatever Mix said, and at 2x and 4x ran attack, release and internal filters at half the set speed and frequency (a quarter at 4x). These sessions sound different now; VST3 sessions without a sidechain input are unchanged"
      - "A non-finite or extreme input sample (NaN, infinity, or about +60 dBFS and above) is replaced by silence for that sample only, on the main and sidechain inputs and in bypass; such samples could leave seven of the eight modes putting out invalid (NaN) audio until the plugin was reset (#426)"
      - "Vintage FET, Vintage VCA (Bus) and Studio FET no longer break on a single sample far above full scale (from about +41 dBFS, depending on mode and settings), which could also leave the output invalid until the plugin was reset; the fix engages only at extreme drive, where the output is at its hard limit either way"
      - "An enabled sidechain input is no longer processed as programme: the meters and Auto Makeup no longer count it, CLAP hosts no longer get their sidechain buffer overwritten, and on a mono track a routed key no longer ducks the track with External Sidechain off or leaks into the output in Mid-Side"
      - "Stereo track keyed by a mono source: the compressor now follows the key alone at every Link setting and in Multiband (1.3.9 also read an uninitialised right key channel, which at the default Stereo Link could key both channels); in Mid-Side the mid detector gets the whole key, and SC Listen plays the key on both sides"
      - "Mono track keyed by a stereo source: both key channels are filtered and the louder one drives the compressor (in Multiband, the louder per band); SC Listen plays (L + R) / 2 instead of the filtered left channel only"
      - "Multiband in Mid-Side with External Sidechain on: the bands are keyed by the key's own mid and side, as in the other modes (a mono key keys the mid only); they used to follow the key's left and right channels, and with a mono key the side bands read uninitialised memory"
      - "With SC Listen on, the output meter shows the level Listen plays instead of the sidechain input level"
  - version: "1.3.9"
    date: "2026-10-30"
    changes:
      - "FET ratio buttons show the stored ratio when the editor reopens, in Vintage FET and Studio FET; they could show 4:1 while another ratio was active, and clicking 4:1 then did nothing (#326)"
      - "FET ratio buttons follow automation and preset changes while the editor is open, and a click on them is recorded by Touch and Latch automation"
      - "Analog Noise is now off by default in new instances; saved sessions keep their setting"
      - "Special Thanks panel: supporters are listed under the current Patreon tiers"
  - version: "1.3.8"
    date: "2026-09-07"
    changes:
      - "Editor scales from the tighter axis, so a wide, short host window no longer squashes the layout (#240)"
      - "Special Thanks panel: the scrollbar can be dragged and paged instead of closing the panel (#240)"
  - version: "1.3.7"
    date: "2026-09-06"
    changes:
      - "Editor always fits the host window when the host resizes it below the minimum, instead of overhanging it (#240)"
  - version: "1.3.6"
    date: "2026-08-31"
    changes:
      - "The editor now keeps its aspect ratio when resized, including drags from the host window edge; it could previously be stretched out of shape"
      - "A window size saved by an older build is corrected on load, so the editor no longer reopens clipped"
      - "Fixed an out-of-bounds write in the bypass paths when a host supplies more channels than were prepared"
      - "Crash logs are now captured automatically, with a new Open crash log folder link in the credits overlay"
  - version: "1.3.5"
    date: "2026-08-14"
    changes:
      - "Fix an intermittent host crash when typing a value into a knob and then clicking outside the entry field (GH #165)"
      - "Fix typed values on percent knobs being divided by 100, so entering 50 now sets 50% rather than 1%"
  - version: "1.3.4"
    date: "2026-07-23"
    changes:
      - "Bus Mix parallel compression now applies correctly with stereo link engaged (previously ignored on the stereo-linked path)"
  - version: "1.3.3"
    date: "2026-07-23"
    changes:
      - "Fix Opto presets and the Default program applying about -36 dB of gain, which made Vintage Opto near-silent at 100% Mix (Smooth Opto Vocal, Vintage Pinned Bass)"
      - "Fix clicks when moving the Mix knob: the blend is now ramped per sample and both endpoints keep the processing chain warm"
      - "Rebuild Auto-Gain as slow input/output level matching, so it no longer pumps with the compression or jump on preset and mode changes"
      - "Level-compensate three FET presets that ran up to 21 dB hot (Vocal Presence, Room Nuke, Rock Bass Anchor)"
      - "Fix bool parameters (Limit Mode, Over Easy, band Solo/Bypass/Enable) reading back wrong after a session or preset reload"
      - "Fix a memory error that could corrupt audio or crash the host after a sample rate change with lookahead active"
      - "Smooth the Bus and Digital per-mode mix controls when automated"
  - version: "1.3.2"
    date: "2026-07-22"
    changes:
      - "Fix comb filtering when the multiband Mix knob is below 100% (issue #114) - the dry blend now uses the phase-matched sum of the split bands instead of the raw input"
      - "Fix Mid-Side stereo link in multiband mode outputting undecoded M/S audio"
      - "Fix a per-block allocation in the double-precision processing path (audio-thread safety)"
      - "Linux: keep UI settings in ~/.config/DuskAudio instead of creating a stray ~/DuskAudio folder, migrating any existing settings on first run"
  - version: "1.3.1"
    date: "2026-07-03"
    changes:
      - "Fix bypass causing playback dropouts and DAW instability in Cubase (the plugin no longer changes its reported latency when bypassed)"
  - version: "1.2.10"
    date: "2026-05-08"
    changes:
      - Per-band enable with true crossover collapse (issue #79)
      - Minimal-processing fast path with internal-oversampling toggle
      - Unified double-click-to-edit value entry across all knobs
      - Add CLAP plugin format support
  - version: "1.2.0"
    date: "2026-01-27"
    changes:
      - Fixed comb filtering/flanging when using oversampling with mix knob (parallel compression)
      - Increased internal buffer safety margin (8x) to handle large DAW buffer sizes during offline bounce
      - Added fail-safe fallback to prevent phase issues if buffer limits are exceeded
      - Fixed Mix knob not working correctly for non-Digital compressor modes (Opto, FET, VCA, Bus, etc.)
      - Unified Mix parameter across all 8 compressor modes for consistent parallel compression behavior
      - Mix knob now correctly applies 100% = fully compressed (wet), 0% = fully dry (unprocessed)
      - Added unit tests for comb filter detection to prevent regression
  - version: "1.1.0"
    date: "2026-01-08"
    changes:
      - Added "Off" option to oversampling (Off/2x/4x) for CPU savings when oversampling is not needed
      - Fixed preset mode bug where some presets loaded the wrong compressor mode after reopening plugin window
      - Presets like "Gentle Master" now correctly load as Studio VCA instead of Digital
  - version: "1.0.1"
    date: "2026-01-07"
    changes:
      - Fixed Linux release packaging (proper VST3/LV2 bundle structure)
      - Added missing AU component for macOS
      - Improved installation instructions
  - version: "1.0.0"
    date: "2026-01-03"
    changes:
      - Initial release with VST3/LV2/AU support
      - 7 compression modes plus multiband
      - 13 factory presets
      - Available for Linux, Windows, and macOS
---

Multi-Comp is a professional multi-mode dynamics compressor that brings classic hardware compression styles to your DAW, completely free.

## Overview

Multi-Comp provides 8 distinct compression modes, each capturing the character of classic hardware designs:

- **Vintage Opto**: Classic tube optical leveling amplifier
- **Vintage FET**: Vintage FET limiter with All-Buttons mode
- **Classic VCA**: Punchy 1970s VCA with soft knee
- **Bus Compressor**: British console bus compressor
- **Studio FET**: Cleaner, modern FET limiter
- **Studio VCA**: Modern British dual VCA compressor
- **Digital**: Transparent, precise digital compression
- **Multiband**: 4-band with Linkwitz-Riley crossovers

From smooth optical compression to aggressive FET limiting, and from precise digital control to powerful multiband processing, Multi-Comp covers every dynamics need.

## Compression Modes

### Vintage Opto

![Vintage Opto mode](/assets/images/plugins/multi-comp/vintage-opto.webp){: width="1419" height="947" loading="lazy" decoding="async"}

Classic 1960s tube optical leveling amplifier. This design defined the sound of smooth, musical compression and remains a studio standard for vocals and bass.

- Program-dependent attack/release via T4 optical cell emulation
- Peak Reduction control for classic opto workflow
- Compress/Limit modes
- Tube stage modeling with authentic harmonic character
- Perfect for vocals, bass, and mix bus

### Vintage FET

![Vintage FET mode](/assets/images/plugins/multi-comp/vintage-fet.webp){: width="1419" height="947" loading="lazy" decoding="async"}

Classic late-1960s FET limiting amplifier. All-discrete Class A design known for its aggressive, punchy character and ultra-fast response.

- Classic ratio buttons: 4:1, 8:1, 12:1, 20:1
- **All-Buttons mode** for the famous extreme compression/distortion
- Ultra-fast attack times (20μs minimum)
- Authentic transistor saturation with input/output transformer modeling

### Classic VCA

![Classic VCA mode](/assets/images/plugins/multi-comp/classic-vca.webp){: width="1419" height="947" loading="lazy" decoding="async"}

Punchy, aggressive 1970s VCA compressor with soft-knee compression. A studio workhorse for drums and percussive sources.

- Fast, precise VCA compression
- OverEasy soft knee option for gentle compression
- Clean, transparent compression with punch
- Excellent for drums and percussion

### Bus Compressor

![Bus Compressor mode](/assets/images/plugins/multi-comp/bus-compressor.webp){: width="1419" height="947" loading="lazy" decoding="async"}

The quintessential British console bus compressor. Found on virtually every major mixing console, it's the secret weapon for mix bus "glue."

- Stepped attack times (0.1 to 30ms) matching the original detents
- Stepped release with Auto mode
- Classic mix bus "glue" character
- 2:1, 4:1, and 10:1 ratio settings

### Studio FET

![Studio FET mode](/assets/images/plugins/multi-comp/studio-fet.webp){: width="1419" height="947" loading="lazy" decoding="async"}

Later revision FET limiter, offering a cleaner, more refined sound while retaining the fast FET response.

- Cleaner character with ~30% of Vintage harmonics
- More controlled transient response
- Same ultra-fast attack characteristics
- Better suited for modern, cleaner productions

### Studio VCA

![Studio VCA mode](/assets/images/plugins/multi-comp/studio-vca.webp){: width="1419" height="947" loading="lazy" decoding="async"}

Modern British dual VCA compressor known for its clean, musical compression. A favorite for vocals and mix bus applications where transparency is key.

- RMS detection for musical response
- Soft knee option
- Ultra-clean compression with minimal coloration
- Excellent for vocals and mastering

### Digital

![Digital mode](/assets/images/plugins/multi-comp/digital.webp){: width="1419" height="947" loading="lazy" decoding="async"}

Transparent, mathematically precise digital compression with zero coloration. When you need surgical dynamics control without any hardware character.

- Accurate peak/RMS detection
- No coloration or saturation
- Perfect for surgical dynamics control
- Ideal when transparency is paramount

### Multiband

![Multiband mode](/assets/images/plugins/multi-comp/multiband.webp){: width="1419" height="947" loading="lazy" decoding="async"}

Professional 4-band multiband compressor with Linkwitz-Riley crossovers for phase-coherent band splitting.

- **4 frequency bands** (Low, Lo-Mid, Hi-Mid, High)
- Adjustable crossover frequencies
- Per-band threshold, ratio, attack, release, makeup
- Per-band solo buttons
- LED-style gain reduction meters per band

## Analog Emulation

Multi-Comp features hardware-accurate analog emulation that captures the authentic character of classic compressors:

### Transformer Emulation
Each vintage mode includes input and output transformer modeling with authentic high-frequency characteristics:

| Mode | Input Transformer | Output Transformer |
|:-----|:------------------|:-------------------|
| Vintage Opto | 18kHz rolloff | 16kHz rolloff |
| Vintage FET | 20kHz rolloff | 22kHz rolloff |
| Bus | 22kHz rolloff | 24kHz rolloff |
| VCA/Digital | None (transparent) | None (transparent) |

### Analog Noise
Toggle the "Analog Noise" button to add subtle -80dB analog noise floor, matching the authentic character of hardware units. Disable for completely silent digital behavior.

### Tube and Saturation
- Opto mode includes T4 optical cell and tube stage modeling
- FET mode captures the characteristic Class A transistor saturation
- Bus mode includes the distinctive VCA coloration of classic British consoles
- All analog modes include harmonic generation based on hardware measurements

## Factory Presets

Multi-Comp includes 13 professionally crafted presets:

### Vocals

| Preset | Mode | Description |
|:-------|:-----|:------------|
| Smooth Opto Vocal | Opto | Classic optical style, Peak Reduction 50%, Compress mode |
| Vocal Presence | Vintage FET | 4:1, Attack 0.5ms, Release 60ms, punchy presence |
| Modern Pop Control | Studio FET | 8:1, Attack 0.3ms, Auto-makeup, fast modern control |

### Drums

| Preset | Mode | Description |
|:-------|:-----|:------------|
| Classic Drum Glue | Bus | Attack 30ms, Release Auto, 4:1, classic bus sound |
| Room Nuke (FET All) | Vintage FET | All-buttons-in, Attack 0.8ms, Release 50ms, room destruction |
| Snare Snap | Classic VCA | Attack 15ms, Release 50ms, 4:1, punchy snare |

### Bass

| Preset | Mode | Description |
|:-------|:-----|:------------|
| Rock Bass Anchor | Vintage FET | 4:1, Attack 0.8ms, Release 250ms, solid foundation |
| Vintage Pinned Bass | Opto | Peak Reduction 65%, classic Motown style |

### Guitars

| Preset | Mode | Description |
|:-------|:-----|:------------|
| Acoustic Strum Tamer | Studio VCA | 3:1, Attack 2ms, Pristine saturation, pick spike control |
| Funk Rhythm Guitar | Vintage FET | 4:1, Attack 0.3ms, Release 50ms, funky pumping |

### Mix Bus

| Preset | Mode | Description |
|:-------|:-----|:------------|
| Console-Style Glue | Bus | Attack 10ms, Release Auto, 4:1, classic mix bus glue |
| Gentle Master | Studio VCA | 1.5:1, Attack 30ms, Pristine, transparent mastering |

### Creative

| Preset | Mode | Description |
|:-------|:-----|:------------|
| EDM Pump (115-130 BPM) | Vintage FET | 20:1, Attack 0.1ms, Release 250ms, sidechain pumping |

## Technical Specifications

### DSP Details
- **Topology:** Mode-specific analog modeling
- **Oversampling:** Off/2x/4x for alias-free saturation (or bypass for CPU savings)
- **Sidechain:** Internal HP filter + external input support
- **Lookahead:** 0-10ms global lookahead buffer
- **Stereo linking:** Full stereo processing with linked GR

### Parameter Ranges
- **Opto Peak Reduction:** 0 to 100%
- **FET Input/Output:** Various per mode
- **Attack:** 0.02ms to 100ms (mode dependent)
- **Release:** 50ms to 3s (mode dependent)
- **Ratio:** 1:1 to ∞:1 (mode dependent)
- **Sidechain HP:** 20 to 500Hz
- **Mix:** 0 to 100% (parallel compression)

### Performance
- **CPU usage:** ~2-4% per instance (2x oversampling, 48kHz)
- **Memory:** ~15MB per instance
- **Latency:** Variable based on lookahead/oversampling settings

## DAW Compatibility

### Fully Tested
- **Reaper**: VST3/LV2, all features working
- **Ardour**: LV2 with full GUI
- **Bitwig Studio**: VST3, presets working
- **Carla**: VST3/LV2, standalone host
- **Standalone**: JUCE standalone application

### Expected to Work
- Studio One, FL Studio
- Ableton Live, Cubase/Nuendo
- Logic Pro, GarageBand (AU on macOS)

## Installation

### Linux
```
VST3: ~/.vst3/Multi-Comp.vst3
LV2:  ~/.lv2/Multi-Comp.lv2
```

### Windows
```
VST3: C:\Program Files\Common Files\VST3\Multi-Comp.vst3
```

### macOS
```
VST3: ~/Library/Audio/Plug-Ins/VST3/Multi-Comp.vst3
AU:   ~/Library/Audio/Plug-Ins/Components/Multi-Comp.component
```

## Open Source

Multi-Comp is open source under GPL-2.0. View the source, report issues, or contribute on [GitHub](https://github.com/dusk-audio/dusk-audio-plugins).
