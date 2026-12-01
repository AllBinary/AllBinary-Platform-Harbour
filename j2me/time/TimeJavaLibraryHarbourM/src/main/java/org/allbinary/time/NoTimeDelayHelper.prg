// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS NoTimeDelayHelper INHERIT TimeDelayHelper
   METHOD initFields_NoTimeDelayHelper()
   METHOD jinit_NoTimeDelayHelper_0()
   METHOD isTimeTNT_0()
   METHOD isTimeSinceTNT_1(l_delay)
   METHOD isTime_1(l_currentTime)
   METHOD isTimeSince_2(l_delay, l_currentTime)
ENDCLASS

CREATE CLASS NoTimeDelayHelper_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
ENDCLASS

FUNCTION NoTimeDelayHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoTimeDelayHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoTimeDelayHelper_jstatics
    ::f_SINGLETON := NoTimeDelayHelper():jinit_NoTimeDelayHelper_0()
   RETURN Self

METHOD initFields_NoTimeDelayHelper() CLASS NoTimeDelayHelper
   NoTimeDelayHelper_jcls()
   RETURN Self

    
METHOD jinit_NoTimeDelayHelper_0() CLASS NoTimeDelayHelper
        ::TimeDelayHelper:jinit_TimeDelayHelper_1( 0 )
        ::initFields_NoTimeDelayHelper()
   RETURN Self

    
METHOD isTimeTNT_0() CLASS NoTimeDelayHelper
        RETURN .T.

    
METHOD isTimeSinceTNT_1(l_delay) CLASS NoTimeDelayHelper
        RETURN .T.

    
METHOD isTime_1(l_currentTime) CLASS NoTimeDelayHelper
        RETURN .T.

    
METHOD isTimeSince_2(l_delay, l_currentTime) CLASS NoTimeDelayHelper
        RETURN .T.



