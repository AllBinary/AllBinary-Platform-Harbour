// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonInput INHERIT Input
   VAR f_logUtil
   VAR f_gameKeyEventFactory
   VAR f_TOUCH_BUTTON_SOURCE_ID INIT 0
   VAR f_gameKeyEvent
   METHOD initFields_TouchButtonInput()
   METHOD jifaces()
   METHOD jinit_TouchButtonInput_2(l_id, l_name)
   METHOD update_1(l_inputToGameKeyMapping)
   METHOD getSourceId_0()
   METHOD getGameKeyEvent_0()
ENDCLASS

CREATE CLASS TouchButtonInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonInput_jstatics
   RETURN Self

METHOD initFields_TouchButtonInput() CLASS TouchButtonInput
   TouchButtonInput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
    ::f_TOUCH_BUTTON_SOURCE_ID := Self:f_gameKeyEventFactory:f_TOUCH_BUTTON_SOURCE_ID
    ::f_gameKeyEvent := GameKeyEvent_jcls():f_NONE
   RETURN Self

METHOD jifaces() CLASS TouchButtonInput
   RETURN " GameKeyEventSourceInterface " + ::Input:jifaces()

    
METHOD jinit_TouchButtonInput_2(l_id, l_name) CLASS TouchButtonInput
   LOCAL l_inputFactory
        ::Input:jinit_Input_2( l_id, l_name )
        ::initFields_TouchButtonInput()
        l_inputFactory := InputFactory_jcls():getInstance_0()
        l_inputFactory:add_2( ::getId_0(), Self )
   RETURN Self

    
METHOD update_1(l_inputToGameKeyMapping) CLASS TouchButtonInput
   LOCAL l_gameKey, jvcN69211, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameKey := l_inputToGameKeyMapping:getInstance_1( ::getId_0() )
            Self:f_gameKeyEvent := Self:f_gameKeyEventFactory:getInstanceForInput_2( Self, l_gameKey )
        RECOVER USING jvcN69211
            IF ValType( jvcN69211 ) != "C"
                jvcN69211 := JR_Caught( jvcN69211 )
                IF JR_InstanceOf( jvcN69211, "Exception" )
                l_e := jvcN69211
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN69211 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getSourceId_0() CLASS TouchButtonInput
        RETURN Self:f_TOUCH_BUTTON_SOURCE_ID

    
METHOD getGameKeyEvent_0() CLASS TouchButtonInput
        RETURN Self:f_gameKeyEvent



