;;; setup-clojure.el --- Clojure and CIDER configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Clojure editing with paredit, rainbow-delimiters, and CIDER.

;;; Code:

(declare-function cider-load-current-buffer "cider-eval")
(declare-function cider-current-ns "cider-ns")
(declare-function cider-repl-set-ns "cider-repl")
(declare-function cider-interactive-eval "cider-eval")
(declare-function cider-connect "cider-connection")

(defun my/cider-start-http-server ()
  "Load current buffer and start an HTTP server in its namespace."
  (interactive)
  (cider-load-current-buffer)
  (let ((ns (cider-current-ns)))
    (cider-repl-set-ns ns)
    (cider-interactive-eval (format "(println '(def server (%s/start))) (println 'server)" ns))
    (cider-interactive-eval (format "(def server (%s/start)) (println server)" ns))))

(defun my/cider-refresh ()
  "Call `(user/reset)' in the active CIDER REPL."
  (interactive)
  (cider-interactive-eval "(user/reset)"))

(defun my/cider-user-ns ()
  "Switch the active CIDER REPL to the `user' namespace."
  (interactive)
  (cider-repl-set-ns "user"))

(defun cc (port)
  "Connect CIDER to a local nREPL server on PORT."
  (interactive "nPort: ")
  (cider-connect (list :host "localhost" :port port)))

(use-package clojure-mode
  :hook ((clojure-mode . enable-paredit-mode)
         (clojure-mode . subword-mode)
         (clojure-mode . rainbow-delimiters-mode))
  :bind (:map clojure-mode-map
              ("C-c C-v" . my/cider-start-http-server)
              ("C-M-r" . my/cider-refresh)
              ("C-c u" . my/cider-user-ns)))

(use-package cider
  :custom
  (cider-repl-pop-to-buffer-on-connect t)
  (cider-show-error-buffer t)
  (cider-repl-history-file (locate-user-emacs-file "cider-history"))
  (cider-repl-wrap-history t)
  (cider-repl-display-help-banner nil)
  (cider-repl-use-pretty-printing t)
  :hook ((cider-repl-mode . enable-paredit-mode)
         (cider-repl-mode . rainbow-delimiters-mode)
         (cider-mode . rainbow-delimiters-mode))
  :bind (("<f9>" . cider-jack-in)
         :map cider-mode-map
         ("C-c u" . my/cider-user-ns))
  :config
  (cider-auto-test-mode 1))

(provide 'setup-clojure)
;;; setup-clojure.el ends here
