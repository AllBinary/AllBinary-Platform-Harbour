// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS TimeDelayHelper INHERIT JObject
   VAR f_startTime INIT 0
   VAR f_elapsedTimeAtPause INIT 0
   VAR f_delay INIT 0
   METHOD initFields_TimeDelayHelper()
   METHOD jinit_TimeDelayHelper_1(l_delay)
   METHOD isTimeTNT_0()
   METHOD isTimeSinceTNT_1(l_delay)
   METHOD isTime_1(l_currentTime)
   METHOD isTimeWithoutReset_1(l_currentTime)
   METHOD isTimeSince_2(l_delay, l_currentTime)
   METHOD getElapsedTNT_0()
   METHOD getElapsed_1(l_currentTime)
   METHOD isElapsed_2(l_currentTime, l_time)
   METHOD isElapsedTNT_1(l_time)
   METHOD setStartTime_1(l_startTime)
   METHOD getStartTime_0()
   METHOD setStartTimeTNT_0()
   METHOD pause_0()
   METHOD resume_0()
   METHOD toStringAt_1(l_currentTime)
   METHOD toString_0()
ENDCLASS

CREATE CLASS TimeDelayHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeDelayHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeDelayHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeDelayHelper_jstatics
   RETURN Self

METHOD initFields_TimeDelayHelper() CLASS TimeDelayHelper
   TimeDelayHelper_jcls()
    ::f_startTime := JR_I32( - ( 1 ) )
    ::f_elapsedTimeAtPause := Long_jcls():f_MIN_VALUE
   RETURN Self

    
METHOD jinit_TimeDelayHelper_1(l_delay) CLASS TimeDelayHelper
   ::JObject:jinit_JObject_0()
   ::initFields_TimeDelayHelper()
        Self:f_delay := l_delay
        ::setStartTimeTNT_0()
   RETURN Self

    
METHOD isTimeTNT_0() CLASS TimeDelayHelper
   LOCAL l_currentTime
        l_currentTime := System_jcls():currentTimeMillis_0()
        IF ( JR_I64( l_currentTime - Self:f_startTime ) > Self:f_delay )
            Self:f_startTime := l_currentTime
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isTimeSinceTNT_1(l_delay) CLASS TimeDelayHelper
   LOCAL l_currentTime
        l_currentTime := System_jcls():currentTimeMillis_0()
        IF ( JR_I64( l_currentTime - Self:f_startTime ) > l_delay )
            Self:f_startTime := l_currentTime
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isTime_1(l_currentTime) CLASS TimeDelayHelper
        IF ( JR_I64( l_currentTime - Self:f_startTime ) > Self:f_delay )
            Self:f_startTime := l_currentTime
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isTimeWithoutReset_1(l_currentTime) CLASS TimeDelayHelper
        IF ( JR_I64( l_currentTime - Self:f_startTime ) > Self:f_delay )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isTimeSince_2(l_delay, l_currentTime) CLASS TimeDelayHelper
        IF ( JR_I64( l_currentTime - Self:f_startTime ) > Self:f_delay )
            Self:f_startTime := l_currentTime
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD getElapsedTNT_0() CLASS TimeDelayHelper
        RETURN JR_I64( System_jcls():currentTimeMillis_0() - Self:f_startTime )

    
METHOD getElapsed_1(l_currentTime) CLASS TimeDelayHelper
        RETURN JR_I64( l_currentTime - Self:f_startTime )

    
METHOD isElapsed_2(l_currentTime, l_time) CLASS TimeDelayHelper
        IF ( ::getElapsed_1( l_currentTime ) > l_time )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isElapsedTNT_1(l_time) CLASS TimeDelayHelper
        IF ( ::getElapsedTNT_0() > l_time )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD setStartTime_1(l_startTime) CLASS TimeDelayHelper
        Self:f_startTime := l_startTime
    RETURN NIL

    
METHOD getStartTime_0() CLASS TimeDelayHelper
        RETURN Self:f_startTime

    
METHOD setStartTimeTNT_0() CLASS TimeDelayHelper
        Self:f_startTime := System_jcls():currentTimeMillis_0()
    RETURN NIL

    
METHOD pause_0() CLASS TimeDelayHelper
        Self:f_elapsedTimeAtPause := ::getElapsedTNT_0()
        Self:f_startTime := Long_jcls():f_MAX_VALUE
    RETURN NIL

    
METHOD resume_0() CLASS TimeDelayHelper
        IF ( Self:f_elapsedTimeAtPause != Long_jcls():f_MIN_VALUE )
            Self:f_startTime := JR_I64( System_jcls():currentTimeMillis_0() + Self:f_elapsedTimeAtPause )
            Self:f_elapsedTimeAtPause := Long_jcls():f_MIN_VALUE
            ::setStartTimeTNT_0()
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toStringAt_1(l_currentTime) CLASS TimeDelayHelper
   LOCAL l_elapsed, l_commonLabels, l_elapsedAsString
        l_elapsed := ::getElapsed_1( l_currentTime )
        IF ( l_elapsed > 0 )
            l_commonLabels := CommonLabels_jcls():getInstance_0()
            l_elapsedAsString := Long_jcls():toString_1( l_elapsed )
            RETURN StringMaker():jinit_StringMaker_0():append_1( l_commonLabels:f_START ):appendlong_1( Self:f_startTime ):append_1( l_commonLabels:f_CURRENT ):appendlong_1( l_currentTime ):append_1( l_commonLabels:f_ELAPSED ):append_1( l_elapsedAsString ):toString_0()
        ELSE
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS TimeDelayHelper
   LOCAL l_currentTime, l_elapsed, l_commonLabels, l_elapsedAsString
        l_currentTime := System_jcls():currentTimeMillis_0()
        l_elapsed := ::getElapsed_1( l_currentTime )
        IF ( l_elapsed > 0 )
            l_commonLabels := CommonLabels_jcls():getInstance_0()
            l_elapsedAsString := Long_jcls():toString_1( l_elapsed )
            RETURN StringMaker():jinit_StringMaker_0():append_1( l_commonLabels:f_START ):appendlong_1( Self:f_startTime ):append_1( l_commonLabels:f_CURRENT ):appendlong_1( l_currentTime ):append_1( l_commonLabels:f_ELAPSED ):append_1( l_elapsedAsString ):toString_0()
        ELSE
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        ENDIF
    RETURN NIL



