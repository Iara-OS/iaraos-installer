# IaraOS Installer

![Screenshot](data/screenshot-progress.png?raw=true)

A polished, step-by-step installer for IaraOS. It keeps the proven installer
flow from the Pantheon ecosystem while replacing the user-facing experience
with IaraOS branding, clearer recovery copy, and safer install decisions.

The current application and daemon IDs still use `io.elementary.installer` for
compatibility with existing installer sessions, resources, and backend wiring.
Do not rename those IDs casually; migrate them only with a coordinated session,
daemon, AppStream, and packaging transition.

## IaraOS Direction

- Present IaraOS as the installed operating system, not as an elementary OS
  skin.
- Default to the Wayland/Pantheon session and keep X11 paths as compatibility
  support only.
- Keep destructive operations explicit: users should know what disk will be
  erased, what can be retried, and when the live session remains safe.
- Keep the UI modular so partitioning, driver selection, recovery, and future
  permission/admin flows can evolve independently.

## Building, Testing, and Installation

You'll need the following dependencies:

 - meson
 - desktop-file-utils
 - gettext
 - gparted
 - libgnomekbd-dev
 - libgranite-7-dev >=7.7.0
 - libgtk-4-dev >=4.14
 - libgee-0.8-dev
 - libadwaita-1-dev >=1.4.0
 - libjson-glib-dev
 - libpantheon-wayland-1-dev
 - libpwquality-dev
 - libxkbregistry-dev
 - [distinst](https://github.com/pop-os/distinst/)
 - valac

Run `meson build` to configure the build environment. Change to the build directory and run `ninja test` to build and run automated tests.

    meson build --prefix=/usr
    cd build
    ninja test

To install, use `ninja install`, then execute with `io.elementary.installer`.
Listing drives and installing require the installer daemon because these steps
write to disks and system boot configuration.

    sudo ninja install
    io.elementary.installer

You can also use `--test` mode for development to disable destructive behaviors like installing, restarting, and shutting down:

    io.elementary.installer --test

For debug messages, set the `G_MESSAGES_DEBUG` environment variable, e.g. to `all`:

    G_MESSAGES_DEBUG=all io.elementary.installer
