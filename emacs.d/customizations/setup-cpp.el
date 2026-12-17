;;; setup-cpp.el --- C and C++ configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Indentation, compilation shortcuts, and Eglot (`clangd') for C/C++.

;;; Code:

(require 'lsp)

(defun my/c-mode-setup ()
  "Configure indentation and LSP for C/C++ buffers."
  (setq-local c-basic-offset 4
              c-ts-mode-indent-offset 4
              indent-tabs-mode nil)
  (my/eglot-ensure-when '("clangd" "ccls")))

(dolist (hook '(c-mode-hook c++-mode-hook c-ts-mode-hook c++-ts-mode-hook))
  (add-hook hook #'my/c-mode-setup))

;; Compilation shortcuts.
(global-set-key (kbd "<f5>") #'compile)
(global-set-key (kbd "C-z") #'compile)
(setq compilation-window-height 8)

(provide 'setup-cpp)
;;; setup-cpp.el ends here
