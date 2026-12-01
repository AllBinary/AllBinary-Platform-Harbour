// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS FormInputProcessor INHERIT InputProcessor
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_gameKeyEventFactory
   VAR f_downKeyEventHandler
   VAR f_upGameKeyEventHandler
   VAR f_inputFactory
   VAR f_platformKeyFactory
   VAR f_allBinaryGameCanvas
   METHOD initFields_FormInputProcessor()
   METHOD jinit_FormInputProcessor_1(l_allBinaryGameCanvas)
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyReleasedByDevice_3(l_canvas, l_keyCode, l_deviceId)
ENDCLASS

CREATE CLASS FormInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FormInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FormInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FormInputProcessor_jstatics
   RETURN Self

METHOD initFields_FormInputProcessor() CLASS FormInputProcessor
   FormInputProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
    ::f_downKeyEventHandler := DownKeyEventHandler_jcls():getInstance_0()
    ::f_upGameKeyEventHandler := UpGameKeyEventHandler_jcls():getInstance_0()
    ::f_inputFactory := InputFactory_jcls():getInstance_0()
    ::f_platformKeyFactory := PlatformKeyFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_FormInputProcessor_1(l_allBinaryGameCanvas) CLASS FormInputProcessor
   ::InputProcessor:jinit_InputProcessor_0()
   ::initFields_FormInputProcessor()
        Self:f_allBinaryGameCanvas := l_allBinaryGameCanvas
   RETURN Self

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS FormInputProcessor
   LOCAL l_input, l_gameKeyEvent, jvcN83896, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_inputFactory:f_KEY_CODE_LABEL ):appendint_1( l_keyCode ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( Self:f_inputFactory:f_DEVICE_ID_LABEL ):appendint_1( l_deviceId ):toString_0(), Self, Self:f_gameInputStrings:f_KEY_PRESSED )
            l_input := Self:f_inputFactory:getInstanceById_1( l_keyCode )
            l_gameKeyEvent := Self:f_gameKeyEventFactory:getInstanceForInput_2( Self:f_allBinaryGameCanvas, l_input )
            Self:f_downKeyEventHandler:fireEventForGameKeyEvent_1( l_gameKeyEvent )
        RECOVER USING jvcN83896
            IF ValType( jvcN83896 ) != "C"
                jvcN83896 := JR_Caught( jvcN83896 )
                IF JR_InstanceOf( jvcN83896, "Exception" )
                l_e := jvcN83896
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT, l_e )
                ELSE
                    Break( jvcN83896 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD keyReleasedByDevice_3(l_canvas, l_keyCode, l_deviceId) CLASS FormInputProcessor
   LOCAL l_input, l_gameKey, l_gameKeyEventSourceInterface, l_gameKeyEvent, jvcN84464, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_input := Self:f_inputFactory:getInstanceById_1( l_keyCode )
            IF Self:f_platformKeyFactory:isEnter_1( l_input )
                PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_inputFactory:f_KEY_CODE_LABEL ):appendint_1( l_keyCode ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( Self:f_inputFactory:f_DEVICE_ID_LABEL ):appendint_1( l_deviceId ):toString_0(), Self, Self:f_gameInputStrings:f_KEY_RELEASED )
                l_gameKey := GameKeyFactory_jcls():getInstance_0():f_KEY_NUM0
                l_gameKeyEventSourceInterface := l_canvas
                l_gameKeyEvent := Self:f_gameKeyEventFactory:getInstanceForInput_2( l_gameKeyEventSourceInterface, l_gameKey )
                Self:f_upGameKeyEventHandler:fireEvent_1( l_gameKeyEvent )
                Self:f_upGameKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEvent_1( l_gameKeyEvent )
            ENDIF
        RECOVER USING jvcN84464
            IF ValType( jvcN84464 ) != "C"
                jvcN84464 := JR_Caught( jvcN84464 )
                IF JR_InstanceOf( jvcN84464, "Exception" )
                l_e := jvcN84464
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT, l_e )
                ELSE
                    Break( jvcN84464 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



