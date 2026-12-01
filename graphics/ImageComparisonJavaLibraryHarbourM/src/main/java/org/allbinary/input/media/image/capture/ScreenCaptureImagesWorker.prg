// Generated Code Do Not Modify
// package org.allbinary.input.media.image.capture
#include "hbclass.ch"

CREATE CLASS ScreenCaptureImagesWorker INHERIT BasicEventHandler
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_running INIT .F.
   VAR f_screenScavangerRobot
   METHOD initFields_ScreenCaptureImagesWorker()
   METHOD jifaces()
   METHOD jinit_ScreenCaptureImagesWorker_0()
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD setThread_1(l_thread)
   METHOD run_0()
ENDCLASS

CREATE CLASS ScreenCaptureImagesWorker_jstatics
   VAR f_index INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION ScreenCaptureImagesWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenCaptureImagesWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenCaptureImagesWorker_jstatics
   RETURN Self

METHOD initFields_ScreenCaptureImagesWorker() CLASS ScreenCaptureImagesWorker
   ScreenCaptureImagesWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ScreenCaptureImagesWorker
   RETURN " CaptureWorkerInterface " + ::BasicEventHandler:jifaces()

    
METHOD jinit_ScreenCaptureImagesWorker_0() CLASS ScreenCaptureImagesWorker
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_ScreenCaptureImagesWorker()
        ::f_screenScavangerRobot := ScreenScavangerRobot():jinit_ScreenScavangerRobot_0()
        ScreenCaptureImagesWorker_jcls():f_index := ProcessingFrameIndexFactory_jcls():next_0()
   RETURN Self

    
METHOD isRunning_0() CLASS ScreenCaptureImagesWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS ScreenCaptureImagesWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD setThread_1(l_thread) CLASS ScreenCaptureImagesWorker
    RETURN NIL

    
METHOD run_0() CLASS ScreenCaptureImagesWorker
   LOCAL l_timeHelper, l_bufferedImage, l_frame, l_capturedImageEvent, jvcN70439, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            DO WHILE ::isRunning_0()
                l_timeHelper:setStartTimeTNT_0()
                l_bufferedImage := Self:f_screenScavangerRobot:getScreenAsBufferedImages_0()[ 1 ]
                l_frame := ScreenCaptureImagesWorker_jcls():f_index
                ScreenCaptureImagesWorker_jcls():f_index++
                CapturedBufferedImagesCacheSingleton_jcls():getInstance_0():add_1( BufferedImageFrameCacheable():jinit_BufferedImageFrameCacheable_2( l_bufferedImage, l_frame ) )
                l_capturedImageEvent := CapturedImageWorkerResultsEvent():jinit_CapturedImageWorkerResultsEvent_3( Self, l_frame, l_bufferedImage )
                ::fireEvent_1( l_capturedImageEvent )
                Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ), Self, Self:f_commonStrings:f_RUN )
                ::setRunning_1( .F. )
            ENDDO
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN70439
            IF ValType( jvcN70439 ) != "C"
                jvcN70439 := JR_Caught( jvcN70439 )
                IF JR_InstanceOf( jvcN70439, "Exception" )
                l_e := jvcN70439
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN70439 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



