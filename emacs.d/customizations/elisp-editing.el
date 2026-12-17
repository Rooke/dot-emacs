;;; elisp-editing.el --- Emacs Lisp and Lisp editing -*- lexical-binding: t; -*-

;;; Commentary:
;; Structural editing (`paredit') and delimiter highlighting (`rainbow-delimiters')
;; for Emacs Lisp and other Lisp dialects.  Completion and documentation are
;; handled globally by `corfu' and built-in `eldoc'.

;;; Code:

(use-package paredit
  :hook ((emacs-lisp-mode . enable-paredit-mode)
         (eval-expression-minibuffer-setup . enable-paredit-mode)
         (ielm-mode . enable-paredit-mode)
         (lisp-mode . enable-paredit-mode)
         (lisp-interaction-mode . enable-paredit-mode)
         (scheme-mode . enable-paredit-mode)))

(use-package rainbow-delimiters
  :hook ((emacs-lisp-mode . rainbow-delimiters-mode)
         (ielm-mode . rainbow-delimiters-mode)
         (lisp-mode . rainbow-delimiters-mode)
         (lisp-interaction-mode . rainbow-delimiters-mode)
         (scheme-mode . rainbow-delimiters-mode)))

(provide 'elisp-editing)
;;; elisp-editing.el ends here
