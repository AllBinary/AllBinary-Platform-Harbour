// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS RestGameObjectInterface INHERIT JObject
   METHOD jinit_RestGameObjectInterface_0()
   METHOD isRestNeeded_0()
   METHOD isAGoodTimeToRest_0()
ENDCLASS

CREATE CLASS RestGameObjectInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RestGameObjectInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RestGameObjectInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RestGameObjectInterface_jstatics
   RETURN Self

METHOD jinit_RestGameObjectInterface_0() CLASS RestGameObjectInterface
   RETURN Self

    
METHOD isRestNeeded_0() CLASS RestGameObjectInterface
   Break( JR_AbstractMethod( "isRestNeeded" ) )
   RETURN NIL

    
METHOD isAGoodTimeToRest_0() CLASS RestGameObjectInterface
   Break( JR_AbstractMethod( "isAGoodTimeToRest" ) )
   RETURN NIL



