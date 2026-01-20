#![allow(dead_code)]

use bevy::app::{PluginGroup, PluginGroupBuilder};
use bevy::prelude::*;

pub mod state;
// pub mod menu;
// pub mod splash;

/// The "Toolbox" that bundles everything
pub struct GamePlugins;
impl PluginGroup for GamePlugins {
    fn build(self) -> PluginGroupBuilder {
        PluginGroupBuilder::start::<Self>()
            .add(InternalCorePlugin) // Handles camera
            .add(state::StatePlugin)
        // .add(splash::SplashPlugin)
        // .add(menu::MenuPlugin)
    }
}

/// A private plugin for logic that doesn't belong in a specific folder
struct InternalCorePlugin;
impl Plugin for InternalCorePlugin {
    fn build(&self, app: &mut App) {
        app.add_systems(Startup, setup_camera);
    }
}

fn setup_camera(mut commands: Commands) {
    commands.spawn(Camera2d);
}
