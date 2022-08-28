;;; by Michal Maruska (1998)

;; (require  'mmc-narrow)
(require  'mmc-tempo)
;;; National/language  environment
;; I use this variable as --- file (local) variable (written at the bottom) and
;; set upon reading the file
(defvar input-method nil
  "local (file) variable, contains preffered input method")

; (setq after-save-hook (cdr after-save-hook))


(add-hook
 'emacs-lisp-mode-hook
 'elisp-tempo)

(add-hook
 'Info-mode-hook
 #'(lambda ()
                                        ;(turn-on-font-lock)
    (message "Running Info-mode hook")
    (copy-face 'font-lock-important 'info-xref)
    (copy-face 'font-lock-string-face 'info-node)
    (copy-face 'font-lock-keyword-face 'info-menu-5)
                                        ;(font-lock-mode 1)
    ))
                                        ;(add-hook 'info-mode-hook 'turn-on-font-lock)

;;; Fill-column
(add-hook
 'find-file-hooks
 (lambda ()
    (setq fill-column (- (frame-width) 1))
    (unless (or (eq major-mode 'text-mode)
                (eq major-mode 'fundamental-mode))
      (font-lock-mode 1))))

(add-hook
 'find-file-hooks
 ;; and this hook sets the input-method appropriately
 (lambda ()
   (unless (string-match "XEmacs" emacs-version)
     (toggle-enable-multibyte-characters 1))
   (unless (equal input-method nil)
                                        ;(message "no input method specified, setting iso-latin-2")
     (set-input-method input-method)
     (set-keyboard-coding-system 'iso-latin-2)
     (toggle-input-method)
     (toggle-input-method))
                                        ; (if (equal mode-name "LaTeX")
   (narrow-to-local-vars)))


(unless running-xemacs
  (require 'time-stamp)
  (add-hook 'write-file-hooks 'time-stamp)
  (add-hook
   'html-mode-hook
   (lambda ()
     (html-autoview-mode)
     ))
  )

(add-hook 'sawfish-mode-hook 'font-lock-mode)
(add-hook 'emacs-lisp-mode-hook 'font-lock-mode)

(provide 'mmc-hooks)
