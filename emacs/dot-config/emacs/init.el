(load-theme 'wombat)

;; Would be cool to have my own custom startup idk
(setq inhibit-startup-message t)

;;
(scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(set-fringe-mode 12)

;; Make ESC quit prompts
;; kbd is an emacs function to relate a key-binding
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)


;; Initial package setup to allow packages...
(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("org" . "https://orgmode.org/elpa/")
                         ("elpa" . "https://elpa.gnu.org/packages/")))

(package-initialize)

;; Install use-package if necessary.
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

(use-package evil
  :config
  (evil-mode 1)
  ;; Use Space as the leader key in Evil normal state.
  (define-prefix-command 'my-leader-map)
  (define-key evil-normal-state-map (kbd "SPC") my-leader-map)
  (define-key my-leader-map (kbd "f f") #'find-file)
  (define-key my-leader-map (kbd "x") #'execute-extended-command))

;;;; enable Evil Escape for kj in insert mode.
(use-package evil-escape
  :after evil
  :custom
  (evil-escape-key-sequence "kj")
  (evil-escape-delay 0.5)
  :config
  (evil-escape-mode 1))
