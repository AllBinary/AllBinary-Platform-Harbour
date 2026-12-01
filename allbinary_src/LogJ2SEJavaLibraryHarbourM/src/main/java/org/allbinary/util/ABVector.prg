// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABVector INHERIT Vector
   METHOD initFields_ABVector()
   METHOD jinit_ABVector_0()
ENDCLASS

CREATE CLASS ABVector_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABVector_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABVector_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABVector_jstatics
   RETURN Self

METHOD initFields_ABVector() CLASS ABVector
   ABVector_jcls()
   RETURN Self

METHOD jinit_ABVector_0() CLASS ABVector
   ::Vector:jinit_Vector_0()
   ::initFields_ABVector()
   RETURN Self



