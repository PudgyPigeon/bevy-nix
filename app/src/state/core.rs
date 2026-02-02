#![allow(dead_code)]

use bevy::prelude::*;

// Enum that will be used as a global state for the game
// TitleScreen is set as default initialization
#[derive(Clone, Copy, Default, Eq, PartialEq, Debug, Hash, States)]
pub enum GameState {
    #[default]
    Splash, // Startup Screens and logos
    TitleScreen, // Menu to enter new game or settings etc
    Gameplay,    // Enter the game
    ShutDown,    // ShutDown
}

#[derive(States, Default, Debug, Clone, Copy, Eq, PartialEq, Hash)]
pub enum MenuState {
    #[default]
    Disabled, // No menu is showing
    MainMenu, // Root main menu/title screen
    Settings,
    SettingsDisplay,
    SettingsSound,
}

pub struct GameStatePlugin;

impl Plugin for GameStatePlugin {
    fn build(&self, app: &mut App) {
        app.init_state::<GameState>();
    }
}
