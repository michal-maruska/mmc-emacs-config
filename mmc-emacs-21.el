;; 
(setq next-line-add-newlines 't)
(blink-cursor-mode -1)

(setq default-truncate-lines nil);  't
;;; Beta preferisce:
(add-hook 'comint-mode-hook
	  (lambda ()
	    ;; it is already buffer-local !
	    (setq next-line-add-newlines 't)
	    ))

(provide 'mmc-emacs-21)
