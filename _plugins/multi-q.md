---
layout: plugin
title: Multi-Q
slug: multi-q
tagline: Digital, British console, and tube EQ in one plugin
description: Three professional EQs in one plugin. Modern parametric with dynamics, classic British console, and vintage passive tube EQ. Free VST3, LV2, and AU plugin.
version: "0.10.11"
screenshot: /assets/images/plugins/multi-q-digital.webp
gallery:
  - src: /assets/images/plugins/multi-q-digital.webp
    alt: "Multi-Q in Digital mode, showing the modern parametric EQ with per-band dynamics"
    caption: "Digital Mode: Modern parametric EQ with per-band dynamics"
  - src: /assets/images/plugins/multi-q-british.webp
    alt: "Multi-Q in British mode, showing the classic console EQ with Brown and Black modes"
    caption: "British Mode: Classic console EQ with Brown/Black modes"
  - src: /assets/images/plugins/multi-q-tube.webp
    alt: "Multi-Q in Tube mode, showing the vintage passive tube EQ with tube saturation"
    caption: "Tube Mode: Vintage passive tube EQ with tube saturation"

features:
  - Three distinct EQ modes in one plugin
  - "Digital: 8-band parametric with per-band dynamics"
  - "British: Classic console EQ (Brown/Black modes)"
  - "Tube: Vintage passive tube EQ with tube saturation"
  - Linear phase processing option (Digital mode)
  - Per-band dynamic EQ with threshold, attack, release, range
  - Real-time spectrum analyzer
  - 2x/4x oversampling
  - Auto-gain compensation
  - Preset system with A/B comparison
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
  - version: "0.10.11"
    date: "2026-12-13"
    changes:
      - "CLAP: REAPER no longer auto-mutes Multi-Q when you reopen a project, and Multi-Q reports its latency once it is ready (#467)"
      - "Multi-Q clears its filters and delay lines when the host resets it, so nothing from the previous run is heard"
      - "Band dynamics follow both channels: the louder one sets the reduction for both. Before, a band followed only the right channel, so a signal loud only on the left was not turned down, and a band routed to Left had no dynamics at all"
      - "Dynamics Detection Mode RMS now works: it follows the band's average level over about 10 ms. Before, the setting had no effect and every band used Peak"
      - "Band dynamics update every half millisecond instead of once per host buffer, so the amount of reduction no longer depends on your buffer size"
      - "No click when the host restarts or reactivates Multi-Q after a band's dynamics had been reducing gain"
      - "Manual: Dynamic EQ ranges corrected; Dynamics Detection Mode and the stereo behavior are described"
  - version: "0.10.10"
    date: "2026-11-15"
    changes:
      - "A value typed into a band's knob goes to that band when you select another band before pressing Enter; it used to land in the band you selected"
      - "Typing nan into a band strip value is refused and the label shows the current value again; before, it could reach the band's parameter"
      - "Digital mode: after a band's frequency, gain or Q changes, the band settles exactly on its new setting; it could stop short and play a different curve, most of all for a band at a low frequency at high sample rates or with oversampling"
      - "Auto Gain releases its correction when the EQ is set back to flat; it used to hold the last correction"
      - "Special Thanks panel: supporters are listed under the current Patreon tiers, and the list scrolls when it is taller than the panel"
      - "When the host makes the window smaller than the editor's minimum size, the editor takes the window's size instead of hanging over its edges (#240)"
  - version: "0.10.9"
    date: "2026-08-31"
    changes:
      - "Crash logs are now captured automatically, with a new Open crash log folder link in the credits overlay"
      - "Editor resize handling hardened: the host window and the in-editor corner grip now share one size constrainer"
  - version: "0.10.8"
    date: "2026-08-14"
    changes:
      - "Fix an intermittent host crash when typing a value into a knob and then clicking outside the entry field (GH #165)"
      - "Fix typed values on percent knobs being divided by 100, so entering 50 now sets 50% rather than 1%"
  - version: "0.10.7"
    date: "2026-07-03"
    changes:
      - "Fix British and Tube presets resetting to Default when loaded from the host preset menu (e.g. Bitwig)"
      - "Keep the plugin's own preset dropdowns in sync across Digital, British, and Tube modes"
      - "Eliminate the click when switching EQ modes"
  - version: "0.10.5"
    date: "2026-05-08"
    changes:
      - Fix orange-spike artifacts on dynamic EQ overlay after toggling DYN
      - Hide disabled bands entirely in Digital mode (issue #78)
      - New band-strip component for per-band enable and selection
      - Unified double-click-to-edit value entry across all knobs
      - Renamed parametric bands to Low / Low Mid / Mid / High Mid
  - version: "0.9.0"
    date: "2026-02-05"
    changes:
      - Beta release with all three EQ modes
      - Digital mode with 8-band dynamic EQ
      - British mode with Brown/Black console emulation
      - Tube mode with Vintage passive curves
      - Linear phase processing
      - Real-time spectrum analyzer
---

Multi-Q is a universal equalizer that combines three legendary EQ designs into one powerful plugin. Completely free.

## Overview

Instead of buying separate plugins for different EQ tasks, Multi-Q gives you everything in one place:

- **Digital:** Modern surgical precision with dynamic EQ
- **British:** Classic console character
- **Tube:** Vintage vintage passive tube warmth and musicality

Switch between modes instantly while keeping your session settings. Each mode has been carefully crafted to capture the essence of the original hardware.

## Digital Mode

<img src="{{ '/assets/images/plugins/multi-q-digital.webp' | relative_url }}" alt="Multi-Q Digital Mode" width="1575" height="1125" loading="lazy" decoding="async">

Modern parametric EQ with per-band dynamics and dynamic processing built in.

**Features:**
- 8 fully parametric bands
- Per-band dynamic EQ (threshold, attack, release, range)
- Multiple filter types per band
- Linear phase option for transparent processing
- Low-pass filter with multiple curve types
- Real-time spectrum analyzer with pre/post display

**Dynamic EQ:**
Each band can respond dynamically to the input signal. Set a threshold, and the band will boost or cut based on the audio level: perfect for de-essing, dynamic resonance control, or frequency-dependent compression.

## British Mode

<img src="{{ '/assets/images/plugins/multi-q-british.webp' | relative_url }}" alt="Multi-Q British Mode" width="1575" height="1125" loading="lazy" decoding="async">

Classic console EQ emulation using the same engine as our 4K-EQ, integrated into Multi-Q.

**Features:**
- 4-band parametric (LF, LMF, HMF, HF)
- Brown (E-series) and Black (G-series) modes
- High-pass and low-pass filters
- Bell/Shelf switching on LF and HF bands
- Analog saturation with Drive control
- Per-band harmonic modeling

**Brown vs Black:**
- **Brown:** Musical, broad curves with transformer warmth
- **Black:** Surgical, tight response with proportional Q

## Tube Mode

<img src="{{ '/assets/images/plugins/multi-q-tube.webp' | relative_url }}" alt="Multi-Q Tube Mode" width="1575" height="1125" loading="lazy" decoding="async">

Vintage passive tube EQ with tube saturation, home of the legendary "boost and cut at the same frequency" trick.

**Features:**
- LF Boost and Attenuation with selectable frequency
- HF Boost and Attenuation with bandwidth control
- Mid Dip/Peak section for presence shaping
- Tube Drive control for harmonic saturation
- Passive EQ curves that interact musically
- Vintage teal panel aesthetic

**The vintage passive tube Trick:**
Boosting and cutting at the same low frequency creates a unique curve that adds punch without mud, a technique used on countless classic records.

## Technical Specifications

### Digital Mode
- **Bands:** 8 fully parametric
- **Filter types:** Bell, High/Low shelf, High/Low pass, Notch, Band pass
- **Dynamic range:** Up to 24dB boost/cut per band
- **Linear phase:** Zero phase distortion option

### British Mode
- **Topology:** Console-accurate biquad filters
- **Saturation:** Multi-stage analog modeling
- **Q behavior:** Fixed (Brown) or proportional (Black)

### Tube Mode
- **Curves:** Passive LC filter emulation
- **Tube model:** 12AX7 triode saturation
- **Interaction:** Authentic boost/cut frequency coupling

### Performance
- **CPU usage:** ~2-4% per instance (varies by mode)
- **Latency:** Minimum phase: ~32 samples / Linear phase: ~2048 samples
- **Memory:** ~15MB per instance

## Installation

### Linux
```
VST3: ~/.vst3/Multi-Q.vst3
LV2:  ~/.lv2/Multi-Q.lv2
```

### Windows
```
VST3: C:\Program Files\Common Files\VST3\Multi-Q.vst3
```

### macOS
```
VST3: ~/Library/Audio/Plug-Ins/VST3/Multi-Q.vst3
AU:   ~/Library/Audio/Plug-Ins/Components/Multi-Q.component
```

## Open Source

Multi-Q is open source under GPL-2.0. View the source, report issues, or contribute on [GitHub](https://github.com/dusk-audio/dusk-audio-plugins).

---

*Multi-Q combines emulations inspired by classic British consoles and vintage American tube EQs. This project is not affiliated with or endorsed by any hardware manufacturer.*
