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
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTouchButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTouchButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTouchButtonsBuilder_jstatics
   RETURN Self

METHOD initFields_BasicTouchButtonsBuilder() CLASS BasicTouchButtonsBuilder
   BasicTouchButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_BasicTouchButtonsBuilder_0() CLASS BasicTouchButtonsBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_BasicTouchButtonsBuilder()
   RETURN Self

    
METHOD getList_0() CLASS BasicTouchButtonsBuilder
   LOCAL l_list, l_commonButtons, l_touchButtonLocationHelper, l_basicTouchButtonCellPositionFactory, l_UP, l_DOWN, l_LEFT, l_RIGHT, jvrv, jvx := "", jvcN69242, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_commonButtons := CommonButtons_jcls():getInstance_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper():jinit_TouchButtonLocationHelper_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory():jinit_BasicTouchButtonCellPositionFactory_0()
            l_UP := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_UP, TouchButtonUpResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_SECOND_FROM_BOTTOM_LEFT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_DOWN := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_DOWN, TouchButtonDownResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_BOTTOM_LEFT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_LEFT := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_SPECIAL_BUTTON_FOUR, TouchButtonTurnLeftResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_BOTTOM_SECOND_FROM_RIGHT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_RIGHT := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_SPECIAL_BUTTON_THREE, TouchButtonTurnRightResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_BOTTOM_RIGHT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_list:add_1( l_UP )
            l_list:add_1( l_LEFT )
            l_list:add_1( l_RIGHT )
            l_list:add_1( l_DOWN )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69242
            IF ValType( jvcN69242 ) != "C"
                jvcN69242 := JR_Caught( jvcN69242 )
                IF JR_InstanceOf( jvcN69242, "Exception" )
                l_e := jvcN69242
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_LIST, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN69242 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



