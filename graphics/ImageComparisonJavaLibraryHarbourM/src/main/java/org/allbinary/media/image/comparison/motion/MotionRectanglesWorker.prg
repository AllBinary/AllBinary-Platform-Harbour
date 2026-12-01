// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS MotionRectanglesWorker INHERIT BasicEventHandler
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageComparisonInfoVector
   VAR f_motionRectangleConstraintsInterface
   VAR f_index INIT 0
   VAR f_running INIT .F.
   METHOD initFields_MotionRectanglesWorker()
   METHOD jifaces()
   METHOD jinit_MotionRectanglesWorker_1(l_motionRectangleConstraintsInterface)
   METHOD onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent)
   METHOD onEvent_1(l_allBinaryEventObject)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD run_0()
ENDCLASS

CREATE CLASS MotionRectanglesWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRectanglesWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRectanglesWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRectanglesWorker_jstatics
   RETURN Self

METHOD initFields_MotionRectanglesWorker() CLASS MotionRectanglesWorker
   MotionRectanglesWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageComparisonInfoVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS MotionRectanglesWorker
   RETURN " ImageComparisonResultsListener " + ::BasicEventHandler:jifaces()

    
METHOD jinit_MotionRectanglesWorker_1(l_motionRectangleConstraintsInterface) CLASS MotionRectanglesWorker
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_MotionRectanglesWorker()
        Self:f_motionRectangleConstraintsInterface := l_motionRectangleConstraintsInterface
   RETURN Self

    
METHOD onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent) CLASS MotionRectanglesWorker
        Self:f_imageComparisonInfoVector:add_1( l_imageComparisonResultsEvent )
        ::run_0()
    RETURN NIL

    
METHOD onEvent_1(l_allBinaryEventObject) CLASS MotionRectanglesWorker
        ::onImageComparisonResultsEvent_1( l_allBinaryEventObject )
    RETURN NIL

    
METHOD isRunning_0() CLASS MotionRectanglesWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS MotionRectanglesWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD run_0() CLASS MotionRectanglesWorker
   LOCAL l_timeHelper, l_imageComparisonResultsEvent, l_imageComparisonInfo, l_allMotionRectangles, l_consolidatedMotionRectangles, l_constrainedMotionRectangles, jvcN70579, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            l_timeHelper:setStartTimeTNT_0()
            l_imageComparisonResultsEvent := Self:f_imageComparisonInfoVector:get_1( 0 )
            l_imageComparisonInfo := l_imageComparisonResultsEvent:getImageComparisonResult_0()
            Self:f_logUtil:putF_3( l_imageComparisonInfo:toString_0(), Self, Self:f_commonStrings:f_RUN )
            l_allMotionRectangles := AllMotionRectangles():jinit_AllMotionRectangles_1( l_imageComparisonInfo )
            AllMotionRectanglesResultsCacheSingleton_jcls():getInstance_0():add_1( MotionRectanglesResultsFrameCacheable():jinit_MotionRectanglesResultsFra_abc53123b4( l_allMotionRectangles, l_imageComparisonInfo:getFrameTwo_0() ) )
            l_consolidatedMotionRectangles := ConsolidateMotionRectangles():jinit_ConsolidateMotionRectangles_1( l_allMotionRectangles )
            ConsolidatedMotionRectanglesResu_a011731c85_jcls():getInstance_0():add_1( MotionRectanglesResultsFrameCacheable():jinit_MotionRectanglesResultsFra_abc53123b4( l_consolidatedMotionRectangles, l_imageComparisonInfo:getFrameTwo_0() ) )
            l_constrainedMotionRectangles := ConstrainedMotionRectangles():jinit_ConstrainedMotionRectangles_2( Self:f_motionRectangleConstraintsInterface, l_consolidatedMotionRectangles )
            l_constrainedMotionRectangles:applyMotionRectangleConstraints_1( l_consolidatedMotionRectangles )
            ConstrainedMotionRectanglesResul_ec7672f274_jcls():getInstance_0():add_1( MotionRectanglesResultsFrameCacheable():jinit_MotionRectanglesResultsFra_abc53123b4( l_constrainedMotionRectangles, l_imageComparisonInfo:getFrameTwo_0() ) )
            ::fireEvent_1( MotionRectanglesResultsEvent():jinit_MotionRectanglesResultsEvent_3( Self, l_imageComparisonInfo:getFrameTwo_0(), l_constrainedMotionRectangles ) )
            Self:f_imageComparisonInfoVector:remove_1( l_imageComparisonResultsEvent )
            Self:f_index++
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ), Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .F. )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN70579
            IF ValType( jvcN70579 ) != "C"
                jvcN70579 := JR_Caught( jvcN70579 )
                IF JR_InstanceOf( jvcN70579, "Exception" )
                l_e := jvcN70579
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN70579 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



