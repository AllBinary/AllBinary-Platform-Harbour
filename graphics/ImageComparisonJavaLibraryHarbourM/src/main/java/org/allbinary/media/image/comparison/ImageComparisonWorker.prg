// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ImageComparisonWorker INHERIT BasicEventHandler
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_bufferedImageVector
   VAR f_imageComparatorConstraintsInterface
   VAR f_imageComparator
   VAR f_running INIT .F.
   VAR f_index2 INIT 0
   METHOD initFields_ImageComparisonWorker()
   METHOD jifaces()
   METHOD jinit_ImageComparisonWorker_1(l_imageComparatorConstraintsInterface)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD onCaptureEvent_1(l_capturedImageWorkerResultsEvent)
   METHOD onEvent_1(l_allBinaryEventObject)
   METHOD run_0()
ENDCLASS

CREATE CLASS ImageComparisonWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonWorker_jstatics
   RETURN Self

METHOD initFields_ImageComparisonWorker() CLASS ImageComparisonWorker
   ImageComparisonWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_bufferedImageVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS ImageComparisonWorker
   RETURN " CapturedImageWorkerResultsListener " + ::BasicEventHandler:jifaces()

    
METHOD jinit_ImageComparisonWorker_1(l_imageComparatorConstraintsInterface) CLASS ImageComparisonWorker
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_ImageComparisonWorker()
        Self:f_imageComparatorConstraintsInterface := l_imageComparatorConstraintsInterface
        Self:f_imageComparator := ImageComparator():jinit_ImageComparator_1( l_imageComparatorConstraintsInterface )
   RETURN Self

    
METHOD isRunning_0() CLASS ImageComparisonWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS ImageComparisonWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD onCaptureEvent_1(l_capturedImageWorkerResultsEvent) CLASS ImageComparisonWorker
        Self:f_bufferedImageVector:add_1( l_capturedImageWorkerResultsEvent )
        IF ( Self:f_bufferedImageVector:size_0() > 1 )
            ::run_0()
        ENDIF
    RETURN NIL

    
METHOD onEvent_1(l_allBinaryEventObject) CLASS ImageComparisonWorker
        ::onCaptureEvent_1( l_allBinaryEventObject )
    RETURN NIL

    
METHOD run_0() CLASS ImageComparisonWorker
   LOCAL l_timeHelper, l_capturedImageWorkerResultsEvent, l_imageComparisonResult, l_frame, l_imageComparisonResultFrameCacheable, l_message, jvcN70508, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            l_timeHelper:setStartTimeTNT_0()
            IF Self:f_imageComparatorConstraintsInterface:isFrameAllowed_1( Self:f_index2 )
                l_capturedImageWorkerResultsEvent := JR_NewArray( 2, NIL )
                l_capturedImageWorkerResultsEvent[ 1 ] := Self:f_bufferedImageVector:get_1( 0 )
                l_capturedImageWorkerResultsEvent[ 2 ] := Self:f_bufferedImageVector:get_1( 1 )
                IF ( Self:f_imageComparatorConstraintsInterface:isImageValid_1( l_capturedImageWorkerResultsEvent[ 1 ]:getBufferedImage_0() ) .AND. Self:f_imageComparatorConstraintsInterface:isImageValid_1( l_capturedImageWorkerResultsEvent[ 2 ]:getBufferedImage_0() ) )
                    l_imageComparisonResult := Self:f_imageComparator:compare_5( l_capturedImageWorkerResultsEvent[ 1 ]:getBufferedImage_0(), l_capturedImageWorkerResultsEvent[ 2 ]:getBufferedImage_0(), l_capturedImageWorkerResultsEvent[ 1 ]:getFrame_0(), l_capturedImageWorkerResultsEvent[ 2 ]:getFrame_0(), 0 )
                    l_frame := l_capturedImageWorkerResultsEvent[ 2 ]:getFrame_0()
                    l_imageComparisonResultFrameCacheable := ImageComparisonResultFrameCacheable():jinit_ImageComparisonResultFrameCacheable_2( l_imageComparisonResult, l_frame )
                    ImageComparisonResultCacheSingleton_jcls():getInstance_0():add_1( l_imageComparisonResultFrameCacheable )
                    ::fireEvent_1( ImageComparisonResultsEvent():jinit_ImageComparisonResultsEvent_2( Self, l_imageComparisonResult ) )
                    Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Image Comparison Result: " ):append_1( l_imageComparisonResult:toString_0() ):append_1( e" for frame: " ):appendlong_1( l_frame ):toString_0(), Self, Self:f_commonStrings:f_RUN )
                ELSE
                    Self:f_logUtil:putF_3( e"An Image Was Not Valid: Image Worker Event Processing terminated", Self, Self:f_commonStrings:f_RUN )
                ENDIF
            ENDIF
            Self:f_bufferedImageVector:remove_1( 0 )
            Self:f_index2++
            l_message := StringMaker():jinit_StringMaker_0():append_1( e"Frame: " ):appendint_1( Self:f_index2 ):append_1( CommonLabels_jcls():getInstance_0():f_ELAPSED ):appendlong_1( l_timeHelper:getElapsedTNT_0() ):toString_0()
            Self:f_logUtil:putF_3( l_message, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .F. )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN70508
            IF ValType( jvcN70508 ) != "C"
                jvcN70508 := JR_Caught( jvcN70508 )
                IF JR_InstanceOf( jvcN70508, "Exception" )
                l_e := jvcN70508
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN70508 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



