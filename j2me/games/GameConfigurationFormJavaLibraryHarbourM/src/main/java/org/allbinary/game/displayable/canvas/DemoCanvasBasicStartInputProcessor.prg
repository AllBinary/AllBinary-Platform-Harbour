// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS DemoCanvasBasicStartInputProcessor INHERIT BasicMenuInputProcessor
   MESSAGE initFields_DemoCanvasBasicStartI_9c4cf63a88 METHOD jm1()
   MESSAGE jinit_DemoCanvasBasicStartInputProcessor_2 METHOD jm2(l_gameKeyEventList, l_gameCanvas)
   METHOD processInputList_0()
ENDCLASS

CREATE CLASS DemoCanvasBasicStartInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoCanvasBasicStartInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoCanvasBasicStartInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoCanvasBasicStartInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS DemoCanvasBasicStartInputProcessor
   DemoCanvasBasicStartInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_gameKeyEventList, l_gameCanvas) CLASS DemoCanvasBasicStartInputProcessor
        ::BasicMenuInputProcessor:jinit_BasicMenuInputProcessor_3( l_gameKeyEventList, JR_I32( - ( 1 ) ), l_gameCanvas )
        ::initFields_DemoCanvasBasicStartI_9c4cf63a88()
   RETURN Self

    
METHOD processInputList_0() CLASS DemoCanvasBasicStartInputProcessor
   LOCAL l_list, l_size, l_gameKeyEvent, l_index, jvforN76747
        l_list := ::getGameKeyEventList_0()
        l_size := l_list:size_0()
        l_gameKeyEvent := NIL
        l_index := 0
        jvforN76747 := .T.
        DO WHILE IIF( jvforN76747, ( jvforN76747 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_gameKeyEvent := l_list:f_objectArray[ l_index + 1 ]
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Start GameKey: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_gameKeyEvent ) ):toString_0(), Self, GameInputStrings_jcls():getInstance_0():f_PROCESS_INPUT )
        ENDDO
        ::getCanvas_0():getCustomCommandListener_0():commandAction_2( GameCommandsFactory_jcls():getInstance_0():f_START_COMMAND, NullCanvas_jcls():f_NULL_CANVAS )
        RETURN l_size



