// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping
#include "hbclass.ch"

CREATE CLASS InputMappingInterface INHERIT JObject
   METHOD jinit_InputMappingInterface_0()
   METHOD processInputMapping_2(l_gameKey, l_input)
ENDCLASS

CREATE CLASS InputMappingInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputMappingInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputMappingInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputMappingInterface_jstatics
   RETURN Self

METHOD jinit_InputMappingInterface_0() CLASS InputMappingInterface
   RETURN Self

    
METHOD processInputMapping_2(l_gameKey, l_input) CLASS InputMappingInterface
   Break( JR_AbstractMethod( "processInputMapping" ) )
   RETURN NIL



