;; -*- lexical-binding: t; -*-
(require 'mmc-simple)

(require 'mmc-vc)
(require 'mmc-auto-mode)

;; Still necessary? fixme!
'(setq
   load-path
   (append
    load-path
    (list
     (concat (getenv "activity_dir") "/emacs")
     )))



; (load "my-clos")
;;; LOAD some private files

(require 'mmc-constants)

;;; Why
;(run-wo-fail
(require 'tex-site nil 't)


;;; CUSTOM:
(unless running-xemacs
  (display-time))


;;; Internationalization
;;(prefer-coding-system 'cyrillic-iso-8bit)

;;; INPUT METHODS, ...
(unless (or running-xemacs emacs-21)
  (load "leim-list"))

(require 'mmc-quail)


;; This is needed on portege to select a valid font. fixme!
(when (under-x)
  (add-hook 'before-init-hook
    (lambda ()
      (require 'mmc-letters))))


(defun between (x min max)
  ""
  (and (<= x max)
       (<= min x)))

(when (under-x)
(add-hook 'before-init-hook
    (lambda ()
      (load "cyrillic-fontset"))

(global-hl-line-mode 1)
;(hl-line-mode 1)

(unless (under-x)
  (if (facep 'bold)
      '(copy-face 'bold 'highlight)))


;;; Colors .. faces ..
(require 'mmc-faces)

(when (under-x)
  (require 'mmc-palette)
  )


;;; Load some commands, hooks
(load "mmc-enable-cmds")
(require 'mmc-hooks)

(require  'mmc-narrow)


(load "ispell_cz.el")

;; useless?
;; (load "my-auto.el")
;; x(load "abbrevs-multi.el")



;(load "my-files")			; ;(load "foo-files")
(require 'mmc-time)
(autoload 'insert-date "mmc-time" "insert the today's date at the point" 't  nil)

;;; Some value-added comodities (desktop, dial,)
;; skype!
;; (require 'dial)
(global-set-key [(alt ?s)] 'scan-go-to)
(autoload 'scan-go-to "scan")

;(run-wo-fail
 ;(unless running-xemacs
; (load "calc_init"))

(load "mmc-gnus")

;; see the file /usr/share/default.css !!!

;;;
(when nil
  (unless running-xemacs
    (require 'winhist)
    (winhist-mode 1)
    ;; FIXME
    ;; (global-set-key "\M-B" 'winhist-backward)
    ;; (global-set-key "\M-F" 'winhist-forward)
    )
  )

;; (unless running-xemacs
(when (boundp 'hscroll-mode)
  (hscroll-mode)
  (global-set-key [key-20] 'hscroll-mode))

;; Wrong ?
(unless running-xemacs
  ;(require 'proc-menu)
  (autoload 'list-processes "proc-menu" "" 't)
  (global-set-key [(control x) (control p)] 'list-processes)
  )

;; (load "my-std")
(require 'mmc-info)
;; (load "my-handy.el")
(setq url-keep-history 't)

;;;
(setq ;;
 sql-postgres-options '("-n"  "-P" "pager=off" ) ;"--echo-all"
 sql-postgres-program
 ;"/usr/local/bin/psql-noreadline"
 "/usr/bin/psql"
 )


;(setq find-file-hooks (cdr find-file-hooks))
;(load "my-group.el")
;; (require 'my-search)
;(open-dribble-file (concat "~/.dribble_" (system-name)))


(setq
  default-process-coding-system
  `(utf-8 . utf-8))

(require 'mmc-whitespace)

(provide 'mmc-site-start)
(message "site-start.el  finished")

