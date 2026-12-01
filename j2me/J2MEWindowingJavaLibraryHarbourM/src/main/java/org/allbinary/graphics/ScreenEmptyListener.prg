// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ScreenEmptyListener INHERIT JObject
   METHOD initFields_ScreenEmptyListener()
   METHOD jifaces()
   METHOD jinit_ScreenEmptyListener_0()
   METHOD onFullScreen_1(l_isFullScreen)
   METHOD onFullScreenDisplay_0()
ENDCLASS

CREATE CLASS ScreenEmptyListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScreenEmptyListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenEmptyListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenEmptyListener_jstatics
   RETURN Self

METHOD initFields_ScreenEmptyListener() CLASS ScreenEmptyListener
   ScreenEmptyListener_jcls()
   RETURN Self

METHOD jifaces() CLASS ScreenEmptyListener
   RETURN " ScreenListenerInterface " + ::JObject:jifaces()

METHOD jinit_ScreenEmptyListener_0() CLASS ScreenEmptyListener
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenEmptyListener()
   RETURN Self

    
METHOD onFullScreen_1(l_isFullScreen) CLASS ScreenEmptyListener
    RETURN NIL

    
METHOD onFullScreenDisplay_0() CLASS ScreenEmptyListener
    RETURN NIL



