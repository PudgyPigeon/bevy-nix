use bevy::prelude::*;
use bevy::window::{PresentMode, WindowTheme};

/// Configures the primary window settings for WSLg compatibility
pub fn get_window_config() -> WindowPlugin {
    WindowPlugin {
        primary_window: Some(Window {
            title: "I am a window!".into(),
            name: Some("bevy.app".into()),
            // Use integers (u32) here. Bevy's WindowResolution doesn't
            // implement From<(f32, f32)>, only From<(u32, u32)>.
            resolution: (1920, 1080).into(),
            present_mode: PresentMode::AutoVsync,
            fit_canvas_to_parent: true,
            prevent_default_event_handling: false,
            window_theme: Some(WindowTheme::Dark),
            enabled_buttons: bevy::window::EnabledButtons {
                maximize: false,
                ..Default::default()
            },
            // Note: Since visible is false, ensure you have a system that
            // calls window.visible = true after the first frame!
            visible: false,
            ..default()
        }),
        ..default()
    }
}
