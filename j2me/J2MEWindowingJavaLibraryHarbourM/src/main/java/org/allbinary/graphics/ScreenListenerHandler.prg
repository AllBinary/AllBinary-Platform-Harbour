// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ScreenListenerHandler INHERIT JObject
   VAR f_screenListenerInterface
   METHOD initFields_ScreenListenerHandler()
   METHOD jinit_ScreenListenerHandler_0()
   METHOD setListener_1(l_screenListenerInterface)
   METHOD fireWithState_1(l_isFullScreen)
   METHOD fire_0()
ENDCLASS

CREATE CLASS ScreenListenerHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScreenListenerHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenListenerHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenListenerHandler_jstatics
    ::f_instance := ScreenListenerHandler():jinit_ScreenListenerHandler_0()
   RETURN Self

METHOD initFields_ScreenListenerHandler() CLASS ScreenListenerHandler
   ScreenListenerHandler_jcls()
    ::f_screenListenerInterface := ScreenEmptyListener():jinit_ScreenEmptyListener_0()
   RETURN Self

METHOD jinit_ScreenListenerHandler_0() CLASS ScreenListenerHandler
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenListenerHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS ScreenListenerHandler_jstatics
        RETURN ScreenListenerHandler_jcls():f_instance

    
METHOD setListener_1(l_screenListenerInterface) CLASS ScreenListenerHandler
        Self:f_screenListenerInterface := l_screenListenerInterface
    RETURN NIL

    
METHOD fireWithState_1(l_isFullScreen) CLASS ScreenListenerHandler
        Self:f_screenListenerInterface:onFullScreen_1( l_isFullScreen )
    RETURN NIL

    
METHOD fire_0() CLASS ScreenListenerHandler
        Self:f_screenListenerInterface:onFullScreenDisplay_0()
    RETURN NIL



