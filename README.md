# Echo Show 8 Unlock — Simple Step-by-Step Guide

Your Echo Show 8 is already taken apart and your Ubuntu USB stick is ready.
You only need Ubuntu to unlock it and install TWRP. After that, you'll reboot back into Windows and finish in our chat.

---

## Step 1: Boot into Ubuntu (won't touch Windows)
1. Close Rufus and **restart your PC**.
2. As soon as the screen goes black, keep tapping **F11** until the boot menu pops up.
3. Pick **SanDisk Cruzer Glide**, then choose **Try Ubuntu** (NOT "Install Ubuntu").

---

## Step 2: Prep Ubuntu
1. Once the Ubuntu desktop loads, press **Ctrl + Alt + T** to open Terminal.
2. Copy and paste these two lines and press **Enter**:
   ```bash
   cp /cdrom/echo-unlock-handoff.txt /cdrom/setup-ubuntu.sh ~/
   chmod +x ~/setup-ubuntu.sh && ~/setup-ubuntu.sh
   ```
3. Wait for it to finish installing the tools.

---

## Step 3: Download the Unlock Tool & Open the TP30 Photo
Open **Firefox** in Ubuntu and open these two pages:
- **TP30 photo (shows where to touch):**
  https://www.samirhusain.info/blog/echo-show-8-tp30-bootrom-unlock
- **Unlock tool (`amonet-crown`):**
  https://xdaforums.com/t/unlock-root-twrp-unbrick-amazon-echo-show-8-1st-gen-2019-crown.4766687/

Download the **`amonet-crown`** zip file from the XDA page, open your **Downloads** folder, right-click the zip file, and click **Extract**.

---

## Step 4: Unlock the Echo Show 8 (the TP30 Short)
1. In Terminal, go into the extracted folder and start the script **FIRST**:
   ```bash
   cd ~/Downloads/amonet-crown*
   sudo ./bootrom-step.sh
   ```
   *(If the folder name is slightly different, type `cd ~/Downloads/` and press Tab to see the name.)*
2. Wait until Terminal says **`Waiting for bootrom`**.
3. Now look at Samir's photo and do the short:
   - Touch one end of your tweezers/paperclip to **TP30** and the other end to the **metal shield (ground)**.
   - While holding that, plug the **micro-USB cable** (into a rear USB port on your PC) and **power** into the Echo Show 8.
4. Keep holding until Terminal says **"Remove the short and press Enter"**.
5. Let go of TP30 and press **Enter**. Wait for it to finish—the Echo will reboot into a black fastboot screen.

---

## Step 5: Install TWRP
In the same Terminal window, run:
```bash
sudo ./fastboot-step.sh
```
Wait a few seconds—the Echo Show 8 screen should boot into **TWRP** (a blue/grey touchscreen recovery menu).

---

## Step 6: Come Back to Windows!
1. Leave the Echo Show 8 sitting on the TWRP screen (or just leave it powered on).
2. Shut down Ubuntu, **unplug the Ubuntu USB stick**, and turn your PC back on into **Windows**.
3. Come back to our chat—we'll finish installing LineageOS right from Windows!
