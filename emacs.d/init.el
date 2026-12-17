;;; init.el --- Emacs initialization -*- lexical-binding: t; -*-

;;; Commentary:
;; Modular Emacs 31+ configuration using built-in `use-package' and `eglot'.

;;; Code:

;;;; Packages

(require 'package)

;; Keep GNU ELPA & NonGNU ELPA (both HTTPS by default) and add MELPA.
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; Refresh archive metadata on first run if empty.
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

;;;; Customize isolation

;; Keep Customize out of init.el.
(setq custom-file (locate-user-emacs-file "custom.el"))
(when (file-exists-p custom-file)
  (load custom-file 'noerror 'nomessage))

;;;; Load modular customizations

(add-to-list 'load-path (expand-file-name "customizations" user-emacs-directory))

(require 'shell-integration)
(require 'ui)
(require 'navigation)
(require 'editing)
(require 'lsp)
(require 'elisp-editing)
(require 'setup-clojure)
(require 'setup-cpp)
(require 'setup-js)
(require 'setup-python)
(require 'setup-rust)

(provide 'init)
;;; init.el ends here
