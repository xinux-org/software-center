use relm4::{
    Component, ComponentParts, ComponentSender, RelmWidgetExt, adw,
    gtk::{self, prelude::*},
};

#[derive(Debug)]
pub struct ScreenshotsPage {}

#[derive(Debug)]
pub enum ScreenshotsInput {}

#[derive(Debug)]
pub enum ScreenshotsOutput {}

// pub struct ScreenshotsInit {}

#[relm4::component(pub)]
impl Component for ScreenshotsPage {
    type CommandOutput = ();
    type Input = ScreenshotsInput;
    type Output = ScreenshotsOutput;
    type Init = ();

    view! {
        #[root]
        gtk::Overlay {
            gtk::Box {
                set_orientation: gtk::Orientation::Vertical,
                add_css_class: "background",
                adw::HeaderBar {},
                gtk::Box {
                    set_orientation: gtk::Orientation::Vertical,
                    set_halign: gtk::Align::Center,
                    set_valign: gtk::Align::Center,
                    set_vexpand: true,
                    gtk::Picture {
                        set_content_fit: gtk::ContentFit::Contain,
                        set_filename: Some("/home/dyrbk/.cache/nix-software-center/screenshots/754d19a80c8df44f65ba1e174afc76714d4f51f54fa15109370133726b601afa_full.png"),
                    },
                },
            },
            add_overlay = &gtk::Revealer {
                set_transition_type: gtk::RevealerTransitionType::Crossfade,
                set_reveal_child: true,
                set_halign: gtk::Align::Center,
                set_valign: gtk::Align::End,
                set_margin_all: 16,
                gtk::Box {
                    add_css_class: "toolbar",
                    add_css_class: "osd",
                    gtk::Label {
                        set_label: "Long ass description for screenshot",
                    },
                },
            },
            add_overlay = &gtk::Revealer {
                set_transition_type: gtk::RevealerTransitionType::Crossfade,
                set_reveal_child: true,
                set_halign: gtk::Align::Start,
                set_valign: gtk::Align::End,
                set_margin_all: 16,
                gtk::Box {
                    set_spacing: 8,
                    gtk::Button {
                        add_css_class: "osd",
                        set_icon_name: "left-symbolic",
                    },
                    gtk::Button {
                        add_css_class: "osd",
                        set_icon_name: "right-symbolic",
                    },
                },
            },
        },
    }

    fn init(
        init: Self::Init,
        root: Self::Root,
        sender: ComponentSender<Self>,
    ) -> ComponentParts<Self> {
        let model = ScreenshotsPage {};
        let widgets = view_output!();
        ComponentParts { model, widgets }
    }

    fn update(&mut self, message: Self::Input, sender: ComponentSender<Self>, _root: &Self::Root) {
        match message {}
    }
}
