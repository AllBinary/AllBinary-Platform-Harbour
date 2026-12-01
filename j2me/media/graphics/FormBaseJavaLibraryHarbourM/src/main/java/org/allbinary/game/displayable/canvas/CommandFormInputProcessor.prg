// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS CommandFormInputProcessor INHERIT BasicMenuInputProcessor
   VAR f_MOTION_GESTURE_SOURCE_ID INIT 0
   VAR f_CLICK_DELAY INIT 0
   VAR f_clickTimeHelper
   VAR f_DOUBLE_CLICK_DELAY INIT 0
   VAR f_doubleClickTimeHelper
   VAR f_isSingleKeyProcessing INIT .F.
   VAR f_form
   VAR f_hasPressed INIT .F.
   VAR f_PROCESS_COMMAND
   VAR f_NAME_LABEL
   METHOD initFields_CommandFormInputProcessor()
   METHOD jinit_CommandFormInputProcessor_4(l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form)
   METHOD processInput_1(l_key)
   METHOD processCommand_0()
   METHOD processInputList_0()
   METHOD processMotionInputs_0()
   METHOD processMotionInput_1(l_motionGestureEvent)
   METHOD toString_0()
ENDCLASS

CREATE CLASS CommandFormInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CommandFormInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandFormInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandFormInputProcessor_jstatics
   RETURN Self

METHOD initFields_CommandFormInputProcessor() CLASS CommandFormInputProcessor
   CommandFormInputProcessor_jcls()
    ::f_MOTION_GESTURE_SOURCE_ID := GameKeyEventFactory_jcls():getInstance_0():f_MOTION_GESTURE_SOURCE_ID
    ::f_CLICK_DELAY := 150
    ::f_clickTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( Self:f_CLICK_DELAY )
    ::f_DOUBLE_CLICK_DELAY := 1200
    ::f_doubleClickTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( Self:f_DOUBLE_CLICK_DELAY )
    ::f_isSingleKeyProcessing := InputFeatureFactory_jcls():getInstance_0():isSingleKeyProcessing_0()
    ::f_hasPressed := .F.
    ::f_PROCESS_COMMAND := e"processCommand"
    ::f_NAME_LABEL := e" ScrollSelectionForm: "
   RETURN Self

    
METHOD jinit_CommandFormInputProcessor_4(l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form) CLASS CommandFormInputProcessor
        ::BasicMenuInputProcessor:jinit_BasicMenuInputProcessor_3( l_gameKeyEventList, l_playerInputId, l_gameCanvas )
        ::initFields_CommandFormInputProcessor()
        Self:f_form := l_form
   RETURN Self

    
METHOD processInput_1(l_key) CLASS CommandFormInputProcessor
        IF ( ( ( ( JR_Eq( l_key, Canvas_jcls():f_LEFT ) ) .OR. ( JR_Eq( l_key, Canvas_jcls():f_RIGHT ) ) ) .OR. ( JR_Eq( l_key, Canvas_jcls():f_UP ) ) ) .OR. ( JR_Eq( l_key, Canvas_jcls():f_DOWN ) ) )
            PrimaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
            Self:f_form:processInputKey_1( l_key )
            RETURN 1
        ELSEIF ( l_key == Canvas_jcls():f_FIRE )
            PrimaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
            RETURN ::processCommand_0()
        ENDIF
        RETURN 0

    
METHOD processCommand_0() CLASS CommandFormInputProcessor
   LOCAL l_commandCurrentSelectionForm, l_command, l_features, l_openGLFeatureFactory
        l_commandCurrentSelectionForm := Self:f_form
        l_command := l_commandCurrentSelectionForm:getSelectedCommand_0()
        Self:f_logUtil:putF_3( l_command:toString_0(), Self, Self:f_PROCESS_COMMAND )
        l_features := Features_jcls():getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
        IF ( ( SWTUtil_jcls():f_isSWT .AND. l_features:isFeature_1( l_openGLFeatureFactory:f_OPENGL ) ) .AND. ( ! JR_Eq( l_command, GameCommandsFactory_jcls():getInstance_0():f_EXIT_COMMAND ) ) )
            CommandRunnable():jinit_CommandRunnable_2( Self, l_command ):run_0()
        ELSE
            PrimaryThreadPool_jcls():getInstance_0():runTask_1( CommandRunnable():jinit_CommandRunnable_2( Self, l_command ) )
        ENDIF
        IF ( JR_Eq( l_command, GameCommandsFactory_jcls():getInstance_0():f_QUIT_COMMAND ) )
            RETURN JR_I32( - ( 1 ) )
        ELSE
            RETURN 1
        ENDIF
    RETURN NIL

    
