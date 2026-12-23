;; RCS
(defvar vc-never-ask-confirm 't "'t -> never ask  \"Symbolic link to CVS-con... follow link? (yes no)?\"")
(setq vc-follow-symlinks 't)

(setq vc-initial-comment t)
(setq vc-make-backup-files t)
(setq vc-suppress-confirm t)

(setq vc-default-back-end 'CVS)



;;; pcl-cvs
;; 01 Jun 01
(defvar-keymap ctl-x-ctl-c-map
  :doc "kill-emacs or save-buffers-kill-emacs is used only once !!
Don't bind it! but the key combination is quite good."
  "e" #'cvs-examine
  "s" #'cvs-status
  "p" #'publish
  )

(global-set-key (kbd "C-x C-c") ctl-x-ctl-c-map)

(provide 'mmc-vc)
