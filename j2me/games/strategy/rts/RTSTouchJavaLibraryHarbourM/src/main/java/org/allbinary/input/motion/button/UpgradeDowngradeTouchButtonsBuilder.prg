// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS UpgradeDowngradeTouchButtonsBuilder INHERIT BaseTouchInput
   VAR f_logUtil
   MESSAGE initFields_UpgradeDowngradeTouch_4de53a012f METHOD jm1()
   MESSAGE jinit_UpgradeDowngradeTouchButtonsBuilder_0 METHOD jm2()
   METHOD getList_0()
ENDCLASS

CREATE CLASS UpgradeDowngradeTouchButtonsBuilder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpgradeDowngradeTouchButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpgradeDowngradeTouchButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpgradeDowngradeTouchButtonsBuilder_jstatics
   RETURN Self

METHOD jm1() CLASS UpgradeDowngradeTouchButtonsBuilder
   UpgradeDowngradeTouchButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS UpgradeDowngradeTouchButtonsBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_UpgradeDowngradeTouch_4de53a012f()
   RETURN Self

    
METHOD getList_0() CLASS UpgradeDowngradeTouchButtonsBuilder
   LOCAL l_list, l_touchButtonLocationHelper, l_cellPositionFactory, l_basicTouchButtonCellPositionFactory, l_commonButtons, l_UP, l_DOWN, jvrv, jvx := "", jvcN69359, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper():jinit_TouchButtonLocationHelper_0()
            l_cellPositionFactory := CellPositionFactory_jcls():getInstance_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory():jinit_BasicTouchButtonCellPositionFactory_0()
            IF ( ( ! JR_Eq( l_basicTouchButtonCellPositionFactory:f_SECOND_FROM_TOP_LEFT, l_cellPositionFactory:f_NONE ) ) .AND. ( ! JR_Eq( l_basicTouchButtonCellPositionFactory:f_SECOND_FROM_TOP_RIGHT, l_cellPositionFactory:f_NONE ) ) )
                l_commonButtons := CommonButtons_jcls():getInstance_0()
                l_UP := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_SPECIAL_BUTTON_TWO, TouchButtonUpgradeResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_SECOND_FROM_TOP_LEFT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
                l_DOWN := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_SPECIAL_BUTTON_ONE, TouchButtonDowngradeResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_SECOND_FROM_TOP_RIGHT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
                l_list:add_1( l_UP )
                l_list:add_1( l_DOWN )
            ENDIF
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69359
            IF ValType( jvcN69359 ) != "C"
                jvcN69359 := JR_Caught( jvcN69359 )
                IF JR_InstanceOf( jvcN69359, "Exception" )
                l_e := jvcN69359
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN69359 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



