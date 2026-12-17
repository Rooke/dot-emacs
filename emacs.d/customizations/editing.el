;;; editing.el --- Buffer editing, completion, and keybindings -*- lexical-binding: t; -*-

;;; Commentary:
;; In-buffer completion (Corfu + hippie-expand), backups, long-line handling,
;; and personal editing keybindings.

;;; Code:

;;;; In-buffer completion

(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.2)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  :init
  (global-corfu-mode 1))

;; Use TAB to indent first, then complete when already indented.
(setq tab-always-indent 'complete
      ;; Avoid ispell errors in text-mode completion popups.
      text-mode-ispell-word-completion nil)

;; Lisp-friendly hippie-expand on M-/.
(global-set-key (kbd "M-/") #'hippie-expand)
(setq hippie-expand-try-functions-list
      '(try-expand-dabbrev
        try-expand-dabbrev-all-buffers
        try-expand-dabbrev-from-kill
        try-complete-lisp-symbol-partially
        try-complete-lisp-symbol))

;;;; Search & scrolling

;; Swap isearch defaults so C-s/C-r use regexp search.
(global-set-key (kbd "C-s") #'isearch-forward-regexp)
(global-set-key (kbd "C-r") #'isearch-backward-regexp)
(global-set-key (kbd "C-M-s") #'isearch-forward)
(global-set-key (kbd "C-M-r") #'isearch-backward)

(setq scroll-step 1
      hscroll-step 1
      scroll-conservatively 50
      sentence-end-double-space nil)

;;;; Indentation & files

(setq-default indent-tabs-mode nil
              tab-width 4
              sh-basic-offset 2)

(electric-indent-mode -1)

;; Remember cursor position in visited files.
(use-package saveplace
  :ensure nil
  :custom
  (save-place-file (locate-user-emacs-file "places"))
  :init
  (save-place-mode 1))

;; Keep backups tidy; disable autosave and lockfiles.
(setq backup-directory-alist
      `(("." . ,(expand-file-name "backups" user-emacs-directory)))
      auto-save-default nil
      create-lockfiles nil)

;; Performance with long/minified lines (built-in since Emacs 27).
(use-package so-long
  :ensure nil
  :init
  (global-so-long-mode 1))

;; Speed up rendering of long lines without disabling bidi completely.
(setq-default bidi-paragraph-direction 'left-to-right)
(setq bidi-inhibit-bpa t)

;;;; Personal commands & keybindings

(defun toggle-comment-on-line ()
  "Comment or uncomment the current line."
  (interactive)
  (comment-or-uncomment-region (line-beginning-position) (line-end-position)))

(defun die-tabs ()
  "Convert tabs in the current buffer to 2-space indentation."
  (interactive)
  (setq-local tab-width 2)
  (untabify (point-min) (point-max)))

(defun kill-complete-line ()
  "Kill the entire current line."
  (interactive)
  (beginning-of-line)
  (kill-line))

(autoload 'gdb-many-windows "gdb-mi" "Toggle GDB many-windows layout." t)
(global-set-key (kbd "C-<return>") #'newline)
(global-set-key (kbd "C-x C-j") #'gdb-many-windows)
(global-set-key (kbd "C-<tab>") #'xref-find-references)
(global-set-key (kbd "C-k") #'kill-complete-line)
(global-set-key (kbd "C-;") #'kill-line)

(setq outline-minor-mode-prefix "\C-o")

;; Grep shortcut.
(defalias 'gf #'grep-find)
(setq grep-find-command
      "find . ! -name \"cscope.out\" ! -name \"*~\" ! -name \"^.#\" -type f -print0 | xargs -0 grep -niIH -e ")

(provide 'editing)
;;; editing.el ends here
