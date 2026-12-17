;;; setup-js.el --- JavaScript, TypeScript, and HTML configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Built-in JS/HTML modes plus TypeScript support with Eglot when
;; `typescript-language-server' is installed.

;;; Code:

(require 'lsp)

(defun my/js-ts-setup ()
  "Configure subword movement and Eglot for JavaScript/TypeScript buffers."
  (subword-mode 1)
  (my/eglot-ensure-when '("typescript-language-server")))

(use-package js
  :ensure nil
  :custom
  (js-indent-level 2)
  :hook ((js-mode . my/js-ts-setup)
         (js-ts-mode . my/js-ts-setup)))

(use-package typescript-mode
  :mode "\\.tsx?\\'"
  :custom
  (typescript-indent-level 2)
  :hook ((typescript-mode . my/js-ts-setup)))

;; Also support built-in tree-sitter TypeScript modes if grammars are installed.
(add-hook 'typescript-ts-mode-hook #'my/js-ts-setup)
(add-hook 'tsx-ts-mode-hook #'my/js-ts-setup)

(add-hook 'html-mode-hook #'subword-mode)
(add-hook 'mhtml-mode-hook #'subword-mode)

(provide 'setup-js)
;;; setup-js.el ends here
