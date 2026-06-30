(use-package gleam-ts-mode
  :straight t
  :mode (rx ".gleam" eos)
  :after (:all tree-sitter tree-sitter-langs eglot)
  :config
  (add-to-list 'eglot-server-programs
               '(gleam-ts-mode . ("gleam" "lsp")))
  (add-to-list 'auto-mode-alist '("\\.gleam$" . gleam-ts-mode))
  ;; (add-hook 'gleam-ts-mode-hook
  ;;           (lambda ()
  ;;             (add-hook 'before-save-hook 'gleam-ts-format nil t)))
)
