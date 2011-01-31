;;; Auto Save/backup/
(defun auto-save-message ()
  ""
  (message "auto-saving current buffer:%s! [%s]" (buffer-name) (current-time-string)))

;; auto-save-hook
(add-hook 'auto-save-hook 'auto-save-message)
;; keyboard ...
(when nil
  (setq auto-save-interval 1000)
  (setq auto-save-timeout 600)
  )

;; xemacs:

(setq auto-save-hash-directory "~/.emacs-autosave/")
;;find-backup-file-name


(provide 'mmc-auto-save)



