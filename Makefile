cli:;nix run github:ontouchstart/aarch64-darwin-llama-cpp -- cli -hf ggml-org/gemma-4-12B-it-GGUF:Q8_0 --spec-type draft-mtp --flash-attn on --reasoning on --reasoning-effort max 
serve:;nix run github:ontouchstart/aarch64-darwin-llama-cpp -- serve -hf ggml-org/gemma-4-12B-it-GGUF:Q8_0 --spec-type draft-mtp --flash-attn on --reasoning on --reasoning-effort max 
