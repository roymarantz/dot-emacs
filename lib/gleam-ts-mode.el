(use-package gleam-ts-mode :straight t
  :mode (rx ".gleam" eos)
  :after (:all tree-sitter tree-sitter-langs)
)
