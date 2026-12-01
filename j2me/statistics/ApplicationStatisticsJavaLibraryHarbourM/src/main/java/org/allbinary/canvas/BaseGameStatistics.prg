// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS BaseGameStatistics INHERIT JObject
   VAR f_timeDelayHelper
   VAR f_updateDelayHelper
   VAR f_totalRefreshes INIT 0
   VAR f_totalFrames INIT 0
   VAR f_gameTickTimeDelayHelper
   VAR f_DEFAULT_SCALE_FACTOR INIT 0
   VAR f_NOT
   VAR f_EMPTY_STRING
   VAR f_STRING_ARRAY
   VAR f_SPACE_CHAR INIT 0
   VAR f_PLUS_CHAR INIT 0
   VAR f_X_CHAR INIT 0
   VAR f_CHAR_ARRAY
   VAR f_primitiveLongSingleton
   METHOD initFields_BaseGameStatistics()
   METHOD jinit_BaseGameStatistics_0()
   METHOD init_0()
   METHOD add_1(l_string)
   METHOD process_0()
   METHOD nextFrame_0()
   METHOD nextRefresh_0()
   METHOD getRefreshRate_0()
   METHOD getTimeDelayHelper_0()
   METHOD to2DCharArray_0()
   METHOD toStringArray_0()
   METHOD toStringAt_1(l_totalTime)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BaseGameStatistics_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseGameStatistics_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseGameStatistics_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseGameStatistics_jstatics
   RETURN Self

METHOD initFields_BaseGameStatistics() CLASS BaseGameStatistics
   BaseGameStatistics_jcls()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( Integer_jcls():f_MAX_VALUE )
    ::f_updateDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 2000 )
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
    ::f_DEFAULT_SCALE_FACTOR := ScaleFactorFactory_jcls():getInstance_0():f_DEFAULT_SCALE_FACTOR
    ::f_NOT := e"Not enough Time to Calculate"
    ::f_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_STRING_ARRAY := { e" Total Time: ", Self:f_EMPTY_STRING, e" Total Frames: ", Self:f_EMPTY_STRING, e" Frames/10 Sec: ", Self:f_EMPTY_STRING, e" Total Paints: ", Self:f_EMPTY_STRING, e" Paints/10 Sec: ", Self:f_EMPTY_STRING }
    ::f_SPACE_CHAR := 32
    ::f_PLUS_CHAR := 43
    ::f_X_CHAR := 88
    ::f_CHAR_ARRAY := { { 70, 114, 97, 109, 101, 115, 47, 49, 48, 32, 83, 101, 99, 58 }, { 88, 88 }, { 80, 97, 105, 110, 116, 115, 47, 49, 48, 32, 83, 101, 99, 58 }, { 88, 88 } }
    ::f_primitiveLongSingleton := PrimitiveLongSingleton_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BaseGameStatistics_0() CLASS BaseGameStatistics
   ::JObject:jinit_JObject_0()
   ::initFields_BaseGameStatistics()
   RETURN Self

    
METHOD init_0() CLASS BaseGameStatistics
        Self:f_timeDelayHelper:setStartTimeTNT_0()
        Self:f_totalRefreshes := 0
        Self:f_totalFrames := 0
    RETURN NIL

    
METHOD add_1(l_string) CLASS BaseGameStatistics
    RETURN NIL

    
METHOD process_0() CLASS BaseGameStatistics
    RETURN NIL

    
METHOD nextFrame_0() CLASS BaseGameStatistics
        Self:f_totalFrames++
    RETURN NIL

    
METHOD nextRefresh_0() CLASS BaseGameStatistics
        Self:f_totalRefreshes++
    RETURN NIL

    
METHOD getRefreshRate_0() CLASS BaseGameStatistics
   LOCAL l_elapsed, l_time
        l_elapsed := Self:f_timeDelayHelper:getElapsed_1( Self:f_gameTickTimeDelayHelper:f_startTime )
        IF ( l_elapsed > 1 )
            l_time := JR_I16( (JR_LDiv( Self:f_totalRefreshes, (hb_bitShift( l_elapsed, - hb_bitAnd( Self:f_DEFAULT_SCALE_FACTOR, 63 ) )) )) )
            RETURN l_time
        ELSE
            RETURN 0
        ENDIF
    RETURN NIL

    
METHOD getTimeDelayHelper_0() CLASS BaseGameStatistics
        RETURN Self:f_timeDelayHelper

    
