;;; navigation.el --- Minibuffer completion, projects, and jumping -*- lexical-binding: t; -*-

;;; Commentary:
;; Modern minibuffer stack (Vertico + Orderless + Marginalia) alongside
;; built-in `project.el', `recentf', `savehist', `avy', and `magit'.

;;; Code:

;; Distinct buffer names using leading directory segments.
(use-package uniquify
  :ensure nil
  :custom
  (uniquify-buffer-name-style 'forward))

;; Track recently visited files.
(use-package recentf
  :ensure nil
  :custom
  (recentf-save-file (locate-user-emacs-file ".recentf"))
  (recentf-max-menu-items 40)
  (recentf-max-saved-items 100)
  :config
  (recentf-mode 1))

;; Persist minibuffer & M-x command history across sessions.
(use-package savehist
  :ensure nil
  :config
  (savehist-mode 1))

;; Vertical minibuffer completion UI.
(use-package vertico
  :custom
  (vertico-cycle t)
  :init
  (vertico-mode 1))

;; Flexible space-separated fuzzy/regexp matching everywhere.
(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

;; Rich annotations in minibuffer candidates (docstrings, permissions, etc.).
(use-package marginalia
  :init
  (marginalia-mode 1))

;; Built-in project navigation (C-x p ...).
(use-package project
  :ensure nil)

;; Fast in-buffer jumping.
(use-package avy
  :bind (("C-:" . avy-goto-char)
         ("C-\"" . avy-goto-char-2)
         ("M-g f" . avy-goto-line))
  :config
  (avy-setup-default))

;; Git interface.
(use-package magit
  :bind (("C-x g" . magit-status)))

;; CSV editing.
(use-package csv-mode
  :mode "\\.csv\\'")

(provide 'navigation)
;;; navigation.el ends here
