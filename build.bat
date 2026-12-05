cd /d "%~dp0"
hugo
rclone copy public w-risc:public_html --config "%USERPROFILE%\docs\tools\rclone.conf"
