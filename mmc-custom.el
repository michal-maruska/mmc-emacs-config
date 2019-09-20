
;; init files:
(setq custom-file
      (if running-xemacs
          "~/.xemacs/custom.el"
        "~/.emacs.custom.el" ) )

;; This notices the frame is dark, and changes the font-lock-string
(if (file-exists-p custom-file)
    (load custom-file)
  (format "file not found: %s -- Ignored" custom-file))
