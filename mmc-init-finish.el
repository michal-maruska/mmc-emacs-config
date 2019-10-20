(defun load-safely (file)
  (condition-case error-var
      (load file)
    ('error (message "%s: load failed" file))))


;;; unexpected changes:
(when (and (not running-xemacs) emacs-21)
  (require 'mmc-emacs-21))


;;(load "mmc-mail.el")
(require 'mmc-mail)

(require 'mmc-whitespace)

;; Files from `mmc-emacs-config'
(require 'mmc-browse)
(require 'mmc-auto-save)

;; Visual bell:
(unless (eq window-system 'x)
  (setq ring-bell-function
        (lambda () (message "bell"))))


(tool-bar-mode -1)

;; fixme: mmc-modeline
(when nil
  (setq inverse-video 't
        mode-line-inverse-video 't)
  (setq line-move-ignore-invisible 't))

;;; EXPERTS WANT ALL COMMANDS:
(put 'upcase-region 'disabled nil)

;; fixme: mmc-keys
(global-set-key [(alt ?t)] 'transient-mark-mode)


;; obsolete?
;; (setq minibuffer-max-depth nil)

;; does not `provide':
(load "mmc-custom")



;;; DESKTOP !!!
;; fixme: why  -x only?
(when (under-x)
  (require 'desktop)

  ;; this is obsolete:
  ;;(require 'mmc-desktop)
  (when running-xemacs
    (setq desktop-basefilename ".xemacs.desktop"))


  (when (member "-desktop" command-line-args)

    (add-hook 'after-init-hook
      (lambda ()
        ;; FIXME: necessary ?
        ;; (shell-command "x_setkeymap")
        ;; fixme: no more defined? (desktop-load-default)
        ;;(setq desktop-globals-to-save
        (unless (and (boundp 'nodesktop)
                     nodesktop)
          (condition-case  er
              (desktop-read)
            ('t (message "desktop-read failed"))))))

    (add-hook 'kill-emacs-hook 'desktop-kill))


  (when (member "-gnus" command-line-args)
    (add-hook 'after-init-hook
      (lambda ()
        (require 'mmc-gnuserv)
        (my-gnuserv-start 2)))

    (require 'saveplace)
    (define-key ctl-x-map "p" 'toggle-save-place)
    )
  )

(message "mmc-init-finish.el finished")

;(dump-emacs)
;(member "emacs" command-line-args)
