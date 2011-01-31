

(global-set-key [(meta ?&)]  'imenu)
(global-set-key [(control ?x) ?x ?i]  'imenu)




;; xemacs
;; html overwrites it 
;(progn
;  (set-buffer "comint.el")
(setq  imenu-create-index-function
       'imenu-default-create-index-function)
;)


(provide 'mmc-imenu)
