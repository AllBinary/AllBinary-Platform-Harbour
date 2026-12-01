// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS ProfilingRefreshHelper INHERIT AndroidGameStatistics
   VAR f_firstTime INIT .F.
   VAR f_bestFrameProcessingTime INIT 0
   VAR f_worstFrameProcessingTime INIT 0
   VAR f_frameProcessingTimeElapsed INIT 0
   METHOD initFields_ProfilingRefreshHelper()
   METHOD jinit_ProfilingRefreshHelper_0()
   METHOD initView_1(l_view)
   METHOD nextFrame_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS ProfilingRefreshHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ProfilingRefreshHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfilingRefreshHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfilingRefreshHelper_jstatics
    ::f_instance := ProfilingRefreshHelper():jinit_ProfilingRefreshHelper_0()
   RETURN Self

METHOD initFields_ProfilingRefreshHelper() CLASS ProfilingRefreshHelper
   ProfilingRefreshHelper_jcls()
    ::f_firstTime := .T.
   RETURN Self

    
METHOD getInstance_0() CLASS ProfilingRefreshHelper_jstatics
        RETURN ProfilingRefreshHelper_jcls():f_instance

    
METHOD jinit_ProfilingRefreshHelper_0() CLASS ProfilingRefreshHelper
   ::AndroidGameStatistics:jinit_AndroidGameStatistics_0()
   ::initFields_ProfilingRefreshHelper()
   RETURN Self

    
METHOD initView_1(l_view) CLASS ProfilingRefreshHelper
        ::AndroidGameStatistics:initView_1( l_view )
        Self:f_frameProcessingTimeElapsed := ::getTimeDelayHelper_0():getStartTime_0()
        Self:f_bestFrameProcessingTime := Integer_jcls():f_MAX_VALUE
        Self:f_worstFrameProcessingTime := 0
    RETURN NIL

    
METHOD nextFrame_0() CLASS ProfilingRefreshHelper
        Self:f_frameProcessingTimeElapsed := JR_I64( System_jcls():currentTimeMillis_0() - Self:f_frameProcessingTimeElapsed )
        IF ( Self:f_firstTime != .T. )
            IF ( Self:f_frameProcessingTimeElapsed > Self:f_worstFrameProcessingTime )
                Self:f_worstFrameProcessingTime := JR_I32( Self:f_frameProcessingTimeElapsed )
            ENDIF
            IF ( Self:f_frameProcessingTimeElapsed < Self:f_bestFrameProcessingTime )
                Self:f_bestFrameProcessingTime := JR_I32( Self:f_frameProcessingTimeElapsed )
            ENDIF
        ELSE
            Self:f_firstTime := .F.
        ENDIF
        ::AndroidGameStatistics:nextFrame_0()
    RETURN NIL

    
METHOD toString_0() CLASS ProfilingRefreshHelper
        RETURN StringMaker():jinit_StringMaker_0():append_1( ::AndroidGameStatistics:toString_0() ):append_1( e" Worst: " ):appendint_1( Self:f_worstFrameProcessingTime ):append_1( e" Best: " ):appendint_1( Self:f_bestFrameProcessingTime ):toString_0()



