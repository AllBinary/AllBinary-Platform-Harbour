// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS SaveMotionRectanglesResultsWorker INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_running INIT .F.
   VAR f_motionRectanglesVector
   MESSAGE initFields_SaveMotionRectanglesResultsWorker METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SaveMotionRectanglesResultsWorker_0 METHOD jm2()
   METHOD getMotionRectanglesVector_0()
   MESSAGE onMotionRectanglesImageCompariso_0136180a9c METHOD jm3(l_motionRectanglesResultsEvent)
   METHOD onEvent_1(l_allBinaryEventObject)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD run_0()
ENDCLASS

CREATE CLASS SaveMotionRectanglesResultsWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SaveMotionRectanglesResultsWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SaveMotionRectanglesResultsWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SaveMotionRectanglesResultsWorker_jstatics
   RETURN Self

METHOD jm1() CLASS SaveMotionRectanglesResultsWorker
   SaveMotionRectanglesResultsWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS SaveMotionRectanglesResultsWorker
   RETURN " MotionRectanglesResultsListener " + ::JObject:jifaces()

    
METHOD jm2() CLASS SaveMotionRectanglesResultsWorker
   ::JObject:jinit_JObject_0()
   ::initFields_SaveMotionRectanglesResultsWorker()
        Self:f_motionRectanglesVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getMotionRectanglesVector_0() CLASS SaveMotionRectanglesResultsWorker
        RETURN Self:f_motionRectanglesVector

    
METHOD jm3(l_motionRectanglesResultsEvent) CLASS SaveMotionRectanglesResultsWorker
        ::getMotionRectanglesVector_0():add_1( l_motionRectanglesResultsEvent )
        ::run_0()
    RETURN NIL

    
METHOD onEvent_1(l_allBinaryEventObject) CLASS SaveMotionRectanglesResultsWorker
        ::onMotionRectanglesImageCompariso_0136180a9c( l_allBinaryEventObject )
    RETURN NIL

    
METHOD isRunning_0() CLASS SaveMotionRectanglesResultsWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS SaveMotionRectanglesResultsWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD run_0() CLASS SaveMotionRectanglesResultsWorker
   LOCAL l_timeHelper, l_motionRectanglesResultsEvent, l_motionRectangles, jvcN69840, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            l_timeHelper:setStartTimeTNT_0()
            l_motionRectanglesResultsEvent := ::getMotionRectanglesVector_0():get_1( 0 )
            l_motionRectangles := l_motionRectanglesResultsEvent:getMotionRectangles_0()
            MotionRectanglesImageInputOutput():jinit_MotionRectanglesImageInputOutput_0():save_2( l_motionRectangles, l_motionRectanglesResultsEvent:getFrame_0() )
            ::getMotionRectanglesVector_0():remove_1( l_motionRectangles )
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ), Self, Self:f_commonStrings:f_RUN )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN69840
            IF ValType( jvcN69840 ) != "C"
                jvcN69840 := JR_Caught( jvcN69840 )
                IF JR_InstanceOf( jvcN69840, "Exception" )
                l_e := jvcN69840
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN69840 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



