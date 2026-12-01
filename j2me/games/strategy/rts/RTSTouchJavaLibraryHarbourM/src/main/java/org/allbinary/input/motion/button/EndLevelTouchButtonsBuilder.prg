// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS EndLevelTouchButtonsBuilder INHERIT TouchButtonsListBuilder
   VAR f_logUtil
   MESSAGE initFields_EndLevelTouchButtonsBuilder METHOD jm1()
   METHOD jinit_EndLevelTouchButtonsBuilder_0()
   METHOD getList_0()
ENDCLASS

CREATE CLASS EndLevelTouchButtonsBuilder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EndLevelTouchButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EndLevelTouchButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EndLevelTouchButtonsBuilder_jstatics
   RETURN Self

METHOD jm1() CLASS EndLevelTouchButtonsBuilder
   EndLevelTouchButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_EndLevelTouchButtonsBuilder_0() CLASS EndLevelTouchButtonsBuilder
   ::TouchButtonsListBuilder:jinit_TouchButtonsListBuilder_0()
   ::initFields_EndLevelTouchButtonsBuilder()
   RETURN Self

    
METHOD getList_0() CLASS EndLevelTouchButtonsBuilder
   LOCAL l_list, jvrv, jvx := "", jvcN67975, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:addAllList_1( BasicTouchButtonsBuilder():jinit_BasicTouchButtonsBuilder_0():getList_0() )
            l_list:addAllList_1( BuildingScrollTouchButtonsBuilder():jinit_BuildingScrollTouchButtonsBuilder_0():getList_0() )
            l_list:addAllList_1( UpgradeDowngradeTouchButtonsBuilder():jinit_UpgradeDowngradeTouchButtonsBuilder_0():getList_0() )
            ::addList_1( l_list )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67975
            IF ValType( jvcN67975 ) != "C"
                jvcN67975 := JR_Caught( jvcN67975 )
                IF JR_InstanceOf( jvcN67975, "Exception" )
                l_e := jvcN67975
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN67975 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



