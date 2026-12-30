# Echo Show 8 (1st Gen / `crown`) — Unlock & LineageOS Handoff

Target hardware:
- **Model:** Amazon Echo Show 8 (1st Gen, 2019) — codename `crown` (`C7H6N3`)
- **Current Firmware:** FireOS `6575.1` (6.5.7.5 — software-only `fastbrick` is patched, so we use the **TP30 hardware BootROM unlock**)
- **Goal:** Unlock bootloader → install **TWRP** → flash **LineageOS** (always-on touchscreen computer/dashboard/Termux/speaker)

---

## Reference Links
1. **TP30 Teardown & Photo Guide:** https://www.samirhusain.info/blog/echo-show-8-tp30-bootrom-unlock
2. **XDA Official `crown` Unlock / TWRP Thread (`amonet-crown`):** https://xdaforums.com/t/unlock-root-twrp-unbrick-amazon-echo-show-8-1st-gen-2019-crown.4766687/
3. **LineageOS Walkthrough (Post-TWRP Steps):** https://www.derekseaman.com/2025/11/home-assistant-hacking-your-echo-show-5-and-8.html
4. **YouTube Overview:** https://www.youtube.com/shorts/-FkBqjs8hlg

---

## Phase 1: Ubuntu Live USB (TP30 Unlock + TWRP)

### 1. Boot into Try Ubuntu
1. Restart PC and tap **F11** (MSI boot menu) at startup.
2. Select the **SanDisk Cruzer Glide** USB stick.
3. Choose **Try Ubuntu** (does not modify Windows).

### 2. Prep Ubuntu (run in Terminal — `Ctrl+Alt+T`)
You can either run the included script:
```bash
git clone https://github.com/RRice7423/echo-show-8-crown-handoff.git
cd echo-show-8-crown-handoff
chmod +x setup-ubuntu.sh
./setup-ubuntu.sh
```
Or run the commands manually:
```bash
sudo apt update
sudo apt install -y python3 python3-serial android-tools-adb android-tools-fastboot dos2unix git
sudo systemctl stop ModemManager
sudo systemctl disable ModemManager
```

### 3. Download `amonet-crown`
- Open Firefox in Ubuntu and go to the XDA thread above.
- Download **`amonet-crown`** and extract it to `~/Downloads/amonet-crown`.
- Open Samir's TP30 photo guide in Firefox so you can see the exact **TP30** pad location.

### 4. Disassemble Echo Show 8 & Run BootROM Exploit
1. With the Echo Show 8 **unplugged**, open the back casing to expose **TP30** (keep the power/USB flex ribbon seated).
2. Start the exploit script **first** so it is waiting:
   ```bash
   cd ~/Downloads/amonet-crown
   sudo ./bootrom-step.sh
   ```
3. When Terminal prints **`Waiting for bootrom`**:
   - Hold tweezers/wire between **TP30** and **ground** (metal shield).
   - Plug in the **micro-USB data cable** (into a rear USB 2.0 port if possible) + **power** as shown in Samir's guide.
   - Keep holding until the script prompts: **"Remove the short and press Enter"**.
   - Remove the short and press **Enter**.

### 5. Flash TWRP
Once the Echo reboots into **Hacked Fastboot**:
```bash
sudo ./fastboot-step.sh
```
When **TWRP** boots on the Echo Show 8 screen, the bootloader is unlocked!

---

## Phase 2: Back to Windows — Backup & Flash LineageOS

1. Shut down Ubuntu, unplug the Ubuntu USB stick, and boot back into **Windows**.
2. In **TWRP** on the Echo Show 8:
   - Make a backup of stock partitions (skip dummy links `lk`, `tee1`, `tee2`) if you want a fallback.
   - Perform a **Format Data / Factory Reset** as required by the LineageOS `crown` instructions.
   - Go to **Advanced → ADB Sideload** and swipe to start sideload.
3. On Windows (with `platform-tools` / `adb`):
   ```powershell
   adb sideload lineage-XX.X-XXXXXXXX-UNOFFICIAL-crown.zip
   ```
4. Reboot into **LineageOS**!

---

## Post-Unlock Button Combos (`crown` with `amonet`)
- **Hacked Fastboot:** Hold **Volume Down** while plugging in power.
- **TWRP Recovery:** Hold **Volume Up** while plugging in power.
- **USBDL / BootROM:** Hold **Mute + Volume Down** while plugging in USB + power.

---

## Always-On Computer Setup Ideas (Once on LineageOS)
- **Termux:** Full Linux environment, SSH server, Python/Node, cron jobs.
- **Fully Kiosk Browser / Home Assistant:** Always-on touchscreen dashboard.
- **Wi-Fi Tip:** Keep the Echo on your dedicated **2.4GHz WPA2** SSID (with *Allow guests to access my local network* enabled if using the TP-Link Guest Network) so it stays rock-solid.