METHOD to2DCharArray_0() CLASS BaseGameStatistics
   LOCAL l_totalTime, l_framesPerSec, l_tens, l_removeTens, l_refreshesPerSec
        l_totalTime := Self:f_timeDelayHelper:getElapsed_1( Self:f_gameTickTimeDelayHelper:f_startTime )
        l_totalTime := (hb_bitShift( l_totalTime, - hb_bitAnd( Self:f_DEFAULT_SCALE_FACTOR, 63 ) ))
        IF ( ( l_totalTime > 0 ) .AND. Self:f_updateDelayHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime ) )
            l_framesPerSec := JR_I32( (JR_LDiv( Self:f_totalFrames, l_totalTime )) )
            IF ( l_framesPerSec < 10 )
                Self:f_CHAR_ARRAY[ 2 ][ 1 ] := Self:f_SPACE_CHAR
                Self:f_CHAR_ARRAY[ 2 ][ 2 ] := Self:f_primitiveLongSingleton:f_NUMBER_CHAR_ARRAY[ l_framesPerSec + 1 ]
            ELSEIF ( l_framesPerSec < 100 )
                l_tens := JR_IDiv( l_framesPerSec, 10 )
                l_removeTens := JR_I32( l_tens * 10 )
                Self:f_CHAR_ARRAY[ 2 ][ 1 ] := Self:f_primitiveLongSingleton:f_NUMBER_CHAR_ARRAY[ l_tens + 1 ]
                Self:f_CHAR_ARRAY[ 2 ][ 2 ] := Self:f_primitiveLongSingleton:f_NUMBER_CHAR_ARRAY[ JR_I32( l_framesPerSec - l_removeTens ) + 1 ]
            ELSE
                Self:f_CHAR_ARRAY[ 2 ][ 1 ] := Self:f_PLUS_CHAR
                Self:f_CHAR_ARRAY[ 2 ][ 2 ] := Self:f_PLUS_CHAR
            ENDIF
            l_refreshesPerSec := JR_I32( (JR_LDiv( Self:f_totalRefreshes, l_totalTime )) )
            IF ( l_refreshesPerSec < 10 )
                Self:f_CHAR_ARRAY[ 4 ][ 1 ] := Self:f_X_CHAR
                Self:f_CHAR_ARRAY[ 4 ][ 2 ] := Self:f_primitiveLongSingleton:f_NUMBER_CHAR_ARRAY[ l_refreshesPerSec + 1 ]
            ELSEIF ( l_refreshesPerSec < 100 )
                l_tens := JR_IDiv( l_refreshesPerSec, 10 )
                l_removeTens := JR_I32( l_tens * 10 )
                Self:f_CHAR_ARRAY[ 4 ][ 1 ] := Self:f_primitiveLongSingleton:f_NUMBER_CHAR_ARRAY[ JR_IDiv( l_refreshesPerSec, 10 ) + 1 ]
                Self:f_CHAR_ARRAY[ 4 ][ 2 ] := Self:f_primitiveLongSingleton:f_NUMBER_CHAR_ARRAY[ JR_I32( l_refreshesPerSec - l_removeTens ) + 1 ]
            ELSE
                Self:f_CHAR_ARRAY[ 4 ][ 1 ] := Self:f_PLUS_CHAR
                Self:f_CHAR_ARRAY[ 4 ][ 2 ] := Self:f_PLUS_CHAR
            ENDIF
        ENDIF
        RETURN Self:f_CHAR_ARRAY

    
METHOD toStringArray_0() CLASS BaseGameStatistics
   LOCAL l_totalTime, l_string
        l_totalTime := Self:f_timeDelayHelper:getElapsed_1( Self:f_gameTickTimeDelayHelper:f_startTime )
        l_totalTime := (JR_LDiv( l_totalTime, 10000 ))
        IF ( l_totalTime > 0 )
            Self:f_STRING_ARRAY[ 2 ] := Long_jcls():toString_1( l_totalTime )
            Self:f_STRING_ARRAY[ 4 ] := Long_jcls():toString_1( Self:f_totalFrames )
            Self:f_STRING_ARRAY[ 6 ] := Long_jcls():toString_1( JR_LDiv( Self:f_totalFrames, l_totalTime ) )
            Self:f_STRING_ARRAY[ 8 ] := Long_jcls():toString_1( Self:f_totalRefreshes )
            Self:f_STRING_ARRAY[ 10 ] := Long_jcls():toString_1( JR_LDiv( Self:f_totalRefreshes, l_totalTime ) )
        ELSE
            l_string := Self:f_EMPTY_STRING
            Self:f_STRING_ARRAY[ 2 ] := l_string
            Self:f_STRING_ARRAY[ 4 ] := l_string
            Self:f_STRING_ARRAY[ 6 ] := l_string
            Self:f_STRING_ARRAY[ 8 ] := l_string
            Self:f_STRING_ARRAY[ 10 ] := l_string
        ENDIF
        RETURN Self:f_STRING_ARRAY

    
METHOD toStringAt_1(l_totalTime) CLASS BaseGameStatistics
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_STRING_ARRAY[ 1 ] )
        l_stringBuffer:appendlong_1( l_totalTime )
        l_stringBuffer:append_1( Self:f_STRING_ARRAY[ 3 ] )
        l_stringBuffer:appendlong_1( Self:f_totalFrames )
        l_stringBuffer:append_1( Self:f_STRING_ARRAY[ 5 ] )
        l_stringBuffer:appendlong_1( JR_LDiv( Self:f_totalFrames, l_totalTime ) )
        IF ( Self:f_totalRefreshes > 0 )
            l_stringBuffer:append_1( Self:f_STRING_ARRAY[ 7 ] )
            l_stringBuffer:appendlong_1( Self:f_totalRefreshes )
            l_stringBuffer:append_1( Self:f_STRING_ARRAY[ 9 ] )
            l_stringBuffer:appendlong_1( JR_LDiv( Self:f_totalRefreshes, l_totalTime ) )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD toString_0() CLASS BaseGameStatistics
   LOCAL l_totalTime
        l_totalTime := Self:f_timeDelayHelper:getElapsed_1( Self:f_gameTickTimeDelayHelper:f_startTime )
        l_totalTime := (JR_LDiv( l_totalTime, 1000 ))
        IF ( l_totalTime > 0 )
            RETURN ::toStringAt_1( l_totalTime )
        ELSE
            RETURN Self:f_NOT
        ENDIF
    RETURN NIL



