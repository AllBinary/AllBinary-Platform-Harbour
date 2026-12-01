// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS CustomGameMenuUtil INHERIT JObject
   METHOD initFields_CustomGameMenuUtil()
   METHOD jinit_CustomGameMenuUtil_0()
ENDCLASS

CREATE CLASS CustomGameMenuUtil_jstatics
   METHOD jclinit()
   METHOD add_1(l_canvas)
ENDCLASS

FUNCTION CustomGameMenuUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomGameMenuUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomGameMenuUtil_jstatics
   RETURN Self

METHOD initFields_CustomGameMenuUtil() CLASS CustomGameMenuUtil
   CustomGameMenuUtil_jcls()
   RETURN Self

METHOD jinit_CustomGameMenuUtil_0() CLASS CustomGameMenuUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CustomGameMenuUtil()
   RETURN Self

    
METHOD add_1(l_canvas) CLASS CustomGameMenuUtil_jstatics
   LOCAL l_gameCommandsFactory
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        IF AppletUtil_jcls():isAppletLoader_1( l_canvas )
        ELSEIF J2MEUtil_jcls():isHTML_0()
        ELSE
            l_canvas:addCommand_1( l_gameCommandsFactory:f_EXIT_COMMAND )
        ENDIF
    RETURN NIL



