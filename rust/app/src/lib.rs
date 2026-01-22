#![allow(dead_code)]

use bevy::app::{PluginGroup, PluginGroupBuilder};
// use bevy::prelude::*;

mod camera;
mod splash;
mod state;
// pub mod menu;

pub struct GamePlugins;

impl PluginGroup for GamePlugins {
    fn build(self) -> PluginGroupBuilder {
        PluginGroupBuilder::start::<Self>()
            .add(camera::CameraPlugin)
            .add(state::StatePlugin)
            .add(splash::SplashPlugin)
        // .add(menu::MenuPlugin)
    }
}
