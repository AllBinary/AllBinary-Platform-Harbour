// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS IntermissionCompositeInterface INHERIT JObject
   MESSAGE jinit_IntermissionCompositeInterface_0 METHOD jm1()
   METHOD getStartIntermissionInterface_0()
   MESSAGE getEndLevelIntermissionInterface_0 METHOD jm2()
ENDCLASS

CREATE CLASS IntermissionCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IntermissionCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IntermissionCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IntermissionCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS IntermissionCompositeInterface
   RETURN Self

    
METHOD getStartIntermissionInterface_0() CLASS IntermissionCompositeInterface
   Break( JR_AbstractMethod( "getStartIntermissionInterface" ) )
   RETURN NIL

    
METHOD jm2() CLASS IntermissionCompositeInterface
   Break( JR_AbstractMethod( "getEndLevelIntermissionInterface" ) )
   RETURN NIL



