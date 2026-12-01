// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS InputProcessor INHERIT JObject
   VAR f_gameInputStrings
   METHOD initFields_InputProcessor()
   METHOD jinit_InputProcessor_0()
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyReleasedByDevice_3(l_canvas, l_keyCode, l_deviceId)
ENDCLASS

CREATE CLASS InputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputProcessor_jstatics
   RETURN Self

METHOD initFields_InputProcessor() CLASS InputProcessor
   InputProcessor_jcls()
    ::f_gameInputStrings := GameInputStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_InputProcessor_0() CLASS InputProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_InputProcessor()
   RETURN Self

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS InputProcessor
    RETURN NIL

    
METHOD keyReleasedByDevice_3(l_canvas, l_keyCode, l_deviceId) CLASS InputProcessor
    RETURN NIL



