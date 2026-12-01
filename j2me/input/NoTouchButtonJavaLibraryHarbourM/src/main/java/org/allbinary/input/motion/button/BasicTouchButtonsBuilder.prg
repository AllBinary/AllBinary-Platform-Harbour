// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS BasicTouchButtonsBuilder INHERIT BaseTouchInput
   VAR f_logUtil
   METHOD initFields_BasicTouchButtonsBuilder()
   METHOD jinit_BasicTouchButtonsBuilder_0()
   METHOD getList_0()
ENDCLASS

CREATE CLASS BasicTouchButtonsBuilder_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicTouchButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTouchButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTouchButtonsBuilder_jstatics
    ::f_SINGLETON := BasicTouchButtonsBuilder():jinit_BasicTouchButtonsBuilder_0()
   RETURN Self

METHOD initFields_BasicTouchButtonsBuilder() CLASS BasicTouchButtonsBuilder
   BasicTouchButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_BasicTouchButtonsBuilder_0() CLASS BasicTouchButtonsBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_BasicTouchButtonsBuilder()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicTouchButtonsBuilder_jstatics
        RETURN BasicTouchButtonsBuilder_jcls():f_SINGLETON

    
METHOD getList_0() CLASS BasicTouchButtonsBuilder
   LOCAL l_list, jvrv, jvx := "", jvcN68045, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_GET_LIST )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68045
            IF ValType( jvcN68045 ) != "C"
                jvcN68045 := JR_Caught( jvcN68045 )
                IF JR_InstanceOf( jvcN68045, "Exception" )
                l_e := jvcN68045
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_LIST, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN68045 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



