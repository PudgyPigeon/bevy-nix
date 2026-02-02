#![cfg_attr(debug_assertions, allow(dead_code), allow(unused_imports))]
mod window;

use app::GamePlugins;
use bevy::{
    prelude::*,
    render::{
        RenderPlugin,
        settings::{Backends, WgpuLimits, WgpuSettings},
    },
    window::{PresentMode, WindowTheme},
};

fn main() {
    App::new()
        .add_plugins(DefaultPlugins.set(window::get_window_config()))
        .add_plugins(GamePlugins)
        .run();
}
