# 3dprinter-addons
Addons for Home-Assistant, related to 3D printing.

## Install

You can use the following button to add the repository to your Home Assistant instance.

[![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fbotblake%2Fha-3dprinter-addons)

The current images support amd64 and aarch64. The fork is a separate add-on
repository: back up and migrate any existing add-on data before switching.

## Publishing

The Build add-ons workflow tests pull requests and publishes changed add-ons
to GHCR on pushes to `main`. It can also be run manually for one or all add-ons.
New GHCR packages must be made public in their package settings before Home
Assistant can pull them without authentication. Package access must allow this
repository's Actions workflow to publish updates.

## Addons

### 3DPrinter-OctoPrint

OctoPrint, plain and simple.

### 3DPrinter-Remote

Run OctoPrint on a different machine from the printer.

### Camera-mjpg-streamer

Stream from camera.
