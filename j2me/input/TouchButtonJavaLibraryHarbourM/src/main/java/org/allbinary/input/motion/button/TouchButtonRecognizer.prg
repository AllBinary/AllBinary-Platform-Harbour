// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonRecognizer INHERIT JObject
   VAR f_logUtil
   VAR f_rectangleCollisionUtil
   VAR f_upGameKeyEventHandler
   VAR f_downGameKeyEventHandler
   VAR f_lastPressedTouchButtonInput
   VAR f_currentlyPressedTouchButtonSingleton
   VAR f_releaseHelper
   METHOD initFields_TouchButtonRecognizer()
   METHOD jinit_TouchButtonRecognizer_0()
   METHOD processRelease_2(l_touchButtonInput, l_deviceId)
   METHOD releaseTouchButtonInput_3(l_x, l_y, l_deviceId)
   METHOD pressTouchButtonInput_3(l_x, l_y, l_deviceId)
ENDCLASS

CREATE CLASS TouchButtonRecognizer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonRecognizer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonRecognizer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonRecognizer_jstatics
   RETURN Self

METHOD initFields_TouchButtonRecognizer() CLASS TouchButtonRecognizer
   TouchButtonRecognizer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_rectangleCollisionUtil := RectangleCollisionUtil_jcls():getInstance_0()
    ::f_upGameKeyEventHandler := UpGameKeyEventHandler_jcls():getInstance_0()
    ::f_downGameKeyEventHandler := DownGameKeyEventHandler_jcls():getInstance_0()
    ::f_lastPressedTouchButtonInput := BasicTouchInputFactory_jcls():getInstance_0():f_NONE
    ::f_currentlyPressedTouchButtonSingleton := CurrentlyPressedTouchButtonSingleton_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TouchButtonRecognizer_0() CLASS TouchButtonRecognizer
   ::JObject:jinit_JObject_0()
   ::initFields_TouchButtonRecognizer()
        IF TouchScreenFactory_jcls():getInstance_0():isMultiTouch_0()
            Self:f_releaseHelper := MultitouchReleaseHelper():jinit_MultitouchReleaseHelper_1( Self )
        ELSE
            Self:f_releaseHelper := ReleaseHelper():jinit_ReleaseHelper_1( Self )
        ENDIF
   RETURN Self

    
METHOD processRelease_2(l_touchButtonInput, l_deviceId) CLASS TouchButtonRecognizer
   LOCAL l_gameKeyEvent
        Self:f_releaseHelper:release_2( l_touchButtonInput, l_deviceId )
        l_gameKeyEvent := l_touchButtonInput:getGameKeyEvent_0()
        Self:f_upGameKeyEventHandler:fireEvent_1( l_gameKeyEvent )
        Self:f_upGameKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEvent_1( l_gameKeyEvent )
        Self:f_currentlyPressedTouchButtonSingleton:remove_1( l_touchButtonInput )
    RETURN NIL

    
METHOD releaseTouchButtonInput_3(l_x, l_y, l_deviceId) CLASS TouchButtonRecognizer
   LOCAL l_touchButtonInput, l_list, l_rectangle, l_point, l_touchButton, l_index, jvforN70819
        l_touchButtonInput := Self:f_lastPressedTouchButtonInput
        IF Self:f_currentlyPressedTouchButtonSingleton:contains_1( l_touchButtonInput )
            Self:f_lastPressedTouchButtonInput := BasicTouchInputFactory_jcls():getInstance_0():f_NONE
            ::processRelease_2( l_touchButtonInput, l_deviceId )
            RETURN .T.
        ELSE
            l_list := TouchButtonFactory_jcls():getInstance_0():getList_0()
            l_rectangle := NIL
            l_point := NIL
            l_touchButton := NIL
            l_index := JR_I32( l_list:size_0() - 1 )
            jvforN70819 := .T.
            DO WHILE IIF( jvforN70819, ( jvforN70819 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_touchButton := l_list:f_objectArray[ l_index + 1 ]
                l_rectangle := l_touchButton:getRectangle_0()
                l_point := l_rectangle:getPoint_0()
                IF Self:f_rectangleCollisionUtil:isInside_6( l_point:getX_0(), l_point:getY_0(), l_rectangle:getMaxX_0(), l_rectangle:getMaxY_0(), l_x, l_y )
                    l_touchButtonInput := l_touchButton:getTouchButtonInput_0()
                    ::processRelease_2( l_touchButtonInput, l_deviceId )
                    RETURN .T.
                ENDIF
            ENDDO
        ENDIF
        RETURN .F.

    
METHOD pressTouchButtonInput_3(l_x, l_y, l_deviceId) CLASS TouchButtonRecognizer
   LOCAL l_list, l_rectangle, l_point, l_touchButton, l_touchButtonInput, l_gameKeyEvent, l_index, jvforN71618
        l_list := TouchButtonFactory_jcls():getInstance_0():getList_0()
        l_rectangle := NIL
        l_point := NIL
        l_touchButton := NIL
        l_touchButtonInput := NIL
        l_gameKeyEvent := NIL
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN71618 := .T.
        DO WHILE IIF( jvforN71618, ( jvforN71618 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_touchButton := l_list:f_objectArray[ l_index + 1 ]
            l_rectangle := l_touchButton:getRectangle_0()
            l_point := l_rectangle:getPoint_0()
            IF Self:f_rectangleCollisionUtil:isInside_6( l_point:getX_0(), l_point:getY_0(), l_rectangle:getMaxX_0(), l_rectangle:getMaxY_0(), l_x, l_y )
                l_touchButtonInput := l_touchButton:getTouchButtonInput_0()
                IF ( ! Self:f_currentlyPressedTouchButtonSingleton:contains_1( l_touchButtonInput ) )
                    Self:f_releaseHelper:release_2( l_touchButtonInput, l_deviceId )
                    Self:f_lastPressedTouchButtonInput := l_touchButtonInput
                    Self:f_currentlyPressedTouchButtonSingleton:add_1( l_touchButtonInput )
                    l_gameKeyEvent := l_touchButtonInput:getGameKeyEvent_0()
                    Self:f_downGameKeyEventHandler:fireEvent_1( l_gameKeyEvent )
                    Self:f_downGameKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEvent_1( l_gameKeyEvent )
                ENDIF
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.



