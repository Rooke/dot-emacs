;;; shell-integration.el --- Shell and PATH integration -*- lexical-binding: t; -*-

;;; Commentary:
;; Keeps Emacs's `exec-path' in sync with the user environment.

;;; Code:

(declare-function exec-path-from-shell-initialize "exec-path-from-shell")

(add-to-list 'exec-path "/usr/local/bin")

;; On macOS GUI frames, import PATH from the login shell.
(when (and (eq system-type 'darwin) (display-graphic-p))
  (unless (package-installed-p 'exec-path-from-shell)
    (package-install 'exec-path-from-shell))
  (require 'exec-path-from-shell)
  (exec-path-from-shell-initialize))

(provide 'shell-integration)
;;; shell-integration.el ends here
