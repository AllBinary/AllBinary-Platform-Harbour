// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS TestInputForMotionRectanglesResultsWorker INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_index INIT 0
   VAR f_running INIT .F.
   VAR f_motionRectanglesVector
   MESSAGE initFields_TestInputForMotionRec_5dd8981c98 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TestInputForMotionRectangl_721bdf61f0 METHOD jm2()
   MESSAGE getMotionRectanglesVector_0 METHOD jm3()
   MESSAGE onMotionRectanglesImageCompariso_0136180a9c METHOD jm4(l_motionRectanglesImageCompariso_3e67701576)
   METHOD onEvent_1(l_allBinaryEventObject)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD run_0()
ENDCLASS

CREATE CLASS TestInputForMotionRectanglesResultsWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestInputForMotionRectanglesResultsWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestInputForMotionRectanglesResultsWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestInputForMotionRectanglesResultsWorker_jstatics
   RETURN Self

METHOD jm1() CLASS TestInputForMotionRectanglesResultsWorker
   TestInputForMotionRectanglesResultsWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TestInputForMotionRectanglesResultsWorker
   RETURN " MotionRectanglesResultsListener " + ::JObject:jifaces()

    
METHOD jm2() CLASS TestInputForMotionRectanglesResultsWorker
   ::JObject:jinit_JObject_0()
   ::initFields_TestInputForMotionRec_5dd8981c98()
        Self:f_motionRectanglesVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jm3() CLASS TestInputForMotionRectanglesResultsWorker
        RETURN Self:f_motionRectanglesVector

    
METHOD jm4(l_motionRectanglesImageCompariso_3e67701576) CLASS TestInputForMotionRectanglesResultsWorker
        ::getMotionRectanglesVector_0():add_1( l_motionRectanglesImageCompariso_3e67701576:getMotionRectangles_0() )
        ::run_0()
    RETURN NIL

    
METHOD onEvent_1(l_allBinaryEventObject) CLASS TestInputForMotionRectanglesResultsWorker
        ::onMotionRectanglesImageCompariso_0136180a9c( l_allBinaryEventObject )
    RETURN NIL

    
METHOD isRunning_0() CLASS TestInputForMotionRectanglesResultsWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS TestInputForMotionRectanglesResultsWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD run_0() CLASS TestInputForMotionRectanglesResultsWorker
   LOCAL l_timeHelper, l_motionRectangles, l_motionRectangleVector, l_rectangle, l_robotHashtable, l_inputTypeNameArray, l_size, l_index, jvforN76509, l_inputTypeNameString, l_inputRobotInterface, jvcN75950, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            l_timeHelper:setStartTimeTNT_0()
            l_motionRectangles := ::getMotionRectanglesVector_0():get_1( 0 )
            l_motionRectangleVector := l_motionRectangles:getVector_0()
            IF ( l_motionRectangleVector:size_0() > 0 )
                l_rectangle := l_motionRectangleVector:get_1( 0 )
                l_robotHashtable := InputRobotFactory_jcls():getInstance_0():get_0()
                l_inputTypeNameArray := l_robotHashtable:keySet_0():toArray_0()
                l_size := Len( l_inputTypeNameArray )
                l_index := 0
                jvforN76509 := .T.
                DO WHILE IIF( jvforN76509, ( jvforN76509 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_inputTypeNameString := l_inputTypeNameArray[ l_index + 1 ]
                    l_inputRobotInterface := l_robotHashtable:get_1( l_inputTypeNameString )
                    l_inputRobotInterface:mouseMoveToTarget_1( l_rectangle )
                    IF ( l_inputRobotInterface:getName_0():compareTo_1( TempInputRobotNames_jcls():f_DX_NAME ) == 0 )
                        l_inputRobotInterface:mousePress_1( InputEvent_jcls():f_BUTTON1_MASK )
                        JThread_jcls():sleep_1( 300 )
                        l_inputRobotInterface:mouseRelease_1( InputEvent_jcls():f_BUTTON1_MASK )
                        l_inputRobotInterface:mousePress_1( InputEvent_jcls():f_BUTTON2_MASK )
                        JThread_jcls():sleep_1( 300 )
                        l_inputRobotInterface:mouseRelease_1( InputEvent_jcls():f_BUTTON2_MASK )
                        l_inputRobotInterface:mousePress_1( InputEvent_jcls():f_BUTTON3_MASK )
                        JThread_jcls():sleep_1( 300 )
                        l_inputRobotInterface:mouseRelease_1( InputEvent_jcls():f_BUTTON3_MASK )
                        l_inputRobotInterface:keyPress_1( KeyEvent_jcls():f_VK_1 )
                        JThread_jcls():sleep_1( 300 )
                        l_inputRobotInterface:keyRelease_1( KeyEvent_jcls():f_VK_1 )
                        l_inputRobotInterface:keyPress_1( KeyEvent_jcls():f_VK_2 )
                        JThread_jcls():sleep_1( 300 )
                        l_inputRobotInterface:keyRelease_1( KeyEvent_jcls():f_VK_2 )
                        l_inputRobotInterface:keyPress_1( KeyEvent_jcls():f_VK_3 )
                        JThread_jcls():sleep_1( 300 )
                        l_inputRobotInterface:keyRelease_1( KeyEvent_jcls():f_VK_3 )
                        l_inputRobotInterface:keyPress_1( KeyEvent_jcls():f_VK_4 )
                        JThread_jcls():sleep_1( 300 )
                        l_inputRobotInterface:keyRelease_1( KeyEvent_jcls():f_VK_4 )
                        l_inputRobotInterface:keyPress_1( KeyEvent_jcls():f_VK_F1 )
                        JThread_jcls():sleep_1( 300 )
                        l_inputRobotInterface:keyRelease_1( KeyEvent_jcls():f_VK_F1 )
                    ENDIF
                ENDDO
            ENDIF
            Self:f_index++
            ::getMotionRectanglesVector_0():remove_1( l_motionRectangles )
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ), Self, Self:f_commonStrings:f_RUN )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN75950
            IF ValType( jvcN75950 ) != "C"
                jvcN75950 := JR_Caught( jvcN75950 )
                IF JR_InstanceOf( jvcN75950, "Exception" )
                l_e := jvcN75950
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN75950 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



