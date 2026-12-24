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

;; TODO: There is a builtin for this lol
;; progn is a special Emacs form for evaluating a sequence of expressions,
;; and returning the final expression's result
(defmacro install (package-name &rest configuration)
  "Install & refresh if needed, then require"
  `(progn
     (unless (package-installed-p ,package-name)
       (package-refresh-contents)
       (package-install ,package-name))
     (require ,package-name)
     ,@configuration))

(install 'evil
  (evil-mode 1)
  ;; Use Space as the leader key in Evil normal state.
  (define-prefix-command 'my-leader-map)
  (define-key evil-normal-state-map (kbd "SPC") my-leader-map)
  (define-key my-leader-map (kbd "f f") #'find-file)
  (define-key my-leader-map (kbd "x") #'execute-extended-command))

;;;; enable Evil Escape for kj in insert mode.
(install 'evil-escape
  (setq-default evil-escape-key-sequence "kj")
  (setq-default evil-escape-delay 0.5)
  (evil-escape-mode))
