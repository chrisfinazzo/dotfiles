;; -*- lexical-binding: t; -*-

(require 'mouse)
(xterm-mouse-mode t)
(mouse-wheel-mode t)
(setq mouse-wheel-scroll-amount '(1 ((shift) . 1)))
(setq mouse-wheel-progressive-speed nil)
(setq mouse-wheel-follow-mouse 't)
(setq scroll-step 1)

(setq ispell-program-name "aspell")

(setq ispell-extra-args '("--sug-mode=ultra" "--lang=en_US"))

(dolist (hook '(text-mode-hook))
  (add-hook hook (lambda () (flyspell-mode 1))))

(dolist (hook '(emacs-lisp-mode-hook
                c-mode-hook
                python-mode-hook))
  (add-hook hook (lambda () (flyspell-prog-mode))))

(global-set-key (kbd "C-c i c") 'ispell-comments-and-strings)
(global-set-key (kbd "C-c i d") 'ispell-change-dictionary)
(global-set-key (kbd "C-c i f") 'flyspell-buffer)
(global-set-key (kbd "C-c i r") 'flyspell-region)
(global-set-key (kbd "C-c i b") 'ispell-buffer)
(global-set-key (kbd "C-c i w") 'ispell-word)

(setq auto-save-default nil)

(custom-set-variables
 '(blink-cursor-mode nil)
 '(cua-mode t))
(custom-set-faces
 )
