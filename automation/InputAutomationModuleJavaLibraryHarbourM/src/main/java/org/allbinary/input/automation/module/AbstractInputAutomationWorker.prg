// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS AbstractInputAutomationWorker INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_index INIT 0
   VAR f_running INIT .F.
   VAR f_inputAutomationActionInterface
   VAR f_captureWorkerInterface
   VAR f_imageComparisonWorker
   VAR f_motionRectanglesWorker
   VAR f_captureThread
   MESSAGE initFields_AbstractInputAutomationWorker METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AbstractInputAutomationWorker_1 METHOD jm2(l_inputAutomationActionInterface)
   METHOD setThread_1(l_thread)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD isAnyDataWorkerRunning_0()
   METHOD startDataWorkers_0()
   METHOD waitForDataWorkers_0()
   METHOD stopDataWorkers_0()
   METHOD process_0()
   METHOD run_0()
   MESSAGE getInputAutomationActionInterface_0 METHOD jm3()
   MESSAGE setInputAutomationActionInterface_1 METHOD jm4(l_inputAutomationActionInterface)
   METHOD getCaptureWorker_0()
   METHOD setCaptureWorker_1(l_captureWorkerInterface)
   METHOD getImageComparisonWorker_0()
   METHOD setImageComparisonWorker_1(l_imageComparisonWorker)
   METHOD getMotionRectanglesWorker_0()
   METHOD setMotionRectanglesWorker_1(l_motionRectanglesWorker)
ENDCLASS

CREATE CLASS AbstractInputAutomationWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbstractInputAutomationWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbstractInputAutomationWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbstractInputAutomationWorker_jstatics
   RETURN Self

METHOD jm1() CLASS AbstractInputAutomationWorker
   AbstractInputAutomationWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AbstractInputAutomationWorker
   RETURN " RunnableInterface " + ::JObject:jifaces()

    
METHOD jm2(l_inputAutomationActionInterface) CLASS AbstractInputAutomationWorker
   ::JObject:jinit_JObject_0()
   ::initFields_AbstractInputAutomationWorker()
   RETURN Self

    
METHOD setThread_1(l_thread) CLASS AbstractInputAutomationWorker
    RETURN NIL

    
METHOD isRunning_0() CLASS AbstractInputAutomationWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS AbstractInputAutomationWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD isAnyDataWorkerRunning_0() CLASS AbstractInputAutomationWorker
        IF ( ( Self:f_captureThread != NIL ) .AND. (( ( ( Self:f_captureThread:isAlive_0() .OR. ::getCaptureWorker_0():isRunning_0() ) .OR. ::getMotionRectanglesWorker_0():isRunning_0() ) .OR. ::getImageComparisonWorker_0():isRunning_0() )) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD startDataWorkers_0() CLASS AbstractInputAutomationWorker
        IF ( ! ::isAnyDataWorkerRunning_0() )
            Self:f_captureThread := JThread():jinit_JThread_1( ::getCaptureWorker_0() )
            Self:f_logUtil:putF_3( ( e"Starting CaptureWorkers - Need more images - Thread State: " + Self:f_captureThread:getState_0():toString_0() ), Self, e"startCaptureWorkers" )
            Self:f_captureThread:start_0()
        ENDIF
    RETURN NIL

    
METHOD waitForDataWorkers_0() CLASS AbstractInputAutomationWorker
        DO WHILE ::isAnyDataWorkerRunning_0()
            Self:f_logUtil:putF_3( e"Waiting", Self, Self:f_commonStrings:f_RUN )
            JThread_jcls():sleep_1( 250 )
        ENDDO
    RETURN NIL

    
METHOD stopDataWorkers_0() CLASS AbstractInputAutomationWorker
        ::getCaptureWorker_0():setRunning_1( .F. )
    RETURN NIL

    
METHOD process_0() CLASS AbstractInputAutomationWorker
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD run_0() CLASS AbstractInputAutomationWorker
   LOCAL l_timeHelper, jvcN71221, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            DO WHILE ::isRunning_0()
                l_timeHelper:setStartTimeTNT_0()
                ::process_0()
                Self:f_index++
                Self:f_logUtil:putF_3( ( ( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ) + e" Index: " ) + JR_Str( Self:f_index ) ), Self, Self:f_commonStrings:f_RUN )
            ENDDO
            ::stopDataWorkers_0()
            ::waitForDataWorkers_0()
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN71221
            IF ValType( jvcN71221 ) != "C"
                jvcN71221 := JR_Caught( jvcN71221 )
                IF JR_InstanceOf( jvcN71221, "Exception" )
                l_e := jvcN71221
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN71221 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm3() CLASS AbstractInputAutomationWorker
        RETURN Self:f_inputAutomationActionInterface

    
METHOD jm4(l_inputAutomationActionInterface) CLASS AbstractInputAutomationWorker
        Self:f_inputAutomationActionInterface := l_inputAutomationActionInterface
    RETURN NIL

    
METHOD getCaptureWorker_0() CLASS AbstractInputAutomationWorker
        RETURN Self:f_captureWorkerInterface

    
METHOD setCaptureWorker_1(l_captureWorkerInterface) CLASS AbstractInputAutomationWorker
        Self:f_captureWorkerInterface := l_captureWorkerInterface
    RETURN NIL

    
METHOD getImageComparisonWorker_0() CLASS AbstractInputAutomationWorker
        RETURN Self:f_imageComparisonWorker

    
METHOD setImageComparisonWorker_1(l_imageComparisonWorker) CLASS AbstractInputAutomationWorker
        Self:f_imageComparisonWorker := l_imageComparisonWorker
    RETURN NIL

    
METHOD getMotionRectanglesWorker_0() CLASS AbstractInputAutomationWorker
        RETURN Self:f_motionRectanglesWorker

    
METHOD setMotionRectanglesWorker_1(l_motionRectanglesWorker) CLASS AbstractInputAutomationWorker
        Self:f_motionRectanglesWorker := l_motionRectanglesWorker
    RETURN NIL



