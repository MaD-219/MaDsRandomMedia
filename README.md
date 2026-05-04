# MaDsRandomMedia

**MaDsRandomMedia** is a World of Warcraft addon designed to provide "Randomized Sound" options to other addons that utilize the `LibSharedMedia-3.0` library (LSM).

When an addon (like BigWigs, Plater, etc.) requests to play one of the random sound categories provided by this addon, MaDsRandomMedia dynamically intercepts the request and plays a randomly selected sound file from its internal pool.

## Features

- Provides "Randomized Sound" options in any addon supporting `LibSharedMedia-3.0`.
- Supports sub-categories (e.g., "Random Victory Sound", "Random Wipe Sound") simply by organizing sound files into folders.
- Comes with a PowerShell script to easily update the addon when you add or remove custom sounds.

## Installation

1. Download the latest release or clone this repository.
2. Ensure the main folder is named exactly `MaDsRandomMedia`.
3. Place the `MaDsRandomMedia` folder into your World of Warcraft addons directory:
   `World of Warcraft\_retail_\Interface\AddOns\`
4. Launch World of Warcraft.
5. In the character selection screen, click the **AddOns** button in the bottom left corner and make sure **MaDsRandomMedia** is enabled.

*Note:* This addon relies on `LibSharedMedia-3.0`. You must have another addon installed and enabled that provides this library (e.g Details!, etc., which usually bundle it).

## Adding Your Own Sounds

You can easily customize the random sounds this addon plays by adding your own `.mp3` or `.ogg` files.

1. Open the `MaDsRandomMedia/Sounds/` directory.
2. **Default Random Category:** Place audio files directly in the `Sounds/` directory. These will play when "Randomized Sound" is selected in-game.
3. **Custom Categories:** Create subfolders inside `Sounds/` (e.g., `Sounds/Victory/`). Any files placed in a subfolder will create a new category named **"Random [Folder Name] Sound"** (e.g., "Random Victory Sound").
4. **Update the Addon:** After adding, moving, or removing sound files or folders, you **must** run the `Update-Sounds.ps1` PowerShell script located in the addon's root directory. 
   - Right-click `Update-Sounds.ps1` and select **Run with PowerShell**.
   - This script automatically scans your sounds and updates the addon to recognize them.

## Usage in Game

1. Open an addon that supports LibSharedMedia sounds (e.g., BigWigs).
2. Go to the sound settings for an aura or alert.
3. Open the sound dropdown menu.
4. Look for and select **Randomized Sound** (or your custom categories like **Random Victory Sound**).
5. Whenever that addon triggers the sound, MaDsRandomMedia will randomly select and play one of the files from the corresponding folder.
