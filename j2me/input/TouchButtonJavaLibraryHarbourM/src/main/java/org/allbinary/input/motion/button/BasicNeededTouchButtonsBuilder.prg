// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS BasicNeededTouchButtonsBuilder INHERIT BaseTouchInput
   VAR f_logUtil
   MESSAGE initFields_BasicNeededTouchButtonsBuilder METHOD jm1()
   MESSAGE jinit_BasicNeededTouchButtonsBuilder_0 METHOD jm2()
   METHOD getList_0()
ENDCLASS

CREATE CLASS BasicNeededTouchButtonsBuilder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicNeededTouchButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicNeededTouchButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicNeededTouchButtonsBuilder_jstatics
   RETURN Self

METHOD jm1() CLASS BasicNeededTouchButtonsBuilder
   BasicNeededTouchButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS BasicNeededTouchButtonsBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_BasicNeededTouchButtonsBuilder()
   RETURN Self

    
METHOD getList_0() CLASS BasicNeededTouchButtonsBuilder
   LOCAL l_list, l_touchButtonLocationHelper, l_basicTouchButtonCellPositionFactory, l_commonButtons, l_animationInterface, l_UP, l_DOWN, l_LEFT, l_RIGHT, jvrv, jvx := "", jvcN69396, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper():jinit_TouchButtonLocationHelper_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory():jinit_BasicTouchButtonCellPositionFactory_0()
            l_commonButtons := CommonButtons_jcls():getInstance_0()
            l_animationInterface := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
            l_UP := TouchButton():jinit_TouchButton_7( BasicTouchInputFactory_jcls():getInstance_0():f_UP, l_animationInterface, l_animationInterface, l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_SECOND_FROM_BOTTOM_LEFT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_DOWN := TouchButton():jinit_TouchButton_7( BasicTouchInputFactory_jcls():getInstance_0():f_DOWN, l_animationInterface, l_animationInterface, l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_BOTTOM_LEFT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_LEFT := TouchButton():jinit_TouchButton_7( BasicTouchInputFactory_jcls():getInstance_0():f_LEFT, l_animationInterface, l_animationInterface, l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_BOTTOM_SECOND_FROM_RIGHT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_RIGHT := TouchButton():jinit_TouchButton_7( BasicTouchInputFactory_jcls():getInstance_0():f_RIGHT, l_animationInterface, l_animationInterface, l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_BOTTOM_RIGHT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_list:add_1( l_UP )
            l_list:add_1( l_DOWN )
            l_list:add_1( l_LEFT )
            l_list:add_1( l_RIGHT )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69396
            IF ValType( jvcN69396 ) != "C"
                jvcN69396 := JR_Caught( jvcN69396 )
                IF JR_InstanceOf( jvcN69396, "Exception" )
                l_e := jvcN69396
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_LIST, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN69396 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



