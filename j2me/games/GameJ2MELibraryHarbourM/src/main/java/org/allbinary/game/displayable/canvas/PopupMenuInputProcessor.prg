// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS PopupMenuInputProcessor INHERIT BasicMenuInputProcessor
   VAR f_rectangleCollisionUtil
   VAR f_CLICK_DELAY INIT 0
   VAR f_clickTimeHelper
   VAR f_rectangle
   METHOD initFields_PopupMenuInputProcessor()
   METHOD jinit_PopupMenuInputProcessor_4(l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_rectangle)
   METHOD init_1(l_rectangle)
   METHOD processInput_1(l_key)
   METHOD processInputList_0()
   METHOD processMotionInputs_0()
   METHOD processMotionInput_1(l_motionGestureEvent)
ENDCLASS

CREATE CLASS PopupMenuInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PopupMenuInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PopupMenuInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PopupMenuInputProcessor_jstatics
   RETURN Self

METHOD initFields_PopupMenuInputProcessor() CLASS PopupMenuInputProcessor
   PopupMenuInputProcessor_jcls()
    ::f_rectangleCollisionUtil := RectangleCollisionUtil_jcls():getInstance_0()
    ::f_CLICK_DELAY := 120
    ::f_clickTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( Self:f_CLICK_DELAY )
   RETURN Self

    
METHOD jinit_PopupMenuInputProcessor_4(l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_rectangle) CLASS PopupMenuInputProcessor
        ::BasicMenuInputProcessor:jinit_BasicMenuInputProcessor_3( l_gameKeyEventList, l_playerInputId, l_gameCanvas )
        ::initFields_PopupMenuInputProcessor()
        Self:f_rectangle := l_rectangle
   RETURN Self

    
METHOD init_1(l_rectangle) CLASS PopupMenuInputProcessor
        Self:f_rectangle := l_rectangle
    RETURN NIL

    
METHOD processInput_1(l_key) CLASS PopupMenuInputProcessor
   LOCAL l_gameCanvas
        IF ( l_key == Canvas_jcls():f_KEY_STAR )
            l_gameCanvas := ::getCanvas_0()
            l_gameCanvas:toggleMenu_0()
            RETURN 1
        ENDIF
        RETURN 0

    
METHOD processInputList_0() CLASS PopupMenuInputProcessor
   LOCAL l_motionInputsIndex, l_list, l_size, l_key, l_gameKeyEvent, l_index, jvforN82826, jvrv, jvx := "", jvcN82632, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_motionInputsIndex := ::processMotionInputs_0()
            l_list := ::getGameKeyEventList_0()
            l_size := l_list:size_0()
            l_key := 0
            l_gameKeyEvent := NIL
            l_index := 0
            jvforN82826 := .T.
            DO WHILE IIF( jvforN82826, ( jvforN82826 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_gameKeyEvent := l_list:f_objectArray[ l_index + 1 ]
                IF ( l_gameKeyEvent != NIL )
                    l_key := l_gameKeyEvent:getKey_0()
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
        RECOVER USING jvcN82632
            IF ValType( jvcN82632 ) != "C"
                jvcN82632 := JR_Caught( jvcN82632 )
                IF JR_InstanceOf( jvcN82632, "Exception" )
                l_e := jvcN82632
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, GameInputStrings_jcls():getInstance_0():f_PROCESS_INPUT, l_e )
            RETURN JR_I32( - ( 1 ) )
                ELSE
                    Break( jvcN82632 )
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

    
METHOD processMotionInputs_0() CLASS PopupMenuInputProcessor
   LOCAL l_lastIndex, l_motionGestureEvent
        l_lastIndex := JR_I32( Self:f_motionGestureEventList:size_0() - 1 )
        IF ( l_lastIndex >= 0 )
            l_motionGestureEvent := Self:f_motionGestureEventList:f_objectArray[ l_lastIndex + 1 ]
            ::processMotionInput_1( l_motionGestureEvent )
        ENDIF
        Self:f_motionGestureEventList:clear_0()
        RETURN l_lastIndex

    
METHOD processMotionInput_1(l_motionGestureEvent) CLASS PopupMenuInputProcessor
   LOCAL l_touchMotionGestureFactory, l_motionGestureInput, l_point, l_rectPoint, l_gameCanvas
        IF ( l_motionGestureEvent == NIL )
            Self:f_logUtil:putF_3( e"Exception: Bug", Self, Self:f_gameInputStrings:f_PROCESS_MOTION_INPUT )
            RETURN NIL
        ENDIF
        l_touchMotionGestureFactory := TouchMotionGestureFactory_jcls():getInstance_0()
        l_motionGestureInput := l_motionGestureEvent:getMotionGesture_0()
        IF ( JR_Eq( l_motionGestureInput, l_touchMotionGestureFactory:f_RELEASED ) )
            l_point := l_motionGestureEvent:getCurrentPoint_0()
            l_rectPoint := Self:f_rectangle:getPoint_0()
            IF Self:f_rectangleCollisionUtil:isInside_6( l_rectPoint:getX_0(), l_rectPoint:getY_0(), JR_I32( Self:f_rectangle:getMaxX_0() + 20 ), Self:f_rectangle:getMaxY_0(), l_point:getX_0(), l_point:getY_0() )
                IF Self:f_clickTimeHelper:isTimeTNT_0()
                    l_gameCanvas := ::getCanvas_0()
                    l_gameCanvas:toggleMenu_0()
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL



