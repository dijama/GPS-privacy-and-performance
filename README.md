# SUPL Privacy Module

A KernelSU/Magisk module that replaces the default GPS configuration with a privacy-focused alternative, routing A-GPS/SUPL requests through GrapheneOS's privacy proxy instead of Google's servers.

## Why Use This?

### The Privacy Problem

When your phone uses Assisted GPS (A-GPS) to get a faster location fix, it contacts a SUPL (Secure User Plane Location) server. By default, Android devices contact Google's SUPL server (`supl.google.com`), which:

- Sends your coarse location to Google
- Sends device identifiers
- Allows Google to track when and where you're requesting GPS fixes

### The Solution

This module redirects SUPL requests to **GrapheneOS's privacy proxy** (`supl.grapheneos.org`), which:

- Strips identifying information before forwarding to carriers
- Doesn't log your requests
- Provides the same A-GPS functionality without the privacy cost

Additionally, NTP time sync is redirected from Google to GrapheneOS's time server.

## Features

- **Privacy:** Routes SUPL through GrapheneOS proxy, NTP through GrapheneOS time server
- **Performance:** Includes optimized GPS settings for faster satellite lock
- **Logging Disabled:** All GPS debug logging disabled for additional privacy
- **Multi-path Support:** Handles gps.conf in `/vendor/etc/`, `/system/vendor/etc/`, and `/system/etc/`

## Installation

1. Install the module via KernelSU/SukiSU/Magisk manager
2. Reboot
3. Open your root manager app → Modules → **supl_privacy** → tap **Action** button
4. Module description should change to "Status: ACTIVE"

**Note:** On some setups (including SukiSU), the boot script may not auto-run. Tap the Action button after each reboot to activate.

## Verify It's Working

```bash
# Check if GrapheneOS SUPL is active
adb shell su -c "grep -i supl /vendor/etc/gps.conf"

# Should show:
# SUPL_HOST=supl.grapheneos.org
```

## Configuration

The module includes an optimized `gps.conf` with:

### Privacy Settings
| Setting | Value | Purpose |
|---------|-------|---------|
| `NTP_SERVER` | `time.grapheneos.org` | Private time sync |
| `SUPL_HOST` | `supl.grapheneos.org` | Private A-GPS proxy |
| `DEBUG_LEVEL` | `0` | Disable logging |

### Performance Settings
| Setting | Value | Purpose |
|---------|-------|---------|
| `SUPL_VER` | `0x20004` | SUPL 2.0.4 protocol |
| `SUPL_MODE` | `3` | MSA + MSB modes |
| `CAPABILITIES` | `0x17` | Full GPS capabilities |
| `LPP_PROFILE` | `0xf` | All LTE positioning modes |
| `A_GLONASS_POS_PROTOCOL_SELECT` | `0xf` | GLONASS support |

## Testing Environment

- **Device:** Sony Xperia 5 V (pdx237)
- **ROM:** LineageOS 23.0 + MicroG
- **Root:** SukiSU Ultra v4.1.0-49837ad
- **Status:** Working with manual Action button trigger

## Known Issues

- **Auto-boot not working on SukiSU:** The `service.sh` script doesn't auto-run at boot on some SukiSU setups, despite working on standard KernelSU. Workaround: use Action button after each reboot.
- **XTRA servers unchanged:** Qualcomm's XTRA servers (for satellite almanac data) are unchanged as no privacy proxy exists for this service.

## Credits & Inspiration

This module was inspired by and builds upon:

- **[magisk-supl-replacer](https://github.com/PlqnK/magisk-supl-replacer)** by PlqnK
  - Original concept of SUPL server replacement via Magisk module
  - GrapheneOS proxy configuration

- **[OptimizedGPSConf](https://github.com/skyrocketingHong/OptmizedGPSConf)** by skyrocketingHong
  - Optimized GPS configuration settings
  - Performance tuning options (SUPL_MODE, LPP_PROFILE, CAPABILITIES, etc.)

- **[GrapheneOS](https://grapheneos.org/)**
  - Operates the privacy-respecting SUPL proxy at `supl.grapheneos.org`
  - Operates NTP server at `time.grapheneos.org`

## License

This module is provided as-is for privacy research and personal use. The GPS configuration concepts are based on publicly available Android documentation and the open-source projects credited above.

## File Structure

```
supl-privacy/
├── META-INF/
│   └── com/google/android/
│       ├── update-binary
│       └── updater-script
├── system/vendor/etc/
│   └── gps.conf              # Privacy + performance config
├── module.prop               # Module metadata
├── customize.sh              # Installation script
├── service.sh                # Boot script (may not auto-run)
├── action.sh                 # Manual trigger (recommended)
├── skip_mount                # Prevents overlay issues
└── README.md                 # This file
```
