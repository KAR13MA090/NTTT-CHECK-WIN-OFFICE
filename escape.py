import re

lines = [
"███╗   ██╗████████╗████████╗████████╗ ",
"████╗  ██║╚══██╔══╝╚══██╔══╝╚══██╔══╝ ",
"██╔██╗ ██║   ██║      ██║      ██║     ",
"██║╚██╗██║   ██║      ██║      ██║  ",
"██║ ╚████║   ██║      ██║      ██║     ",
"╚═╝  ╚═══╝   ╚═╝      ╚═╝      ╚═╝   "
]

escaped_lines = []
for line in lines:
    # Escape Batch special characters: ^, |, <, >, &
    escaped = ""
    for char in line:
        if char in ['^', '|', '<', '>', '&']:
            escaped += '^' + char
        else:
            escaped += char
    escaped_lines.append(f"echo {escaped}")

with open("test.bat", "w", encoding="utf-8") as f:
    f.write("@echo off\nchcp 65001 >nul\n")
    for el in escaped_lines:
        f.write(el + "\n")
