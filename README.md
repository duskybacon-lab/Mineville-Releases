# Mineville

**[Windows installer (.exe)](https://github.com/duskybacon-lab/Mineville-Releases/releases/latest/download/Mineville-Setup.exe)** · **[Mac installer (.pkg)](https://github.com/duskybacon-lab/Mineville-Releases/releases/latest/download/Mineville-Setup.pkg)** · [Release notes](https://github.com/duskybacon-lab/Mineville-Releases/releases/latest) · [Report a bug](https://github.com/duskybacon-lab/Mineville-Releases/issues/new)

> [!WARNING]
> **Why you might see “Unknown publisher”**
>
> Mineville is a free beta. I don’t currently have the budget for a Windows code-signing certificate or an Apple Developer membership. Windows may show **Unknown publisher** or a SmartScreen warning. The Mac installer has no Developer ID signature or Apple notarization, so macOS may block it.
>
> These warnings mean your device can’t verify the publisher or establish trust in the download. They don’t tell you whether the file is safe. If you’re unsure, stop before installing. You can [inspect the installer scripts](packaging/) and [check your download](#check-your-download). The installer scripts are open source. The game itself is [proprietary](LICENSE.md).

<img width="100%" alt="A wooden pier at sunset" src="https://github.com/user-attachments/assets/00ac256f-156d-4dce-80f7-b9c59605718f" />

Mineville is a voxel survival game for Windows and macOS. Each world has procedurally generated terrain, mining villages and different biomes. Mine and smelt ore, craft tools and armour, and build with wood, stone and glass.

Play solo, host a world on your local network or join a friend using an invite code. Hosting across different networks currently requires Windows. Mac players can join a Windows host.

## Download and install

Quit Mineville first if you already have it open. The installers include the game. You don’t need to extract a ZIP, install Godot or use a separate launcher.

| Platform | Install | Play |
| --- | --- | --- |
| Windows x64 | Open [Mineville-Setup.exe](https://github.com/duskybacon-lab/Mineville-Releases/releases/latest/download/Mineville-Setup.exe) and select **Install**. | Choose **Launch Mineville** at the end of setup, or use the Start menu or desktop shortcut. |
| Mac · Apple silicon or Intel | Open [Mineville-Setup.pkg](https://github.com/duskybacon-lab/Mineville-Releases/releases/latest/download/Mineville-Setup.pkg) and follow Apple’s Installer. | Open **Applications → Mineville**. |

**Updates** is in the bottom-left corner of the main menu. Windows can update in place. On Mac, install 5.0.2 Beta or newer manually once. For compatible releases, choose **Update & restart**. If an update requires a new installer, choose **Get Mac installer** or **Cancel**. Back up your worlds and quit Mineville before running the installer.

**Mineville is in active beta development.** You may encounter bugs. Press **Esc** and choose **Save** or **Save & Quit** to keep your progress. Back up your worlds before updating.

<p align="center"><img width="72%" alt="Mining village with wooden houses around a central mine shaft" src="https://github.com/user-attachments/assets/df82c6eb-e8da-41dd-95c5-cbef27f4f4e6" /></p>

## Check your download

<details>
<summary>Compare the SHA-256 checksum on Windows or Mac</summary>

Download from [Mineville Releases](https://github.com/duskybacon-lab/Mineville-Releases/releases/latest). Open [SHA256SUMS.txt](https://github.com/duskybacon-lab/Mineville-Releases/releases/latest/download/SHA256SUMS.txt) for the same release. If you saved the installer in Downloads, run the command for your device.

**Windows · PowerShell**

```powershell
Get-FileHash "$HOME\Downloads\Mineville-Setup.exe" -Algorithm SHA256
```

**Mac · Terminal**

```sh
shasum -a 256 "$HOME/Downloads/Mineville-Setup.pkg"
```

Compare all 64 characters with the entry for your installer. Uppercase and lowercase are equivalent. If the values differ, don’t run the file. A match confirms you have the published file. It doesn’t establish who wrote it or guarantee it’s safe.

[Microsoft’s SmartScreen guide](https://learn.microsoft.com/windows/apps/package-and-deploy/smartscreen-reputation) · [Apple’s guide to opening apps safely](https://support.apple.com/en-us/102445)

</details>

<details>
<summary>Development and credits</summary>

Built with Godot 4.

The menu features sunset artwork by Keksuccino from *Wildwood Title Screen*, snowy mountains by [ray_d_ash](https://ray-d-ash.itch.io/free-mountains-and-lake-art) and the [Jersey 10](https://github.com/google/fonts/tree/main/ofl/jersey10) font. Mineville uses Acaitart’s [Good Vibes](https://github.com/Phyronnaz/VoxelAssets/tree/master/GoodVibes) textures under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with changes to grass and foliage colours. See `licenses` and `online` in the Windows installation, or `Contents/Resources/licenses` inside the Mac app.

</details>

## Licence and copyright

**© 2026 DuskyBacon. All rights reserved.**

Mineville is free to play for personal use. You can share the official download link and monetise videos and streams of your gameplay. Please get permission before reselling or reuploading the game. The [Mineville licence](LICENSE.md) explains these permissions and how third-party licences apply.

## Independence disclaimer

**Mineville is an independent game. It is not an official Minecraft product. Neither Mojang Studios nor Microsoft is affiliated with Mineville or has approved, sponsored or endorsed it.**

You can play Mineville without Minecraft, a Minecraft account or any Minecraft game files. Minecraft and its associated trademarks belong to their respective owners.

<sub>Mineville is a vibe-coded project. I used AI tools to help write, test and debug the game.</sub>
