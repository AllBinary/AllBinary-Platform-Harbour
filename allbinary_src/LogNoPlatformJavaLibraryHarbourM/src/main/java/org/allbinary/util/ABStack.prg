// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABStack INHERIT Stack
   METHOD initFields_ABStack()
   METHOD jinit_ABStack_0()
ENDCLASS

CREATE CLASS ABStack_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABStack_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABStack_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABStack_jstatics
   RETURN Self

METHOD initFields_ABStack() CLASS ABStack
   ABStack_jcls()
   RETURN Self

METHOD jinit_ABStack_0() CLASS ABStack
   ::Stack:jinit_Stack_0()
   ::initFields_ABStack()
   RETURN Self



