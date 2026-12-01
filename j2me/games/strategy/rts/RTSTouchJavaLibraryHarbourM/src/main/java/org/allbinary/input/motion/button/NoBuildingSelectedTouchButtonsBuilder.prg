// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS NoBuildingSelectedTouchButtonsBuilder INHERIT BaseTouchInput
   VAR f_logUtil
   MESSAGE initFields_NoBuildingSelectedTou_233af99478 METHOD jm1()
   MESSAGE jinit_NoBuildingSelectedTouchBut_72838a4d50 METHOD jm2()
   METHOD getList_0()
ENDCLASS

CREATE CLASS NoBuildingSelectedTouchButtonsBuilder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoBuildingSelectedTouchButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoBuildingSelectedTouchButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoBuildingSelectedTouchButtonsBuilder_jstatics
   RETURN Self

METHOD jm1() CLASS NoBuildingSelectedTouchButtonsBuilder
   NoBuildingSelectedTouchButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS NoBuildingSelectedTouchButtonsBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_NoBuildingSelectedTou_233af99478()
   RETURN Self

    
METHOD getList_0() CLASS NoBuildingSelectedTouchButtonsBuilder
   LOCAL l_list, jvrv, jvx := "", jvcN67931, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:addAllList_1( BasicTouchButtonsBuilder():jinit_BasicTouchButtonsBuilder_0():getList_0() )
            l_list:addAllList_1( BuildingScrollTouchButtonsBuilder():jinit_BuildingScrollTouchButtonsBuilder_0():getList_0() )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67931
            IF ValType( jvcN67931 ) != "C"
                jvcN67931 := JR_Caught( jvcN67931 )
                IF JR_InstanceOf( jvcN67931, "Exception" )
                l_e := jvcN67931
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN67931 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



