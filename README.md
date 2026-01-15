# GOG Fallout Docker
Using this project you can run Fallout 1 from GOG within a Docker environment. Tested on Ubuntu 22 in Xorg environment.

## Steps to install and run
1. Download *setup_fallout_2.1.0.18.exe* from GOG account. Do not download the GOG Galaxy installer!
2. Build Docker image `docker build -t gog-fallout .`
3. Run installer `./fallout_installer.sh`. After pressing Launch it won't do anything and that's a correct behavior.
4. Run configurator `./fallout_config.sh` to enable high-resolution mode and set the desired resolution.
5. Run the game `./fallout_launcher.sh`

Data is stored to named volume *fallout_data*. To remove the Docker volume type `docker volume rm fallout_data`.
