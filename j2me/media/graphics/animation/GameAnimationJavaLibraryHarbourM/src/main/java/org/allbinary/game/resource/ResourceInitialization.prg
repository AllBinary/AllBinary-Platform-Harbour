// Generated Code Do Not Modify
// package org.allbinary.game.resource
#include "hbclass.ch"

CREATE CLASS ResourceInitialization INHERIT Init
   METHOD initFields_ResourceInitialization()
   METHOD jinit_ResourceInitialization_0()
ENDCLASS

CREATE CLASS ResourceInitialization_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResourceInitialization_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResourceInitialization_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResourceInitialization_jstatics
   RETURN Self

METHOD initFields_ResourceInitialization() CLASS ResourceInitialization
   ResourceInitialization_jcls()
   RETURN Self

METHOD jinit_ResourceInitialization_0() CLASS ResourceInitialization
   ::Init:jinit_Init_0()
   ::initFields_ResourceInitialization()
   RETURN Self



