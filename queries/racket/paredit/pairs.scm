(hash
  (_) @pair)

(list
  (symbol) @fn-name
  (#any-of? @fn-name
   "let"
   "let*"
   "letrec"
   "let-values"
   "let*-values"
   "parameterize")
  
  (list
    (_) @pair))

(list
  (symbol) @fn-name
  (#eq? @fn-name "cond")
  
  ((_) @pair (_) @pair)+)

(list
  (symbol) @fn-name
  (#eq? @fn-name "case")
  
  (_) .
  ((_) @pair . (_) @pair)+
  (_)?)