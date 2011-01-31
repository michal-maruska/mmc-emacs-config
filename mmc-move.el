
;;; Once I thought I could use this instead of mouse:


(defun goto-window-line (arg)
  (interactive "Nline number: ")
  (let* ((window (selected-window))
	 (start (window-start window))
	 ;;(position (window-position ))
	 )
    (goto-char start)
    ;; now lazy:
    (next-line arg)))
;;(set-window-point window position)
;;)

(global-set-key [(control ?.)] 'goto-window-line)
(global-set-key [(meta ?G)] 'goto-window-line)


(global-set-key [(alt ?<)]
                (lambda ()
                  (interactive)
                  (goto-window-line 0)))


(global-set-key [(alt ?>)]
                (lambda ()
                  (interactive)
                  (goto-window-line (window-height))))


(provide 'mmc-move)
