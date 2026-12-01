// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS RTSTouchButtonsBuilder INHERIT BaseTouchInput
   VAR f_logUtil
   METHOD initFields_RTSTouchButtonsBuilder()
   METHOD jinit_RTSTouchButtonsBuilder_0()
   METHOD getList_0()
ENDCLASS

CREATE CLASS RTSTouchButtonsBuilder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSTouchButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSTouchButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSTouchButtonsBuilder_jstatics
   RETURN Self

METHOD initFields_RTSTouchButtonsBuilder() CLASS RTSTouchButtonsBuilder
   RTSTouchButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_RTSTouchButtonsBuilder_0() CLASS RTSTouchButtonsBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_RTSTouchButtonsBuilder()
   RETURN Self

    
METHOD getList_0() CLASS RTSTouchButtonsBuilder
   LOCAL l_list, jvrv, jvx := "", jvcN67950, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:addAllList_1( BasicTouchButtonsBuilder():jinit_BasicTouchButtonsBuilder_0():getList_0() )
            l_list:addAllList_1( BuildingScrollTouchButtonsBuilder():jinit_BuildingScrollTouchButtonsBuilder_0():getList_0() )
            l_list:addAllList_1( UpgradeDowngradeTouchButtonsBuilder():jinit_UpgradeDowngradeTouchButtonsBuilder_0():getList_0() )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67950
            IF ValType( jvcN67950 ) != "C"
                jvcN67950 := JR_Caught( jvcN67950 )
                IF JR_InstanceOf( jvcN67950, "Exception" )
                l_e := jvcN67950
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN67950 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



