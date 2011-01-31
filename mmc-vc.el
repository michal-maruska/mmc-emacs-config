;; RCS
(defvar vc-never-ask-confirm 't "'t -> never ask  \"Symbolic link to CVS-con... follow link? (yes no)?\"")
(setq vc-follow-symlinks 't)

(setq vc-initial-comment t)
(setq vc-make-backup-files t)
(setq vc-suppress-confirm t)

(setq vc-default-back-end 'CVS)



;;; pcl-cvs
;; 01 Jun 01
(defvar ctl-x-ctl-c-map (make-sparse-keymap)
  "kill-emacs or save-buffers-kill-emacs is used only once !!
Don't bind it! but the key combination is quite good.")

(global-set-key  [(control ?x) (control ?c)] ctl-x-ctl-c-map)
(define-key ctl-x-ctl-c-map "e" 'cvs-examine)
(define-key ctl-x-ctl-c-map "s" 'cvs-status)

(define-key ctl-x-ctl-c-map "p" 'publish)


(provide 'mmc-vc)
