# aarch64-darwin-llama-cpp

```
nix run github:ontouchstart/aarch64-darwin-llama-cpp -- cli -hf ggml-org/gemma-4-12B-it-GGUF:Q8_0


Loading model...  

▄▄ ▄▄
██ ██
██ ██  ▀▀█▄ ███▄███▄  ▀▀█▄    ▄████ ████▄ ████▄
██ ██ ▄█▀██ ██ ██ ██ ▄█▀██    ██    ██ ██ ██ ██
██ ██ ▀█▄██ ██ ██ ██ ▀█▄██ ██ ▀████ ████▀ ████▀
                                    ██    ██
                                    ▀▀    ▀▀

build      : b11669-620d222
model      : ggml-org/gemma-4-12B-it-GGUF:Q8_0
ftype      : Q8_0
modalities : text, vision, audio, video

available commands:
  /exit or Ctrl+C     stop or exit
  /regen              regenerate the last response
  /clear              clear the chat history
  /read <file>        add a text file
  /glob <pattern>     add text files using globbing pattern
  /image <file>       add an image file
  /audio <file>       add an audio file
  /video <file>       add a video file

```

> /glob *  
Loaded text from '/Users/sam/github/ontouchstart/aarch64-darwin-llama-cpp/flake.lock'
Loaded text from '/Users/sam/github/ontouchstart/aarch64-darwin-llama-cpp/Makefile'
Loaded text from '/Users/sam/github/ontouchstart/aarch64-darwin-llama-cpp/0'
Loaded text from '/Users/sam/github/ontouchstart/aarch64-darwin-llama-cpp/flake.nix'

> What is this?

[Start thinking]

*   `flake.lock`: Nix flake lock file (dependency tracking).
    *   `Makefile`: A simple build/run script using `nix run`.
    *   `0`: A directory/file (likely just a placeholder or artifact).
    *   `flake.nix`: The core Nix configuration file for building a package.

    *   *Description:* "llama-cpp for Apple Silicon (Metal)". This indicates the target platform (macOS with M1/M2/M3 chips) and the specific hardware acceleration (Metal API).
    *   *Inputs:* Uses `nixpkgs` from the master branch.
    *   *The Derivation (The build process):*
        *   It fetches the `llama.cpp` source code from GitHub (version `v1.0.0`).
        *   It handles Node.js dependencies (for the UI/tools part of `llama.cpp`).
        *   It defines a list of `cmakeFlags`. Key flags:
            *   `GGML_METAL=ON`: Enables Apple's Metal framework for GPU acceleration.
            *   `GGML_OPENSSL=ON`: Enables SSL support.
            *   `GGML_BACKEND_DL=ON`: Enables some specific backend features.
            *   `LLAMA_BUILD_SERVER=ON`: Builds the `llama-server` (an API server for LLMs).
            *   `__ARM_FEATURE_DOTPROD=1`: Optimization for ARM architectures.
        *   *Build Steps:* It uses `cmake` and `ninja` to build the project.
        *   *Post-Installation:* It installs bash completion for the `llama-server` command.

    *   It's a **Nix configuration** designed to compile and run **`llama.cpp`** (a popular C++ library for running Large Language Models like Llama, Mistral, and Gemma) specifically optimized for **Apple Silicon Macs** (M1, M2, M3 chips).

    *   *Key Components:*
        1.  *The Project:* `llama.cpp`.
        2.  *The Tool:* Nix (a functional package manager).
        3.  *The Target:* macOS (aarch64) with Metal support.
        4.  *The Specifics:* It builds the server component (`llama-server`) and sets up the environment so the user can run it easily.

    *   The user provides a `Makefile`.
    *   The commands `cli` and `serve` use `nix run .`.
    *   This means the user can just type `make cli` to run the model via the command line or `make serve` to start a local web server for the model.

    *   What is it? A Nix build configuration.
    *   What does it do? Compiles `llama.cpp`.
    *   Why is it special? It targets Apple Silicon/Metal.
    *   How do you use it? Using the `Makefile`.
[End thinking]

This is a **Nix configuration** (specifically a Nix Flake) designed to compile and run **`llama.cpp`**—a popular C++ library for running Large Language Models (LLMs) like Llama, Mistral, and Gemma—optimized specifically for **Apple Silicon Macs** (M1, M2, M3 chips).

Here is a breakdown of what each file is doing:

### 1. The Goal: `llama.cpp` on Mac
The primary purpose of this code is to take the source code of `llama.cpp` and build it with **Metal support**. Metal is Apple’s hardware acceleration framework, which allows the model to run on the Mac's GPU instead of just the CPU, making it much faster.

### 2. Key File Breakdowns:

*   **`flake.nix` (The Recipe):**
    *   **Source:** It downloads the `llama.cpp` source code from GitHub.
    *   **Optimization:** It sets specific `cmakeFlags`. The most important one is `-DGGML_METAL=ON`, which tells the compiler to use the Mac GPU.
    *   **Dependencies:** It manages all the necessary tools to build the software, including `cmake`, `ninja` (a fast build tool), `openssl`, and `nodejs` (used for the project's UI tools).
    *   **Server Support:** It specifically enables `-DLLAMA_BUILD_SERVER=ON`, which means it builds a web server so you can interact with the AI via an API or a web browser.

*   **`Makefile` (The Shortcuts):**
    *   This provides two easy commands for you to use:
        *   `make cli`: Runs the model directly in your terminal.
        *   `make serve`: Starts a local server for the model (allowing other apps to talk to it).
    *   It uses `nix run .`, which tells Nix to look at the `flake.nix` file, build everything automatically in a clean environment, and then execute the command.

*   **`flake.lock`:**
    *   This is an automatically generated file that ensures "reproducibility." It locks the specific versions of the software used so that if you share this folder with someone else, they will get the exact same build results you did.

### 3. How you would use this:
If you have Nix installed on your Mac, you would navigate to this folder in your terminal and run:

1.  **To chat with the model in your terminal:**
    ```bash
    make cli
    ```
2.  **To start a local server (for use with web UIs):**
    ```bash
    make serve
    ```

### Summary for a non-technical user:
This is a "build script" for a high-performance AI engine. It automates the very complicated process of downloading, compiling, and configuring the software so that it runs as fast as possible on a modern Mac.

[ Prompt: 206.6 t/s | Generation: 7.2 t/s ]
