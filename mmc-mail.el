;;; MAIL
(setq mail-header-separator "--text follows this line--")
(setq message-default-mail-headers "Bcc:  Michal Maruska <michal@ruska.it>")

;;; misc
(cond
 ((string= user-login-name "beta")
  (setq user-full-name "Elisabetta de Carli"
        user-mail-address "m@ruska.it"
        message-default-headers ""; "Bcc: beta"
        ))
 ((string= user-login-name "mmc")
  (setq user-full-name "Michal Maru‚¹ka"
        user-mail-address "mmc@ruska.it"
        message-default-headers "X-Archive: encrypt")))



(setq gnus-newsgroup-name nil)
;;; Sending
(setq mail-user-agent 'gnus-user-agent)
(setq message-cite-function
      'message-cite-original-without-signature)

(eval-after-load "message"
  '(progn
     (when (facep 'message-header-name-face)
       (set-face-foreground 'message-header-name-face
                                        ;message-header-xheader-face
                            "gainsboro"))
     (when (facep 'message-header-cc-face)
       (set-face-foreground 'message-header-cc-face
                            "aquamarine"))))

(defun my-mail-setup ()
  ""
  (setq fill-column 80)
  (set-default-directory "~/agenzia/mail/")
  (modify-syntax-entry ?\   " " message-mode-syntax-table))


(add-hook 'mail-setup-hook 'my-mail-setup)
(add-hook 'message-mode-hook 'my-mail-setup)

(setq message-syntax-checks
      (list
       '(signature . disabled)
       '(sender . disabled)))




;;; things message:
(defun mail-link-last ()
  "rename the current buffer to *ultimo mail*. If that is already used (not by an indirect buffer), then renuber..."
  (let ((buffer (current-buffer))
        (nice-name "*ultimo mail*")
        last last-base)
    (if (string= nice-name (buffer-name buffer))
        (rename-buffer (generate-new-buffer-name nice-name)))
    ;; clean
    (if (setq last (get-buffer nice-name))
        (if (string= nice-name
                     (if (setq last-base (buffer-base-buffer last))
                         (buffer-name last-base)
                       (buffer-name last)))
            (and (setq nice-name (generate-new-buffer-name nice-name))
                 (message "the buffer %s already exists" nice-name))
          (kill-buffer last)))		;don't ask!!
    ;;
    (clone-indirect-buffer
     nice-name nil)))

(add-hook 'message-sent-hook 'mail-link-last)





;;; we have a remote server:
(progn
  (setq message-send-mail-function 'message-smtpmail-send-it) ; message-send-mail-with-sendmail
  (setq send-mail-function 'smtpmail-send-it)
  (setq smtp-default-server "linux2")
;; why does   emacs on beta@linux2 need this:
  (setq smtpmail-smtp-server "linux2")
  ;(setq smtp-server "linux11")
  (setq smtp-service "smtp")
  (setq smtp-local-domain "ruska.dyndns.org")
  (setq smtp-debug-info t)
  (autoload 'smtpmail-send-it "smtpmail")
                                        ;(setq user-full-name "Michal Maruska")
  )

;; crontab does not work with this:
;; (require 'gnus-agent)

(provide 'mmc-mail)
