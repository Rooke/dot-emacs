;;; setup-python.el --- Python configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Built-in `python-mode' with Eglot LSP when a Python language server is
;; installed (e.g., basedpyright, pyright, pylsp, ty, pyrefly, or ruff).

;;; Code:

(require 'lsp)

(defun my/python-mode-setup ()
  "Configure Eglot for Python buffers when a language server is available."
  (my/eglot-ensure-when
   '("basedpyright-langserver" "pyright-langserver" "pylsp" "ty" "pyrefly" "ruff")))

(use-package python
  :ensure nil
  :hook ((python-mode . my/python-mode-setup)
         (python-ts-mode . my/python-mode-setup)))

(provide 'setup-python)
;;; setup-python.el ends here
