// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include "hbclass.ch"

CREATE CLASS GameTickDisplayInfoSingleton INHERIT JObject
   VAR f_displayInfoSingleton
   VAR f_lastWidth INIT 0
   VAR f_lastHeight INIT 0
   VAR f_lastHalfWidth INIT 0
   VAR f_lastHalfHeight INIT 0
   MESSAGE initFields_GameTickDisplayInfoSingleton METHOD jm1()
   MESSAGE jinit_GameTickDisplayInfoSingleton_0 METHOD jm2()
   METHOD update_0()
   METHOD getLastWidth_0()
   METHOD getLastHeight_0()
   METHOD getLastHalfWidth_0()
   METHOD getLastHalfHeight_0()
ENDCLASS

CREATE CLASS GameTickDisplayInfoSingleton_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameTickDisplayInfoSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameTickDisplayInfoSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameTickDisplayInfoSingleton_jstatics
    ::f_instance := GameTickDisplayInfoSingleton():jinit_GameTickDisplayInfoSingleton_0()
   RETURN Self

METHOD jm1() CLASS GameTickDisplayInfoSingleton
   GameTickDisplayInfoSingleton_jcls()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_lastWidth := Self:f_displayInfoSingleton:getLastWidth_0()
    ::f_lastHeight := Self:f_displayInfoSingleton:getLastHeight_0()
    ::f_lastHalfWidth := Self:f_displayInfoSingleton:getLastHalfWidth_0()
    ::f_lastHalfHeight := Self:f_displayInfoSingleton:getLastHalfHeight_0()
   RETURN Self

METHOD jm2() CLASS GameTickDisplayInfoSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_GameTickDisplayInfoSingleton()
   RETURN Self

    
METHOD getInstance_0() CLASS GameTickDisplayInfoSingleton_jstatics
        RETURN GameTickDisplayInfoSingleton_jcls():f_instance

    
METHOD update_0() CLASS GameTickDisplayInfoSingleton
        Self:f_lastWidth := Self:f_displayInfoSingleton:getLastWidth_0()
        Self:f_lastHeight := Self:f_displayInfoSingleton:getLastHeight_0()
        Self:f_lastHalfWidth := Self:f_displayInfoSingleton:getLastHalfWidth_0()
        Self:f_lastHalfHeight := Self:f_displayInfoSingleton:getLastHalfHeight_0()
    RETURN NIL

    
METHOD getLastWidth_0() CLASS GameTickDisplayInfoSingleton
        RETURN Self:f_lastWidth

    
METHOD getLastHeight_0() CLASS GameTickDisplayInfoSingleton
        RETURN Self:f_lastHeight

    
METHOD getLastHalfWidth_0() CLASS GameTickDisplayInfoSingleton
        RETURN Self:f_lastHalfWidth

    
METHOD getLastHalfHeight_0() CLASS GameTickDisplayInfoSingleton
        RETURN Self:f_lastHalfHeight



