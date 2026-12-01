// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS ScreenRepaintUtil INHERIT JObject
   METHOD initFields_ScreenRepaintUtil()
   METHOD jinit_ScreenRepaintUtil_0()
ENDCLASS

CREATE CLASS ScreenRepaintUtil_jstatics
   METHOD jclinit()
   METHOD repaint_1(l_displayable)
ENDCLASS

FUNCTION ScreenRepaintUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenRepaintUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenRepaintUtil_jstatics
   RETURN Self

METHOD initFields_ScreenRepaintUtil() CLASS ScreenRepaintUtil
   ScreenRepaintUtil_jcls()
   RETURN Self

METHOD jinit_ScreenRepaintUtil_0() CLASS ScreenRepaintUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenRepaintUtil()
   RETURN Self

    
METHOD repaint_1(l_displayable) CLASS ScreenRepaintUtil_jstatics
   LOCAL l_canvas
        l_canvas := l_displayable
        l_canvas:repaint_0()
    RETURN NIL



