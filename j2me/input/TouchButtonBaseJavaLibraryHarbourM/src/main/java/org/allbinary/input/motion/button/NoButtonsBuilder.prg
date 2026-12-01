// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS NoButtonsBuilder INHERIT BaseTouchInput
   VAR f_logUtil
   METHOD initFields_NoButtonsBuilder()
   METHOD jinit_NoButtonsBuilder_0()
   METHOD getList_0()
ENDCLASS

CREATE CLASS NoButtonsBuilder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoButtonsBuilder_jstatics
   RETURN Self

METHOD initFields_NoButtonsBuilder() CLASS NoButtonsBuilder
   NoButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_NoButtonsBuilder_0() CLASS NoButtonsBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_NoButtonsBuilder()
   RETURN Self

    
METHOD getList_0() CLASS NoButtonsBuilder
   LOCAL l_list, jvrv, jvx := "", jvcN67835, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            l_list := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67835
            IF ValType( jvcN67835 ) != "C"
                jvcN67835 := JR_Caught( jvcN67835 )
                IF JR_InstanceOf( jvcN67835, "Exception" )
                l_e := jvcN67835
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_LIST, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN67835 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



