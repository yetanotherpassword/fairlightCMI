#!/bin/bash
#
# Fairlight CMI IIx Emulator Setup and Launch Script
# This script automates the setup, compilation, and launching of the Fairlight CMI IIx emulator
#

set -e  # Exit on error

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MAME_DIR="$SCRIPT_DIR/mame-cmi2x-fairlight"
DISKS_DIR="$HOME/fairlight_disks"
ROMS_DIR="$MAME_DIR/roms"
DISK_ARCHIVE="$SCRIPT_DIR/Fairlight CMI IIx Disks Image.zip"

# Print colored message
print_msg() {
    local color=$1
    shift
    echo -e "${color}$@${NC}"
}

print_header() {
    echo ""
    print_msg "$BLUE" "=================================================="
    print_msg "$BLUE" "$@"
    print_msg "$BLUE" "=================================================="
    echo ""
}

print_error() {
    print_msg "$RED" "ERROR: $@"
}

print_success() {
    print_msg "$GREEN" "✓ $@"
}

print_warning() {
    print_msg "$YELLOW" "⚠ $@"
}

# Check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check prerequisites
check_prerequisites() {
    print_header "Checking Prerequisites"

    local missing_deps=()

    # Check for required commands
    for cmd in gcc g++ make unzip; do
        if command_exists "$cmd"; then
            print_success "$cmd found"
        else
            print_error "$cmd not found"
            missing_deps+=("$cmd")
        fi
    done

    # Check for SDL2
    if pkg-config --exists sdl2; then
        print_success "SDL2 development libraries found"
    else
        print_error "SDL2 development libraries not found"
        missing_deps+=("libsdl2-dev")
    fi

    # Check for SDL2_ttf
    if dpkg -l | grep -q "libsdl2-ttf-dev"; then
        print_success "SDL2_ttf development libraries found"
    else
        print_error "SDL2_ttf development libraries not found"
        missing_deps+=("libsdl2-ttf-dev")
    fi

    # Check for fontconfig
    if dpkg -l | grep -q "libfontconfig-dev"; then
        print_success "fontconfig development libraries found"
    else
        print_error "fontconfig development libraries not found"
        missing_deps+=("libfontconfig-dev")
    fi

    if [ ${#missing_deps[@]} -gt 0 ]; then
        print_error "Missing dependencies. Please install:"
        echo "sudo apt-get install -y ${missing_deps[@]}"
        exit 1
    fi

    print_success "All prerequisites met"
}

# Setup ROMs
setup_roms() {
    print_header "Setting Up ROM Files"

    if [ ! -d "$ROMS_DIR" ]; then
        mkdir -p "$ROMS_DIR"
        print_success "Created roms directory"
    fi

    local roms=("cmi2x.zip" "cmi_ankbd.zip" "cmi_mkbd.zip")
    local all_found=true

    for rom in "${roms[@]}"; do
        if [ -f "$ROMS_DIR/$rom" ]; then
            print_success "$rom already in roms directory"
        elif [ -f "$SCRIPT_DIR/$rom" ]; then
            cp "$SCRIPT_DIR/$rom" "$ROMS_DIR/"
            print_success "Copied $rom to roms directory"
        elif [ -f "$SCRIPT_DIR/mame251_roms/$rom" ]; then
            cp "$SCRIPT_DIR/mame251_roms/$rom" "$ROMS_DIR/"
            print_success "Copied $rom from mame251_roms to roms directory"
        else
            print_error "$rom not found"
            all_found=false
        fi
    done

    if [ "$all_found" = false ]; then
        print_error "Not all ROM files found. Please ensure cmi2x.zip, cmi_ankbd.zip, and cmi_mkbd.zip are available."
        exit 1
    fi

    print_success "All ROM files ready"
}

# Extract disk images
setup_disks() {
    print_header "Setting Up Disk Images"

    if [ ! -f "$DISK_ARCHIVE" ]; then
        print_error "Disk archive not found: $DISK_ARCHIVE"
        exit 1
    fi

    if [ -d "$DISKS_DIR/disks/IMD" ] && [ -n "$(ls -A "$DISKS_DIR/disks/IMD"/*.IMD 2>/dev/null)" ]; then
        print_success "Disk images already extracted"
        return
    fi

    print_msg "$YELLOW" "Extracting disk images to $DISKS_DIR..."

    mkdir -p "$DISKS_DIR"
    unzip -q -o "$DISK_ARCHIVE" -d "$DISKS_DIR/"

    # Extract the IIx IMD disk images
    if [ -f "$DISKS_DIR/disks/IMD/IIx_disks.zip" ]; then
        cd "$DISKS_DIR/disks/IMD"
        unzip -q -o IIx_disks.zip
        cd "$SCRIPT_DIR"
        print_success "Extracted IIx disk images"
    else
        print_error "IIx_disks.zip not found in archive"
        exit 1
    fi

    # List available disks
    local disk_count=$(ls -1 "$DISKS_DIR/disks/IMD"/*.IMD 2>/dev/null | wc -l)
    print_success "Found $disk_count disk images"
}

# Compile MAME
compile_mame() {
    print_header "Compiling MAME for Fairlight CMI"

    if [ ! -d "$MAME_DIR" ]; then
        print_error "MAME directory not found: $MAME_DIR"
        exit 1
    fi

    cd "$MAME_DIR"

    if [ -f "cmi" ]; then
        print_warning "CMI executable already exists"
        read -p "Recompile? (y/N): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            print_msg "$YELLOW" "Skipping compilation"
            cd "$SCRIPT_DIR"
            return
        fi
    fi

    local cores=$(nproc)
    print_msg "$YELLOW" "Starting compilation with $cores CPU cores..."
    print_msg "$YELLOW" "This may take 5-15 minutes depending on your system..."

    # Compile with optimizations
    if make SUBTARGET=cmi SOURCES=src/mame/fairlight/cmi.cpp -j"$cores" NOWERROR=1 ARCHOPTS="-march=native"; then
        print_success "Compilation successful!"

        if [ -f "cmi" ]; then
            local size=$(ls -lh cmi | awk '{print $5}')
            print_success "CMI executable created (size: $size)"
        fi
    else
        print_error "Compilation failed"
        exit 1
    fi

    cd "$SCRIPT_DIR"
}

# Find system disk
find_system_disk() {
    local disk_dir="$DISKS_DIR/disks/IMD"

    # Look for common system disk names
    for sys_disk in SYSV19.IMD SYS19.IMD SYSV18.IMD SYS18.IMD SYSTEM.IMD; do
        if [ -f "$disk_dir/$sys_disk" ]; then
            echo "$disk_dir/$sys_disk"
            return
        fi
    done

    # If not found, return first .IMD file
    local first_disk=$(ls "$disk_dir"/*.IMD 2>/dev/null | head -1)
    if [ -n "$first_disk" ]; then
        echo "$first_disk"
    else
        echo ""
    fi
}

# List available disks
list_disks() {
    print_header "Available Disk Images"

    local disk_dir="$DISKS_DIR/disks/IMD"

    if [ ! -d "$disk_dir" ]; then
        print_error "Disk directory not found: $disk_dir"
        return
    fi

    local i=1
    while IFS= read -r disk; do
        local basename=$(basename "$disk")
        printf "%2d. %s\n" "$i" "$basename"
        ((i++))
    done < <(ls -1 "$disk_dir"/*.IMD 2>/dev/null | sort)
}

# Interactive disk selection
select_disk() {
    local prompt="$1"
    local disk_dir="$DISKS_DIR/disks/IMD"

    echo ""
    print_msg "$BLUE" "$prompt"

    # Create array of disks
    local disks=()
    while IFS= read -r disk; do
        disks+=("$disk")
    done < <(ls -1 "$disk_dir"/*.IMD 2>/dev/null | sort)

    if [ ${#disks[@]} -eq 0 ]; then
        print_error "No disk images found"
        return 1
    fi

    # Display options
    local i=1
    for disk in "${disks[@]}"; do
        local basename=$(basename "$disk")
        printf "%2d. %s\n" "$i" "$basename"
        ((i++))
    done

    # Get selection
    while true; do
        read -p "Enter number (1-${#disks[@]}): " selection
        if [[ "$selection" =~ ^[0-9]+$ ]] && [ "$selection" -ge 1 ] && [ "$selection" -le ${#disks[@]} ]; then
            echo "${disks[$((selection-1))]}"
            return 0
        else
            print_error "Invalid selection. Please enter a number between 1 and ${#disks[@]}"
        fi
    done
}

# Check for MIDI devices
check_midi() {
    cd "$MAME_DIR"

    print_header "MIDI Devices"

    local midi_output=$(./cmi --listmidi 2>/dev/null | grep -A 100 "MIDI input ports:" || true)

    if [ -z "$midi_output" ] || [ "$(echo "$midi_output" | wc -l)" -le 1 ]; then
        print_warning "No MIDI devices detected"
        echo ""
        cd "$SCRIPT_DIR"
        return 1
    else
        echo "$midi_output"
        echo ""
        cd "$SCRIPT_DIR"
        return 0
    fi
}

# Launch the emulator
launch_emulator() {
    print_header "Launching Fairlight CMI IIx Emulator"

    cd "$MAME_DIR"

    if [ ! -f "cmi" ]; then
        print_error "CMI executable not found. Please compile first."
        exit 1
    fi

    # Find system disk
    local sys_disk=$(find_system_disk)
    if [ -z "$sys_disk" ]; then
        print_error "No system disk found"
        exit 1
    fi

    print_msg "$YELLOW" "System disk: $(basename "$sys_disk")"

    # Select preset disk
    local preset_disk=$(select_disk "Select a preset/voices disk for floppy 2:")

    # Check for MIDI
    local midi_device=""
    if check_midi; then
        read -p "Enter MIDI device name (or press Enter to skip): " midi_device
    fi

    # Build command
    local cmd="./cmi cmi2x -mouse -flop1 \"$sys_disk\" -flop2 \"$preset_disk\""

    if [ -n "$midi_device" ]; then
        cmd="$cmd -midiin1 \"$midi_device\""
    fi

    # Add video and sound options
    cmd="$cmd -video opengl -sound sdl"

    print_header "Starting Emulator"
    print_msg "$YELLOW" "Command: $cmd"
    echo ""
    print_msg "$GREEN" "CONTROLS:"
    print_msg "$GREEN" "  Tab - MAME menu"
    print_msg "$GREEN" "  F1-F5 - Home, Set, Add, Sub, Clear"
    print_msg "$GREEN" "  ESC (hold) - Exit"
    print_msg "$GREEN" "  F12 - Screenshot"
    echo ""
    print_msg "$YELLOW" "Starting in 3 seconds..."
    sleep 3

    # Launch
    eval $cmd

    cd "$SCRIPT_DIR"
}

# Main menu
show_menu() {
    clear
    print_header "Fairlight CMI IIx Emulator Setup & Launch Script"

    echo "1. Full Setup (Check deps, setup ROMs, extract disks, compile)"
    echo "2. Compile MAME only"
    echo "3. Launch Emulator"
    echo "4. List available disk images"
    echo "5. Check MIDI devices"
    echo "6. Quick launch (default disks)"
    echo "7. Exit"
    echo ""
}

# Quick launch with defaults
quick_launch() {
    cd "$MAME_DIR"

    if [ ! -f "cmi" ]; then
        print_error "CMI executable not found. Run full setup first."
        return
    fi

    local sys_disk=$(find_system_disk)
    if [ -z "$sys_disk" ]; then
        print_error "No system disk found"
        return
    fi

    # Find a voices/preset disk
    local preset_disk=$(ls "$DISKS_DIR/disks/IMD"/*VOICE*.IMD 2>/dev/null | head -1)
    if [ -z "$preset_disk" ]; then
        preset_disk=$(ls "$DISKS_DIR/disks/IMD"/*.IMD 2>/dev/null | grep -v "$(basename "$sys_disk")" | head -1)
    fi

    print_msg "$GREEN" "Quick launching with:"
    print_msg "$GREEN" "  System: $(basename "$sys_disk")"
    print_msg "$GREEN" "  Preset: $(basename "$preset_disk")"
    echo ""

    ./cmi cmi2x -mouse -flop1 "$sys_disk" -flop2 "$preset_disk" -video opengl -sound sdl

    cd "$SCRIPT_DIR"
}

# Main function
main() {
    if [ "$1" = "--auto" ]; then
        # Automated full setup
        check_prerequisites
        setup_roms
        setup_disks
        compile_mame
        print_success "Setup complete!"
        echo ""
        read -p "Launch emulator now? (Y/n): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Nn]$ ]]; then
            launch_emulator
        fi
        exit 0
    fi

    if [ "$1" = "--launch" ]; then
        launch_emulator
        exit 0
    fi

    if [ "$1" = "--quick" ]; then
        quick_launch
        exit 0
    fi

    # Interactive menu
    while true; do
        show_menu
        read -p "Select option: " choice

        case $choice in
            1)
                check_prerequisites
                setup_roms
                setup_disks
                compile_mame
                print_success "Full setup complete!"
                read -p "Press Enter to continue..."
                ;;
            2)
                compile_mame
                read -p "Press Enter to continue..."
                ;;
            3)
                launch_emulator
                ;;
            4)
                list_disks
                read -p "Press Enter to continue..."
                ;;
            5)
                check_midi
                read -p "Press Enter to continue..."
                ;;
            6)
                quick_launch
                ;;
            7)
                print_msg "$GREEN" "Goodbye!"
                exit 0
                ;;
            *)
                print_error "Invalid option"
                sleep 1
                ;;
        esac
    done
}

# Run main function
main "$@"
