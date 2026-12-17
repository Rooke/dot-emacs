;;; setup-rust.el --- Rust configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; `rust-mode' (which includes Cargo commands) plus Eglot (`rust-analyzer').

;;; Code:

(require 'lsp)

(defun my/rust-mode-setup ()
  "Enable Eglot when `rust-analyzer' is installed."
  (my/eglot-ensure-when '("rust-analyzer")))

(use-package rust-mode
  :hook ((rust-mode . my/rust-mode-setup)
         (rust-ts-mode . my/rust-mode-setup)))

(provide 'setup-rust)
;;; setup-rust.el ends here
