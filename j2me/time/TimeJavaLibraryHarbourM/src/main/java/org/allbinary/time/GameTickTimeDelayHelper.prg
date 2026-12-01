// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS GameTickTimeDelayHelper INHERIT JObject
   VAR f_timeDelta INIT 0
   VAR f_startTime INIT 0
   VAR f_lastStartTime INIT 0
   METHOD initFields_GameTickTimeDelayHelper()
   METHOD jinit_GameTickTimeDelayHelper_1(l_startTime)
   METHOD setStartTime_0()
   METHOD loop_0()
   METHOD getTimeFromStart_0()
ENDCLASS

CREATE CLASS GameTickTimeDelayHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameTickTimeDelayHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameTickTimeDelayHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameTickTimeDelayHelper_jstatics
   RETURN Self

METHOD initFields_GameTickTimeDelayHelper() CLASS GameTickTimeDelayHelper
   GameTickTimeDelayHelper_jcls()
   RETURN Self

    
METHOD jinit_GameTickTimeDelayHelper_1(l_startTime) CLASS GameTickTimeDelayHelper
   ::JObject:jinit_JObject_0()
   ::initFields_GameTickTimeDelayHelper()
        Self:f_startTime := l_startTime
        Self:f_lastStartTime := 0
   RETURN Self

    
METHOD setStartTime_0() CLASS GameTickTimeDelayHelper
        Self:f_startTime := System_jcls():currentTimeMillis_0()
        RETURN Self:f_startTime

    
METHOD loop_0() CLASS GameTickTimeDelayHelper
        IF ( Self:f_lastStartTime == Long_jcls():f_MIN_VALUE )
            Self:f_timeDelta := 0
        ELSE
            Self:f_timeDelta := JR_I64( System_jcls():currentTimeMillis_0() - Self:f_lastStartTime )
        ENDIF
    RETURN NIL

    
METHOD getTimeFromStart_0() CLASS GameTickTimeDelayHelper
        RETURN JR_I64( Self:f_startTime - Self:f_lastStartTime )



