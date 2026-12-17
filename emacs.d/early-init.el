;;; early-init.el --- Early initialization -*- lexical-binding: t; -*-

;;; Commentary:
;; Runs before the GUI frame is created and before `package-initialize'.
;; Keeps startup fast and prevents UI chrome flicker.

;;; Code:

;; Temporarily raise GC threshold during startup, then restore it afterward.
(setq gc-cons-threshold (* 64 1024 1024))
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024))))

;; Disable GUI chrome before the initial frame is drawn.
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)
(setq frame-inhibit-implied-resize t)

;; Avoid flashing a white frame before the dark theme loads.
(push '(background-color . "#000000") default-frame-alist)
(push '(foreground-color . "#eaeaea") default-frame-alist)

;; Silence native-comp async warnings from third-party packages.
(setq native-comp-async-report-warnings-errors 'silent)

(provide 'early-init)
;;; early-init.el ends here
