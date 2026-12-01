// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS AnalogControllerHelper INHERIT JObject
   VAR f_reduceTimeFactor INIT 0
   VAR f_SCALE_VALUE INIT 0
   VAR f_rightTimeElapsedHelper
   VAR f_leftTimeElapsedHelper
   VAR f_downTimeElapsedHelper
   VAR f_upTimeElapsedHelper
   METHOD initFields_AnalogControllerHelper()
   METHOD jinit_AnalogControllerHelper_1(l_reduceTimeFactor)
   METHOD right_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue)
   METHOD left_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue)
   METHOD up_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue)
   METHOD down_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue)
ENDCLASS

CREATE CLASS AnalogControllerHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnalogControllerHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogControllerHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogControllerHelper_jstatics
   RETURN Self

METHOD initFields_AnalogControllerHelper() CLASS AnalogControllerHelper
   AnalogControllerHelper_jcls()
    ::f_SCALE_VALUE := AnalogControllerConfigurationFactory_jcls():getInstance_0():f_SCALE_VALUE
    ::f_rightTimeElapsedHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
    ::f_leftTimeElapsedHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
    ::f_downTimeElapsedHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
    ::f_upTimeElapsedHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
   RETURN Self

    
METHOD jinit_AnalogControllerHelper_1(l_reduceTimeFactor) CLASS AnalogControllerHelper
   ::JObject:jinit_JObject_0()
   ::initFields_AnalogControllerHelper()
        Self:f_reduceTimeFactor := l_reduceTimeFactor
   RETURN Self

    
METHOD right_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue) CLASS AnalogControllerHelper
        Self:f_rightTimeElapsedHelper:f_delay := (hb_bitShift( (JR_I32( Self:f_SCALE_VALUE - l_xAnalogValue )), - hb_bitAnd( Self:f_reduceTimeFactor, 31 ) ))
        IF Self:f_rightTimeElapsedHelper:isTimeTNT_0()
            l_collidableDestroyableDamageableLayer:right_0()
        ENDIF
    RETURN NIL

    
METHOD left_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue) CLASS AnalogControllerHelper
        Self:f_leftTimeElapsedHelper:f_delay := (hb_bitShift( (JR_I32( Self:f_SCALE_VALUE + l_xAnalogValue )), - hb_bitAnd( Self:f_reduceTimeFactor, 31 ) ))
        IF Self:f_leftTimeElapsedHelper:isTimeTNT_0()
            l_collidableDestroyableDamageableLayer:left_0()
        ENDIF
    RETURN NIL

    
METHOD up_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue) CLASS AnalogControllerHelper
        Self:f_upTimeElapsedHelper:f_delay := (hb_bitShift( (JR_I32( Self:f_SCALE_VALUE - l_xAnalogValue )), - hb_bitAnd( Self:f_reduceTimeFactor, 31 ) ))
        IF Self:f_upTimeElapsedHelper:isTimeTNT_0()
            l_collidableDestroyableDamageableLayer:up_0()
        ENDIF
    RETURN NIL

    
METHOD down_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue) CLASS AnalogControllerHelper
        Self:f_downTimeElapsedHelper:f_delay := (hb_bitShift( (JR_I32( Self:f_SCALE_VALUE + l_xAnalogValue )), - hb_bitAnd( Self:f_reduceTimeFactor, 31 ) ))
        IF Self:f_downTimeElapsedHelper:isTimeTNT_0()
            l_collidableDestroyableDamageableLayer:down_0()
        ENDIF
    RETURN NIL



