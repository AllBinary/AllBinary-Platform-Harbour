// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS BottomLimiter INHERIT JObject
   VAR f_bottom INIT 0
   VAR f_deltaY INIT 0
   VAR f_lower INIT 0
   VAR f_higher INIT 0
   METHOD initFields_BottomLimiter()
   METHOD jinit_BottomLimiter_0()
   METHOD init_2(l_lower, l_higher)
   METHOD update_0()
   METHOD getDeltaY_0()
   METHOD getBottom_0()
ENDCLASS

CREATE CLASS BottomLimiter_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BottomLimiter_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BottomLimiter_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BottomLimiter_jstatics
    ::f_instance := BottomLimiter():jinit_BottomLimiter_0()
   RETURN Self

METHOD initFields_BottomLimiter() CLASS BottomLimiter
   BottomLimiter_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS BottomLimiter_jstatics
        RETURN BottomLimiter_jcls():f_instance

    
METHOD jinit_BottomLimiter_0() CLASS BottomLimiter
   ::JObject:jinit_JObject_0()
   ::initFields_BottomLimiter()
   RETURN Self

    
METHOD init_2(l_lower, l_higher) CLASS BottomLimiter
        Self:f_lower := l_lower
        Self:f_higher := l_higher
    RETURN NIL

    
METHOD update_0() CLASS BottomLimiter
   LOCAL l_displayInfo, l_gameAdState
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_gameAdState := GameAdStateFactory_jcls():getInstance_0():getCurrentInstance_0()
        IF l_gameAdState:isShowingAt_0()
            Self:f_deltaY := Self:f_higher
        ELSE
            Self:f_deltaY := Self:f_lower
        ENDIF
        Self:f_bottom := JR_I32( l_displayInfo:getLastHeight_0() - Self:f_deltaY )
    RETURN NIL

    
METHOD getDeltaY_0() CLASS BottomLimiter
        RETURN Self:f_deltaY

    
METHOD getBottom_0() CLASS BottomLimiter
        RETURN Self:f_bottom



