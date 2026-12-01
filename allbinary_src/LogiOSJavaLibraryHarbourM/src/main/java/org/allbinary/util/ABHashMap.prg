// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABHashMap INHERIT HashMap
   METHOD initFields_ABHashMap()
   METHOD jinit_ABHashMap_0()
ENDCLASS

CREATE CLASS ABHashMap_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABHashMap_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABHashMap_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABHashMap_jstatics
   RETURN Self

METHOD initFields_ABHashMap() CLASS ABHashMap
   ABHashMap_jcls()
   RETURN Self

METHOD jinit_ABHashMap_0() CLASS ABHashMap
   ::HashMap:jinit_HashMap_0()
   ::initFields_ABHashMap()
   RETURN Self



