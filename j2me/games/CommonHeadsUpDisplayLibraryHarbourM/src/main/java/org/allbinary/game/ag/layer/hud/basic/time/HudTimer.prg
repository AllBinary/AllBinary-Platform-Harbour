// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.time
#include "hbclass.ch"

CREATE CLASS HudTimer INHERIT JObject
   VAR f_startTime INIT 0
   VAR f_hundredthTime INIT 0
   VAR f_maxTime INIT 0
   VAR f_modifier INIT 0
   VAR f_hundrethsString
   VAR f_totalDigits INIT 0
   VAR f_primitiveLongUtil
   VAR f_MAX
   VAR f_gameTickTimeDelayHelper
   METHOD initFields_HudTimer()
   METHOD jinit_HudTimer_1(l_maxTime)
   METHOD start_0()
   METHOD get_0()
   METHOD update_0()
   METHOD reduce_1(l_value)
   METHOD add_1(l_value)
   METHOD getTimeChars_0()
   METHOD getCurrentTotalDigits_0()
ENDCLASS

CREATE CLASS HudTimer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HudTimer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HudTimer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HudTimer_jstatics
   RETURN Self

METHOD initFields_HudTimer() CLASS HudTimer
   HudTimer_jcls()
    ::f_startTime := JR_I32( - ( 1 ) )
    ::f_hundrethsString := PrimitiveLongSingleton_jcls():getInstance_0():f_ZERO
    ::f_totalDigits := 1
    ::f_MAX := { 76, 79, 76 }
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_HudTimer_1(l_maxTime) CLASS HudTimer
   ::JObject:jinit_JObject_0()
   ::initFields_HudTimer()
        Self:f_primitiveLongUtil := PrimitiveLongUtil_jcls():createPowerOfTen_1( l_maxTime )
        Self:f_maxTime := l_maxTime
   RETURN Self

    
METHOD start_0() CLASS HudTimer
        Self:f_hundredthTime := 0
        Self:f_startTime := Self:f_gameTickTimeDelayHelper:f_startTime
    RETURN NIL

    
METHOD get_0() CLASS HudTimer
        RETURN Self:f_hundredthTime

    
METHOD update_0() CLASS HudTimer
   LOCAL l_lastLowerTime, l_currentTime
        l_lastLowerTime := Self:f_hundredthTime
        l_currentTime := (( (( Self:f_modifier + Self:f_gameTickTimeDelayHelper:f_startTime )) - Self:f_startTime ))
        IF ( l_currentTime < 0 )
            l_currentTime := 0
        ENDIF
        Self:f_hundredthTime := JR_LDiv( l_currentTime, 100 )
        IF ( Self:f_hundredthTime >= Self:f_maxTime )
            IF ( Self:f_startTime > 0 )
                Self:f_hundrethsString := Self:f_MAX
            ENDIF
        ELSEIF ( l_lastLowerTime != Self:f_hundredthTime )
            Self:f_hundrethsString := Self:f_primitiveLongUtil:getCharArray_1( JR_I32( Self:f_hundredthTime ) )
            Self:f_totalDigits := Self:f_primitiveLongUtil:getCurrentTotalDigits_0()
        ENDIF
    RETURN NIL

    
METHOD reduce_1(l_value) CLASS HudTimer
        Self:f_modifier := JR_I64( Self:f_modifier - l_value )
    RETURN NIL

    
METHOD add_1(l_value) CLASS HudTimer
        Self:f_modifier := JR_I64( Self:f_modifier + l_value )
    RETURN NIL

    
METHOD getTimeChars_0() CLASS HudTimer
        RETURN Self:f_hundrethsString

    
METHOD getCurrentTotalDigits_0() CLASS HudTimer
        RETURN Self:f_totalDigits



