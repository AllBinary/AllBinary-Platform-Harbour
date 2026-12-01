// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS MeteredGameObjectInterface INHERIT JObject
   METHOD jinit_MeteredGameObjectInterface_0()
   METHOD getRatios_0()
   METHOD isGood_0()
   METHOD isDropping_0()
ENDCLASS

CREATE CLASS MeteredGameObjectInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MeteredGameObjectInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MeteredGameObjectInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MeteredGameObjectInterface_jstatics
   RETURN Self

METHOD jinit_MeteredGameObjectInterface_0() CLASS MeteredGameObjectInterface
   RETURN Self

    
METHOD getRatios_0() CLASS MeteredGameObjectInterface
   Break( JR_AbstractMethod( "getRatios" ) )
   RETURN NIL

    
METHOD isGood_0() CLASS MeteredGameObjectInterface
   Break( JR_AbstractMethod( "isGood" ) )
   RETURN NIL

    
METHOD isDropping_0() CLASS MeteredGameObjectInterface
   Break( JR_AbstractMethod( "isDropping" ) )
   RETURN NIL



