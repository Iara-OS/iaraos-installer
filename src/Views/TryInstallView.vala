/*-
 * Copyright 2017–2021 elementary, Inc. (https://elementary.io)
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 */

public class Installer.TryInstallView : AbstractInstallerView {
    public signal void custom_step ();

    construct {
        var type_image = new Gtk.Image.from_resource ("/io/elementary/installer/iaraos.svg") {
            pixel_size = 128
        };
        type_image.add_css_class ("brand-icon");

        title = _("Welcome to IaraOS");

        var type_label = new Gtk.Label (title);

        // Force the user to make a conscious selection, not spam "Next"
        var no_selection = new Gtk.CheckButton () {
            active = true
        };

        var demo_button = new InstallTypeButton (
            _("Explore First"),
            "dialog-question",
            _("Open a temporary IaraOS session. Nothing is saved, and your current system stays untouched.")
        ) {
            group = no_selection
        };

        var clean_install_button = new InstallTypeButton (
            _("Install IaraOS"),
            "edit-clear",
            _("Erase the selected drive and set up a fresh, polished IaraOS desktop.")
        ) {
            group = no_selection
        };

        var custom_button = new InstallTypeButton (
            _("Customize Installation"),
            "system-run",
            _("Choose partitions manually for advanced layouts, dual-boot setups, or separate data volumes.")
        ) {
            group = no_selection
        };

        var type_box = new Gtk.Box (VERTICAL, 6) {
            valign = CENTER,
            vexpand = true
        };
        type_box.append (demo_button);
        type_box.append (clean_install_button);
        type_box.append (new Gtk.Separator (Gtk.Orientation.HORIZONTAL));
        type_box.append (custom_button);

        var type_scrolled = new Gtk.ScrolledWindow () {
            child = type_box,
            hscrollbar_policy = NEVER,
            propagate_natural_height = true
        };

        title_area.append (type_image);
        title_area.append (type_label);

        content_area.append (type_scrolled);

        var back_button = new Gtk.Button.with_label (_("Back")) {
            action_name = "win.back"
        };

        var next_button = new Gtk.Button.with_label (_("Next")) {
            sensitive = false
        };
        next_button.add_css_class (Granite.CssClass.SUGGESTED);

        action_box_end.append (back_button);
        action_box_end.append (next_button);

        demo_button.toggled.connect (() => {
            if (demo_button.active) {
                next_button.label = demo_button.title;
                next_button.sensitive = true;
            }
        });

        clean_install_button.toggled.connect (() => {
            if (clean_install_button.active) {
                next_button.label = clean_install_button.title;
                next_button.sensitive = true;
            }
        });

        custom_button.toggled.connect (() => {
            if (custom_button.active) {
                next_button.label = _("Customize Installation");
                next_button.sensitive = true;
            }
        });

        next_button.clicked.connect (() => {
            if (demo_button.active) {
                Utils.demo_mode ();
            } else if (clean_install_button.active) {
                next_step ();
            } else if (custom_button.active) {
                custom_step ();
            }
        });
    }
}
