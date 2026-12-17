;;; ui.el --- Visual appearance and OS interaction -*- lexical-binding: t; -*-

;;; Commentary:
;; Theme, font, chrome, cursor, and clipboard settings.

;;; Code:

;; Go straight to *scratch* and accept y/n for yes/no prompts.
(setq inhibit-startup-message t
      use-short-answers t)

;; Ensure chrome stays off (also set early in early-init.el for GUI frames).
(when (fboundp 'tool-bar-mode) (tool-bar-mode -1))
(when (fboundp 'menu-bar-mode) (menu-bar-mode -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))

;; Truncate long lines instead of wrapping.
(setq-default truncate-lines t)

;; Visual indicators.
(blink-cursor-mode -1)
(column-number-mode 1)
(global-hl-line-mode 1)
(show-paren-mode 1)
(when (fboundp 'fringe-mode)
  (fringe-mode 1))

;; Full path in frame title bar and silent bell.
(setq-default frame-title-format "%b (%f)")
(setq ring-bell-function #'ignore)

;; Avoid macOS font panel shortcut if ever run on macOS.
(global-unset-key (kbd "s-t"))

;; Clipboard, selection, and help behavior.
(setq select-enable-clipboard t
      select-enable-primary t
      save-interprogram-paste-before-kill t
      apropos-do-all t
      mouse-yank-at-point t)

;; Color theme: maintained Tomorrow Night Bright (#000000 background) with full
;; face support for Vertico, Corfu, Orderless, Eglot, and Magit.
(use-package color-theme-sanityinc-tomorrow
  :config
  (load-theme 'sanityinc-tomorrow-bright t))

;; Default font (matches previous custom-set-faces preference).
(set-face-attribute 'default nil
                    :family "CaskaydiaMono Nerd Font Mono"
                    :height 200)

(provide 'ui)
;;; ui.el ends here
