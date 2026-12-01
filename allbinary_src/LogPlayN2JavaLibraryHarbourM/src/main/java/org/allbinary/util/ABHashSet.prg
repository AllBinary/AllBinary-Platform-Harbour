// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABHashSet INHERIT HashSet
   METHOD initFields_ABHashSet()
   METHOD jinit_ABHashSet_0()
ENDCLASS

CREATE CLASS ABHashSet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABHashSet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABHashSet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABHashSet_jstatics
   RETURN Self

METHOD initFields_ABHashSet() CLASS ABHashSet
   ABHashSet_jcls()
   RETURN Self

METHOD jinit_ABHashSet_0() CLASS ABHashSet
   ::HashSet:jinit_HashSet_0()
   ::initFields_ABHashSet()
   RETURN Self



