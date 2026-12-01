// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS GameKeyEventUtil INHERIT JObject
   METHOD initFields_GameKeyEventUtil()
   METHOD jinit_GameKeyEventUtil_0()
ENDCLASS

CREATE CLASS GameKeyEventUtil_jstatics
   METHOD jclinit()
   METHOD getKey_1(l_anyType)
ENDCLASS

FUNCTION GameKeyEventUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyEventUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyEventUtil_jstatics
   RETURN Self

METHOD initFields_GameKeyEventUtil() CLASS GameKeyEventUtil
   GameKeyEventUtil_jcls()
   RETURN Self

    
METHOD jinit_GameKeyEventUtil_0() CLASS GameKeyEventUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GameKeyEventUtil()
   RETURN Self

    
METHOD getKey_1(l_anyType) CLASS GameKeyEventUtil_jstatics
   LOCAL l_gameKeyEvent
        l_gameKeyEvent := l_anyType
        RETURN l_gameKeyEvent:getKey_0()



