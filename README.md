# Custom Admin CMD - by y0ungho

A stylized, optimized, and modern Windows Command Prompt (CMD) interface. This script wraps the native Windows command processor into a clean design with useful built-in features while maintaining full administrative capabilities.

## Features

* ** Automatic Admin Check:** Automatically relaunches itself with elevated privileges if opened normally (triggers UAC prompt).
* ** Custom Design & ASCII Art:** Features a modern boot sequence with system initialization and a personalized `y0ungho` header.
* ** Intelligent Execution Engine:** Supports all native CMD commands, including complex chainings (`&&`), pipes (`|`), and file redirections (`>`), without crashing.
* ** Dynamic Prompt:** Displays the current directory path cleanly in the header area. Directory changes (`cd`) and drive switches (e.g., `D:`) execute flawlessly within the main process.
* ** Integrated System Tools:**
    * `sysinfo` - Displays OS build, CPU cores, RAM usage, and system uptime in a compact layout.
    * `ip` - Lists all active network interfaces, IPv4/IPv6 addresses, and the default gateway.
    * `clear` / `cls` - Clears the screen and cleanly redraws the custom interface.
* ** Custom Exit:** Closes instantly when typing `bye`, `exit`, or `quit`, displaying a personalized goodbye message.

## Installation & Usage

1. Copy the code from the `y0ungho_cmd.bat` file.
2. Create a new text file on your PC and name it `y0ungho_cmd.bat` (ensuring the `.bat` extension is applied).
3. Paste the code into the file and save it.
4. Double-click the file to launch your new terminal.

## License
This project is open-source. Feel free to modify and customize it to your liking!
