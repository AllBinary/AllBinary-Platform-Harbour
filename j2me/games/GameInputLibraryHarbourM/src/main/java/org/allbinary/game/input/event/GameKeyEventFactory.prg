// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS GameKeyEventFactory INHERIT JObject
   VAR f_logUtil
   VAR f_TOUCH_BUTTON_SOURCE_ID INIT 0
   VAR f_MOTION_GESTURE_SOURCE_ID INIT 0
   VAR f_MAX_SOURCES INIT 0
   VAR f_ARRAY
   METHOD initFields_GameKeyEventFactory()
   METHOD jinit_GameKeyEventFactory_0()
   METHOD init_0()
   METHOD getInstanceForKey_2(l_anyType, l_key)
   METHOD getInstanceForInput_2(l_anyType, l_input)
ENDCLASS

CREATE CLASS GameKeyEventFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameKeyEventFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyEventFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyEventFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_GameKeyEventFactory() CLASS GameKeyEventFactory
   GameKeyEventFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_TOUCH_BUTTON_SOURCE_ID := 2
    ::f_MOTION_GESTURE_SOURCE_ID := 3
    ::f_MAX_SOURCES := 4
    ::f_ARRAY := JR_NewArray2( Self:f_MAX_SOURCES, InputFactory_jcls():getInstance_0():f_MAX, NIL )
   RETURN Self

    
METHOD getInstance_0() CLASS GameKeyEventFactory_jstatics
        IF ( JR_Eq( GameKeyEventFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GameKeyEventFactory_jcls():f_instance := GameKeyEventFactory():jinit_GameKeyEventFactory_0()
        ENDIF
        RETURN GameKeyEventFactory_jcls():f_instance

    
METHOD jinit_GameKeyEventFactory_0() CLASS GameKeyEventFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameKeyEventFactory()
   RETURN Self

    
METHOD init_0() CLASS GameKeyEventFactory
   LOCAL l_nullUtil, l_size, l_index, l_index2
        l_nullUtil := NullUtil_jcls():getInstance_0()
        l_size := InputFactory_jcls():getInstance_0():f_MAX
        l_index := Self:f_MAX_SOURCES
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_index2 := l_size
            DO WHILE ( ( ( --l_index2 ) >= 0 ) )
                Self:f_ARRAY[ l_index + 1 ][ l_index2 + 1 ] := GameKeyEvent_jcls():createEvent_3( l_nullUtil:f_NULL_OBJECT, l_index, l_index2 )
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD getInstanceForKey_2(l_anyType, l_key) CLASS GameKeyEventFactory
   LOCAL l_gameKeyEvent
        l_gameKeyEvent := Self:f_ARRAY[ l_anyType:getSourceId_0() + 1 ][ l_key + 1 ]
        RETURN l_gameKeyEvent

    
METHOD getInstanceForInput_2(l_anyType, l_input) CLASS GameKeyEventFactory
   LOCAL l_gameKeyEvent
        l_gameKeyEvent := Self:f_ARRAY[ l_anyType:getSourceId_0() + 1 ][ l_input:getId_0() + 1 ]
        RETURN l_gameKeyEvent