METHOD processInputList_0() CLASS CommandFormInputProcessor
   LOCAL l_motionInputsIndex, l_list, l_size, l_key, l_gameKeyEvent, l_index, jvforN83529, jvrv, jvx := "", jvcN83331, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_motionInputsIndex := ::processMotionInputs_0()
            l_list := ::getGameKeyEventList_0()
            l_size := l_list:size_0()
            l_key := 0
            l_gameKeyEvent := NIL
            l_index := 0
            jvforN83529 := .T.
            DO WHILE IIF( jvforN83529, ( jvforN83529 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_gameKeyEvent := l_list:f_objectArray[ l_index + 1 ]
                l_key := l_gameKeyEvent:getKey_0()
                IF ( l_gameKeyEvent:getSourceId_0() != Self:f_MOTION_GESTURE_SOURCE_ID )
                    IF ( ::processInput_1( l_key ) == 1 )
                        EXIT
                    ENDIF
                ENDIF
            ENDDO
            ::clear_0()
            IF ( ( l_size > 0 ) .OR. ( l_motionInputsIndex >= 0 ) )
                jvrv := 1
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := JR_I32( - ( 1 ) )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN83331
            IF ValType( jvcN83331 ) != "C"
                jvcN83331 := JR_Caught( jvcN83331 )
                IF JR_InstanceOf( jvcN83331, "Exception" )
                l_e := jvcN83331
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_PROCESS_INPUT, l_e )
            RETURN JR_I32( - ( 1 ) )
                ELSE
                    Break( jvcN83331 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD processMotionInputs_0() CLASS CommandFormInputProcessor
   LOCAL l_lastIndex, l_motionGestureEvent
        l_lastIndex := JR_I32( Self:f_motionGestureEventList:size_0() - 1 )
        IF ( l_lastIndex >= 0 )
            l_motionGestureEvent := Self:f_motionGestureEventList:f_objectArray[ l_lastIndex + 1 ]
            ::processMotionInput_1( l_motionGestureEvent )
        ENDIF
        Self:f_motionGestureEventList:clear_0()
        RETURN l_lastIndex

    
METHOD processMotionInput_1(l_motionGestureEvent) CLASS CommandFormInputProcessor
   LOCAL l_touchMotionGestureFactory, l_motionGestureInput, l_point, l_index
        l_touchMotionGestureFactory := TouchMotionGestureFactory_jcls():getInstance_0()
        l_motionGestureInput := l_motionGestureEvent:getMotionGesture_0()
        IF ( JR_Eq( l_motionGestureInput, l_touchMotionGestureFactory:f_RELEASED ) )
            l_point := l_motionGestureEvent:getCurrentPoint_0()
            IF Self:f_form:isInForm_1( l_point )
                l_index := Self:f_form:getSelectedIndexForPoint_1( l_point )
                IF ( l_index != JR_I32( - ( 1 ) ) )
                    PrimaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
                    IF ( l_index == Self:f_form:getSelectedIndex_0() )
                        IF Self:f_clickTimeHelper:isTimeTNT_0()
                            ::processCommand_0()
                        ENDIF
                    ELSE
                        Self:f_form:setSelectedIndex_1( l_index )
                    ENDIF
                ELSE
                ENDIF
            ENDIF
            IF Self:f_hasPressed
                IF ( ! Self:f_doubleClickTimeHelper:isTimeTNT_0() )
                    Self:f_logUtil:putF_3( e"Double Press", Self, Self:f_gameInputStrings:f_PROCESS_MOTION_INPUT )
                    ::processCommand_0()
                ENDIF
                Self:f_doubleClickTimeHelper:f_delay := Self:f_DOUBLE_CLICK_DELAY
                Self:f_doubleClickTimeHelper:setStartTimeTNT_0()
            ENDIF
            Self:f_hasPressed := .F.
        ELSEIF ( JR_Eq( l_motionGestureInput, l_touchMotionGestureFactory:f_PRESSED ) )
            Self:f_doubleClickTimeHelper:f_delay := 0
            Self:f_hasPressed := .T.
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS CommandFormInputProcessor
        RETURN StringMaker():jinit_StringMaker_0():append_1( ::BasicMenuInputProcessor:toString_0() ):append_1( Self:f_NAME_LABEL ):append_1( Self:f_form:toString_0() ):toString_0()



