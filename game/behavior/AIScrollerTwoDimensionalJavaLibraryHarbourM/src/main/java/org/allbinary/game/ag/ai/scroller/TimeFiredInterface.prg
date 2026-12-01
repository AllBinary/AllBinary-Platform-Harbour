// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS TimeFiredInterface INHERIT JObject
   METHOD jinit_TimeFiredInterface_0()
   METHOD getLastFireTime_0()
ENDCLASS

CREATE CLASS TimeFiredInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeFiredInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeFiredInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeFiredInterface_jstatics
   RETURN Self

METHOD jinit_TimeFiredInterface_0() CLASS TimeFiredInterface
   RETURN Self

    
METHOD getLastFireTime_0() CLASS TimeFiredInterface
   Break( JR_AbstractMethod( "getLastFireTime" ) )
   RETURN NIL



