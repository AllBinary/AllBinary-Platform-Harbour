// Generated Code Do Not Modify
// package org.allbinary.game.multiplayer.client
#include "hbclass.ch"

CREATE CLASS PingInfoCompositeInterface INHERIT JObject
   METHOD jinit_PingInfoCompositeInterface_0()
   METHOD setPingInfo_1(l_show)
ENDCLASS

CREATE CLASS PingInfoCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PingInfoCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PingInfoCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PingInfoCompositeInterface_jstatics
   RETURN Self

METHOD jinit_PingInfoCompositeInterface_0() CLASS PingInfoCompositeInterface
   RETURN Self

    
METHOD setPingInfo_1(l_show) CLASS PingInfoCompositeInterface
   Break( JR_AbstractMethod( "setPingInfo" ) )
   RETURN NIL



