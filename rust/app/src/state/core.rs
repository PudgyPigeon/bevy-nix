#![allow(dead_code)]

use bevy::prelude::*;

// Enum that will be used as a global state for the game
// TitleScreen is set as default initialization
#[derive(Clone, Copy, Default, Eq, PartialEq, Debug, Hash, States)]
pub enum AppState {
    #[default]
    Splash, // Startup Screens and logos
    Title,    // Menu to enter new game or settings etc
    Gameplay, // Enter the game
    ShutDown, // ShutDown
}

#[derive(States, Default, Debug, Clone, Copy, Eq, PartialEq, Hash)]
pub enum MenuState {
    #[default]
    Disabled, // No menu is showing
    Pause,         // The standard Pause screen (Resume, Settings, Quit)
    MainSettings,  // Settings opened from the Main Menu
    PauseSettings, // Settings opened from inside the Game
}

pub struct StatePlugin;

impl Plugin for StatePlugin {
    fn build(&self, app: &mut App) {
        app.init_state::<AppState>();
    }
}
