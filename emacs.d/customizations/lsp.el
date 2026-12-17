;;; lsp.el --- Built-in Eglot LSP and Flymake diagnostics -*- lexical-binding: t; -*-

;;; Commentary:
;; Configures Emacs's built-in LSP client (`eglot') and diagnostics (`flymake').

;;; Code:

(defun my/eglot-ensure-when (executables)
  "Enable `eglot' if any server in EXECUTABLES is available on `exec-path'."
  (when (seq-some #'executable-find executables)
    (eglot-ensure)))

(use-package eglot
  :ensure nil
  :custom
  (eglot-autoshutdown t)
  (eglot-sync-connect nil)
  :bind (:map eglot-mode-map
              ("C-c l r" . eglot-rename)
              ("C-c l a" . eglot-code-actions)
              ("C-c l f" . eglot-format)
              ("C-c l d" . eldoc)))

(use-package flymake
  :ensure nil
  :bind (:map flymake-mode-map
              ("M-n" . flymake-goto-next-error)
              ("M-p" . flymake-goto-prev-error)))

(provide 'lsp)
;;; lsp.el ends here
