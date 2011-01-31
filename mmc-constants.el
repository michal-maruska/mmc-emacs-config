;; fixme:   break up this file!



;; from psql-elisp mode
(defconst backup-by-copying-when-linked t)
(setq kill-whole-line 't)



;; And I know what keys to use, too.
(setq suggest-key-bindings nil)

;; Don't display the top "menus"
(unless (string-match "XEmacs" emacs-version)
  (menu-bar-mode -1)
  )
					;(setq mode-line-inverse-video nil)	


;; Up the undo limits
(setq undo-limit 30000)
(setq undo-strong-limit 40000)


(setq fill-column 158)


;;; Variables, modes
(setq mark-ring-max 60)
(setq scroll-preserve-screen-position t)
(setq message-log-max t)
(setq mode-line-inverse-video 't)
(setq ;;initial-scratch-message
      ;; (concat initial-scratch-message
      ;;    ";; Ciao Beta, qui per fare del Elisp\n")
      inhibit-startup-message 't)
(setq suggest-key-bindings 't)
(setq resize-minibuffer-frame 't)

(setq delete-old-versions 't)

;;(transient-mark-mode 1)
(setq visible-bell t)
;; after a while i got tired answering (especially when re-entering a session under desktop-control), so changer from 'maybe
(setq enable-local-eval t)



(provide 'mmc-constants)
