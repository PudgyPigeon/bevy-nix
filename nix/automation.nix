{ pkgs, app }:

let 
  # --- Shared Colors & Setup ---
  setup-env = ''
    RED='\033[0;31m'
    GREEN='\033[0;32m'
    BLUE='\033[0;34m'
    YELLOW='\033[1;33m'
    NC='\033[0m'

    START_TIME=$SECONDS
    trap 'echo -e "\n💥 ''${RED}Pipeline failed after $(( SECONDS - START_TIME ))s''${NC}"; exit 1' ERR
  '';

  common-ci = ''
    set -e 
    trap 'echo -e "💥 ''${RED}Pipeline failed after $(( SECONDS - START_TIME ))s''${NC}"' ERR

    START_TIME=$SECONDS
    
    echo "--------------------------------------------------"
    echo "🎮 BEVY PROJECT: LOCAL CI & DEV RUNNER"
    echo "--------------------------------------------------"

    # ANSI Color codes
    YELLOW='\033[1;33m'
    RED='\033[0;31m'
    GREEN='\033[0;32m'
    BLUE='\033[0;34m'
    NC='\033[0m'

    echo -e "''${YELLOW}▶ Starting Local CI Pipeline...''${NC}"

    echo -e "🎨 ''${BLUE}[1/4] Running rustfmt...''${NC}"
    ${pkgs.rustfmt}/bin/cargo-fmt fmt --manifest-path rust/app/Cargo.toml

    echo -e "🔍  ''${BLUE}[2/4] Running Clippy...''${NC}"
    ${pkgs.clippy}/bin/cargo-clippy clippy --manifest-path rust/app/Cargo.toml -- -D warnings

    echo -e "🧪🏗️ ''${BLUE}[3/4] Running Unit Tests...''${NC}"
    ${pkgs.cargo}/bin/cargo test --manifest-path rust/app/Cargo.toml

    ELAPSED=$(( SECONDS - START_TIME ))
    echo -e "✅ ''${GREEN}CI Passed in ''${ELAPSED}s''${NC}"
  '';

  dev-script = pkgs.writeShellScriptBin "dev" ''
    set -e
    ${common-ci}

    echo -e "🚀 ''${YELLOW}[4/4] Launching Bevy App...''${NC}"
    ${pkgs.cargo}/bin/cargo run \
        --manifest-path rust/app/Cargo.toml \
        --features bevy/dynamic_linking

  '';
  # test-build
  # prod-build
in
{
  inherit dev-script;
}