// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS EndLevelNoBuildingSelectedTouchB_79776090bb INHERIT TouchButtonsListBuilder
   VAR f_logUtil
   MESSAGE initFields_EndLevelNoBuildingSel_f1956c6f8f METHOD jm1()
   MESSAGE jinit_EndLevelNoBuildingSelected_e22204a7a7 METHOD jm2()
   METHOD getList_0()
ENDCLASS

CREATE CLASS EndLevelNoBuildingSelectedTouchB_79776090bb_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EndLevelNoBuildingSelectedTouchB_79776090bb_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EndLevelNoBuildingSelectedTouchB_79776090bb_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EndLevelNoBuildingSelectedTouchB_79776090bb_jstatics
   RETURN Self

METHOD jm1() CLASS EndLevelNoBuildingSelectedTouchB_79776090bb
   EndLevelNoBuildingSelectedTouchB_79776090bb_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS EndLevelNoBuildingSelectedTouchB_79776090bb
   ::TouchButtonsListBuilder:jinit_TouchButtonsListBuilder_0()
   ::initFields_EndLevelNoBuildingSel_f1956c6f8f()
   RETURN Self

    
METHOD getList_0() CLASS EndLevelNoBuildingSelectedTouchB_79776090bb
   LOCAL l_list, jvrv, jvx := "", jvcN67956, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:addAllList_1( BasicTouchButtonsBuilder():jinit_BasicTouchButtonsBuilder_0():getList_0() )
            l_list:addAllList_1( BuildingScrollTouchButtonsBuilder():jinit_BuildingScrollTouchButtonsBuilder_0():getList_0() )
            ::addList_1( l_list )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67956
            IF ValType( jvcN67956 ) != "C"
                jvcN67956 := JR_Caught( jvcN67956 )
                IF JR_InstanceOf( jvcN67956, "Exception" )
                l_e := jvcN67956
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN67956 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



