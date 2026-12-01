// Generated Code Do Not Modify
// package org.allbinary.input.media.image.capture
#include "hbclass.ch"

CREATE CLASS SaveCapturedImageWorker INHERIT BasicEventHandler
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_running INIT .F.
   VAR f_capturedImageWorkerResultsEventVector
   METHOD initFields_SaveCapturedImageWorker()
   METHOD jifaces()
   METHOD jinit_SaveCapturedImageWorker_0()
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD onCaptureEvent_1(l_capturedImageEvent)
   METHOD onEvent_1(l_allBinaryEventObject)
   METHOD run_0()
ENDCLASS

CREATE CLASS SaveCapturedImageWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SaveCapturedImageWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SaveCapturedImageWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SaveCapturedImageWorker_jstatics
   RETURN Self

METHOD initFields_SaveCapturedImageWorker() CLASS SaveCapturedImageWorker
   SaveCapturedImageWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_capturedImageWorkerResultsEventVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS SaveCapturedImageWorker
   RETURN " CapturedImageWorkerResultsListener " + ::BasicEventHandler:jifaces()

    
METHOD jinit_SaveCapturedImageWorker_0() CLASS SaveCapturedImageWorker
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_SaveCapturedImageWorker()
   RETURN Self

    
METHOD isRunning_0() CLASS SaveCapturedImageWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS SaveCapturedImageWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD onCaptureEvent_1(l_capturedImageEvent) CLASS SaveCapturedImageWorker
        Self:f_capturedImageWorkerResultsEventVector:add_1( l_capturedImageEvent )
        ::run_0()
    RETURN NIL

    
METHOD onEvent_1(l_allBinaryEventObject) CLASS SaveCapturedImageWorker
        ::onCaptureEvent_1( l_allBinaryEventObject )
    RETURN NIL

    
METHOD run_0() CLASS SaveCapturedImageWorker
   LOCAL l_timeHelper, l_capturedImageWorkerResultsEvent, l_screenBufferedImage, jvcN69821, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            l_timeHelper:setStartTimeTNT_0()
            l_capturedImageWorkerResultsEvent := (Self:f_capturedImageWorkerResultsEventVector:get_1( 0 ))
            l_screenBufferedImage := l_capturedImageWorkerResultsEvent:getBufferedImage_0()
            CapturedImageInputOutput():jinit_CapturedImageInputOutput_0():save_2( l_screenBufferedImage, l_capturedImageWorkerResultsEvent:getFrame_0() )
            Self:f_capturedImageWorkerResultsEventVector:remove_1( l_capturedImageWorkerResultsEvent )
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ), Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .F. )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN69821
            IF ValType( jvcN69821 ) != "C"
                jvcN69821 := JR_Caught( jvcN69821 )
                IF JR_InstanceOf( jvcN69821, "Exception" )
                l_e := jvcN69821
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN69821 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



