// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ScreenListenerInterface INHERIT JObject
   METHOD jinit_ScreenListenerInterface_0()
   METHOD onFullScreen_1(l_isFullScreen)
   METHOD onFullScreenDisplay_0()
ENDCLASS

CREATE CLASS ScreenListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScreenListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenListenerInterface_jstatics
   RETURN Self

METHOD jinit_ScreenListenerInterface_0() CLASS ScreenListenerInterface
   RETURN Self

    
METHOD onFullScreen_1(l_isFullScreen) CLASS ScreenListenerInterface
   Break( JR_AbstractMethod( "onFullScreen" ) )
   RETURN NIL

    
METHOD onFullScreenDisplay_0() CLASS ScreenListenerInterface
   Break( JR_AbstractMethod( "onFullScreenDisplay" ) )
   RETURN NIL



