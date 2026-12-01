// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS MagicGameObjectInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_MagicGameObjectInterface_0()
ENDCLASS

CREATE CLASS MagicGameObjectInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MagicGameObjectInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MagicGameObjectInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MagicGameObjectInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS MagicGameObjectInterface
   RETURN " MeteredGameObjectInterface " + ::JObject:jifaces()

METHOD jinit_MagicGameObjectInterface_0() CLASS MagicGameObjectInterface
   RETURN Self



