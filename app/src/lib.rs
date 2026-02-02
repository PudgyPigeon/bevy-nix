#![allow(dead_code)]
use bevy::app::{PluginGroup, PluginGroupBuilder};
#[allow(unused_imports)]
use bevy::prelude::*;

mod camera;
mod menu;
mod splash;
mod state;

pub struct GamePlugins;

impl PluginGroup for GamePlugins {
    fn build(self) -> PluginGroupBuilder {
        PluginGroupBuilder::start::<Self>()
            .add(camera::CameraPlugin)
            .add(state::GameStatePlugin)
            .add(splash::SplashPlugin)
            .add(menu::MenuPlugin)
    }
}
