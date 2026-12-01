// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS FullScreenInterface INHERIT JObject
   METHOD jinit_FullScreenInterface_0()
   METHOD isFullScreenMode_0()
   METHOD setFullScreenMode_1(l_mode)
   METHOD stopWaiting_0()
   METHOD waitOnNotify_1(l_wait)
ENDCLASS

CREATE CLASS FullScreenInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FullScreenInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FullScreenInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FullScreenInterface_jstatics
   RETURN Self

METHOD jinit_FullScreenInterface_0() CLASS FullScreenInterface
   RETURN Self

    
METHOD isFullScreenMode_0() CLASS FullScreenInterface
   Break( JR_AbstractMethod( "isFullScreenMode" ) )
   RETURN NIL

    
METHOD setFullScreenMode_1(l_mode) CLASS FullScreenInterface
   Break( JR_AbstractMethod( "setFullScreenMode" ) )
   RETURN NIL

    
METHOD stopWaiting_0() CLASS FullScreenInterface
   Break( JR_AbstractMethod( "stopWaiting" ) )
   RETURN NIL

    
METHOD waitOnNotify_1(l_wait) CLASS FullScreenInterface
   Break( JR_AbstractMethod( "waitOnNotify" ) )
   RETURN NIL



