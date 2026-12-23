use gettextrs::gettext;
use relm4::{
    ComponentParts, ComponentSender, SimpleComponent, adw,
    gtk::{
        self,
        prelude::{ButtonExt, WidgetExt},
    },
};

pub struct AppErrorModel {
    error: AppError,
}

#[derive(Debug, PartialEq, Eq, Clone)]
pub enum AppError {
    NoInternet,
    PackageDbFetch,
    PackageDbFile,
    SQL,
    AppStreamData,
}

// TODO: replace function values with more meaningful ones
impl AppError {
    fn get_icon_name(&self) -> String {
        match self {
            AppError::NoInternet => "horizontal-arrows-disabled-symbolic".to_string(),
            AppError::PackageDbFetch => "forbidden-symbolic".to_string(),
            AppError::PackageDbFile => "forbidden-symbolic".to_string(),
            AppError::SQL => "forbidden-symbolic".to_string(),
            AppError::AppStreamData => "forbidden-symbolic".to_string(),
        }
    }

    fn get_title(&self) -> String {
        match self {
            AppError::NoInternet => gettext("No internet connection"),
            AppError::PackageDbFetch => gettext("Could not fetch packages database."),
            AppError::PackageDbFile => gettext("Could not connect to packages database."),
            AppError::SQL => gettext("Unknown error"),
            AppError::AppStreamData => gettext("No AppStream data"),
        }
    }

    fn get_description(&self) -> String {
        match self {
            AppError::NoInternet => gettext("Please connect to the internet"),
            AppError::PackageDbFetch => gettext("Check your network for restrictions."),
            AppError::PackageDbFile => gettext("Packages database is corrupted or does not exist."),
            AppError::SQL => gettext("An unknown error occurred."),
            AppError::AppStreamData => gettext("Check if Software Center is installed correctly."),
        }
    }

    fn get_button_label(&self) -> Option<String> {
        match self {
            AppError::NoInternet => Some(gettext("Refresh")),
            AppError::PackageDbFetch => Some(gettext("Retry")),
            AppError::PackageDbFile => Some(gettext("Retry")),
            AppError::SQL => None,
            AppError::AppStreamData => None,
        }
    }
}

#[derive(Debug)]
pub enum AppErrorInput {
    SetError(AppError),
}

#[derive(Debug)]
pub enum AppErrorOutput {
    Retry,
}

#[relm4::component(pub)]
impl SimpleComponent for AppErrorModel {
    type Input = AppErrorInput;
    type Output = AppErrorOutput;
    type Init = ();

    view! {
        #[root]
        adw::StatusPage {
            #[watch]
            set_icon_name: Some(&model.error.get_icon_name()),
            #[watch]
            set_title: &model.error.get_title(),
            #[watch]
            set_description: Some(&model.error.get_description()),
            gtk::Button {
                add_css_class: "pill",
                set_halign: gtk::Align::Center,
                set_icon_name: "arrow-circular-top-right-symbolic",
                #[watch]
                set_label: &model.error.get_button_label().unwrap_or_default(),
                #[watch]
                set_visible: model.error.get_button_label().is_some(),
                connect_clicked[sender] => move |_| {
                    sender.output_sender().emit(AppErrorOutput::Retry);
                },
            },
        },
    }

    fn init(
        _init: Self::Init,
        root: Self::Root,
        sender: ComponentSender<Self>,
    ) -> ComponentParts<Self> {
        let model = Self {
            error: AppError::NoInternet,
        };

        let widgets = view_output!();

        ComponentParts { model, widgets }
    }

    fn update(&mut self, message: Self::Input, _sender: ComponentSender<Self>) {
        match message {
            AppErrorInput::SetError(error) => self.error = error,
        }
    }
}
