;;; See:   ~/.emacs.custom.el

;;; Generic:
(setq browse-url-generic-program "xterm"
      browse-url-generic-args
      (list
      "+sb"
      "-sl" "0"
      "-geometry"  "90x52+100"
      "-j"
      "-ls"
      "-fn" "-*-lucidatypewriter-medium-r-normal-*-18-*-*-*-*-*-*"
      "-title" "elinks"
      "-e" "elinks"))


(setq browse-url-generic-program "rxvt"
      browse-url-generic-args
      (list
       "-geometry" "100x60"

       ;; no scrollbar!
       "+sb"
       ;; elinks does not need the history!
       "-sl" "0"

       ;; login shell?
       ;;"+ls"
       "-j"
       ;; "-ls"
       ; "-fn" "-*-lucidatypewriter-medium-r-normal-*-18-*-*-*-*-*-*"
       "-title" "elinks"
       "-e" "elinks" "-session-ring" "0"))



(defun browse-url-of-buffer-netscape ()
  ""
  (interactive)
  (let ((browse-url-browser-function
         'browse-url-netscape))
    (call-interactively 'browse-url-of-buffer)))
;; (setq browse-url-browser-function 'browse-url-netscape)


;; config!
(if (or (string= user-login-name "mmc")
        (string= user-login-name "michal"))
    (setq browse-url-browser-function 'browse-url-generic)
  (setq browse-url-browser-function 'browse-url-netscape))



;;; netscape vs  mozilla:
;;(setq browse-url-netscape-program "/usr/local/mozilla/mozilla")


(defun browse-url-netscape (url &optional new-window)
  "Ask the Netscape WWW browser to load URL.
Default to the URL around or before point.  The strings in variable
`browse-url-netscape-arguments' are also passed to Netscape.

When called interactively, if variable `browse-url-new-window-flag' is
non-nil, load the document in a new Netscape window, otherwise use a
random existing one.  A non-nil interactive prefix argument reverses
the effect of `browse-url-new-window-flag'.

When called non-interactively, optional second argument NEW-WINDOW is
used instead of `browse-url-new-window-flag'."
  (interactive (browse-url-interactive-arg "URL: "))
  ;; URL encode any `confusing' characters in the URL.  This needs to
  ;; include at least commas; presumably also close parens.
  (while (string-match "[,)]" url)
    (setq url (replace-match
               (format "%%%x" (string-to-char (match-string 0 url))) t t url)))
  (let* ((process-environment (browse-url-process-environment))
         (process (apply 'start-process
                         (concat "netscape " url) nil
                         browse-url-netscape-program
                         (append
                          browse-url-netscape-arguments
                          (if (eq window-system 'w32)
                              (list url)
                            (append
                             (if new-window '("-noraise"))
                             (list "-remote"
                                   (concat "openURL(" url
                                           (if (browse-url-maybe-new-window
                                                new-window)
                                               ",new-window")
                                           ")"))))))))
    (set-process-sentinel process
                          `(lambda (process change)
                             (browse-url-netscape-sentinel process ,url)))))

(provide 'mmc-browse)
