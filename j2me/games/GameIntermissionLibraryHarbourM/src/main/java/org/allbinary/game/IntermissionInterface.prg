// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS IntermissionInterface INHERIT JObject
   METHOD jinit_IntermissionInterface_0()
   METHOD getTimeDelayHelper_0()
   METHOD isEnabled_0()
   METHOD setEnabled_1(l_value)
   METHOD setListener_1(l_enableListener)
ENDCLASS

CREATE CLASS IntermissionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IntermissionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IntermissionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IntermissionInterface_jstatics
   RETURN Self

METHOD jinit_IntermissionInterface_0() CLASS IntermissionInterface
   RETURN Self

    
METHOD getTimeDelayHelper_0() CLASS IntermissionInterface
   Break( JR_AbstractMethod( "getTimeDelayHelper" ) )
   RETURN NIL

    
METHOD isEnabled_0() CLASS IntermissionInterface
   Break( JR_AbstractMethod( "isEnabled" ) )
   RETURN NIL

    
METHOD setEnabled_1(l_value) CLASS IntermissionInterface
   Break( JR_AbstractMethod( "setEnabled" ) )
   RETURN NIL

    
METHOD setListener_1(l_enableListener) CLASS IntermissionInterface
   Break( JR_AbstractMethod( "setListener" ) )
   RETURN NIL



