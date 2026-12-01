// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS MediaInterface INHERIT JObject
   METHOD jinit_MediaInterface_0()
ENDCLASS

CREATE CLASS MediaInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MediaInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MediaInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MediaInterface_jstatics
   RETURN Self

METHOD jinit_MediaInterface_0() CLASS MediaInterface
   RETURN Self



