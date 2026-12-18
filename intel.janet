# Pure-Janet JetBrains-style language intelligence for lisp.

(def- lisp-keywords ["defun" "defmacro" "defparameter" "defvar" "defstruct" "defclass" "defmethod" "defpackage" "in-package" "let" "let*" "lambda" "if" "when" "unless" "cond" "case" "loop" "progn" "setf" "setq" "nil" "t"])
(def- lisp-stdlib ["format" "print" "car" "cdr" "cons" "list" "mapcar" "remove-if" "reduce" "make-hash-table" "gethash"])
(def- lisp-symbol-rules [["(defun " "function"] ["(defmacro " "function"] ["(defstruct " "struct"] ["(defclass " "class"] ["(defpackage " "module"]])
(def- lisp-import-prefixes ["(use-package " "(require "])

(lang-intel/define "lisp"
  {:keywords lisp-keywords
    :completions (janet-intel/context-completions "lisp" lisp-stdlib)
    :formatter (fn [text &] (janet-format/sexp text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "lisp" buf path text lisp-symbol-rules lisp-import-prefixes))
    :hover (janet-intel/hover-with-ast "lisp")
    :inspections [(janet-intel/todo-inspection "lisp")
                  (janet-intel/trailing-ws-inspection "lisp")]
    :intentions [(janet-intel/flip-eq-intention "lisp")
                 (janet-intel/doc-comment-intention "lisp" ";;")]})
