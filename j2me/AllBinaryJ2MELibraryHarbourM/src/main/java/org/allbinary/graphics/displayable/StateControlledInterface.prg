// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include "hbclass.ch"

CREATE CLASS StateControlledInterface INHERIT JObject
   METHOD jinit_StateControlledInterface_0()
   METHOD setState_1(l_state)
ENDCLASS

CREATE CLASS StateControlledInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StateControlledInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StateControlledInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StateControlledInterface_jstatics
   RETURN Self

METHOD jinit_StateControlledInterface_0() CLASS StateControlledInterface
   RETURN Self

    
METHOD setState_1(l_state) CLASS StateControlledInterface
   Break( JR_AbstractMethod( "setState" ) )
   RETURN NIL



