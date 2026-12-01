// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameCanvasInputProcessor INHERIT InputProcessor
   VAR f_logUtil
   VAR f_allBinaryGameCanvas
   VAR f_downGameKeyEventHandler
   VAR f_upGameKeyEventHandler
   VAR f_downKeyEventHandler
   VAR f_smallIntegerSingletonFactory
   VAR f_inputToGameKeyMapping
   VAR f_NONE
   VAR f_gameKeyEventFactory
   METHOD initFields_GameCanvasInputProcessor()
   METHOD jinit_GameCanvasInputProcessor_1(l_allBinaryGameCanvas)
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyReleasedByDevice_3(l_canvas, l_keyCode, l_deviceId)
   METHOD removeGameKeyEvent_4(l_canvas, l_keyCode, l_deviceId, l_repeated)
ENDCLASS

CREATE CLASS GameCanvasInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameCanvasInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameCanvasInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameCanvasInputProcessor_jstatics
   RETURN Self

METHOD initFields_GameCanvasInputProcessor() CLASS GameCanvasInputProcessor
   GameCanvasInputProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_downGameKeyEventHandler := DownGameKeyEventHandler_jcls():getInstance_0()
    ::f_upGameKeyEventHandler := UpGameKeyEventHandler_jcls():getInstance_0()
    ::f_downKeyEventHandler := DownKeyEventHandler_jcls():getInstance_0()
    ::f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
    ::f_inputToGameKeyMapping := PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0()
    ::f_NONE := GameKeyFactory_jcls():getInstance_0():f_NONE
    ::f_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GameCanvasInputProcessor_1(l_allBinaryGameCanvas) CLASS GameCanvasInputProcessor
   ::InputProcessor:jinit_InputProcessor_0()
   ::initFields_GameCanvasInputProcessor()
        Self:f_allBinaryGameCanvas := l_allBinaryGameCanvas
        Self:f_inputToGameKeyMapping:init_1( Self:f_allBinaryGameCanvas )
   RETURN Self

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS GameCanvasInputProcessor
   LOCAL l_gameKey, l_gameKeyEvent, l_keyCodeAsInteger, jvcN83866, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameKey := Self:f_inputToGameKeyMapping:getInstanceForCanvas_2( Self:f_allBinaryGameCanvas, l_keyCode )
            IF ( ! JR_Eq( l_gameKey, Self:f_NONE ) )
                l_gameKeyEvent := Self:f_gameKeyEventFactory:getInstanceForInput_2( Self:f_allBinaryGameCanvas, l_gameKey )
                Self:f_downGameKeyEventHandler:fireEvent_1( l_gameKeyEvent )
                Self:f_downGameKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEvent_1( l_gameKeyEvent )
            ELSE
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameInputStrings:f_NO_KEY ):appendint_1( l_keyCode ):toString_0(), Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT )
            ENDIF
            l_keyCodeAsInteger := Self:f_smallIntegerSingletonFactory:getAtNoThrow_1( l_keyCode )
            Self:f_downKeyEventHandler:fireEventI_1( l_keyCodeAsInteger )
            Self:f_downKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEventI_1( l_keyCodeAsInteger )
        RECOVER USING jvcN83866
            IF ValType( jvcN83866 ) != "C"
                jvcN83866 := JR_Caught( jvcN83866 )
                IF JR_InstanceOf( jvcN83866, "Exception" )
                l_e := jvcN83866
            Self:f_logUtil:put_4( e"Key Event Error", Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT, l_e )
                ELSE
                    Break( jvcN83866 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD keyReleasedByDevice_3(l_canvas, l_keyCode, l_deviceId) CLASS GameCanvasInputProcessor
        ::removeGameKeyEvent_4( l_canvas, l_keyCode, l_deviceId, .F. )
    RETURN NIL

    
METHOD removeGameKeyEvent_4(l_canvas, l_keyCode, l_deviceId, l_repeated) CLASS GameCanvasInputProcessor
   LOCAL l_gameKey, l_gameKeyEventSourceInterface, l_gameKeyEvent, jvcN84757, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameKey := Self:f_inputToGameKeyMapping:getInstanceForCanvas_2( l_canvas, l_keyCode )
            IF ( ! JR_Eq( l_gameKey, Self:f_NONE ) )
                l_gameKeyEventSourceInterface := l_canvas
                l_gameKeyEvent := Self:f_gameKeyEventFactory:getInstanceForInput_2( l_gameKeyEventSourceInterface, l_gameKey )
                Self:f_upGameKeyEventHandler:fireEvent_1( l_gameKeyEvent )
                Self:f_upGameKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEvent_1( l_gameKeyEvent )
            ELSE
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameInputStrings:f_NO_KEY ):appendint_1( l_keyCode ):toString_0(), Self, Self:f_gameInputStrings:f_REMOVE_KEY_EVENT )
            ENDIF
        RECOVER USING jvcN84757
            IF ValType( jvcN84757 ) != "C"
                jvcN84757 := JR_Caught( jvcN84757 )
                IF JR_InstanceOf( jvcN84757, "Exception" )
                l_e := jvcN84757
            Self:f_logUtil:put_4( e"Key Event Error", Self, Self:f_gameInputStrings:f_REMOVE_KEY_EVENT, l_e )
                ELSE
                    Break( jvcN84757 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



