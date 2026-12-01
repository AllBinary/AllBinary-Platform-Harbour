// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS PreGameScrollSelectionTouchButtonsBuilder INHERIT BaseTouchInput
   VAR f_logUtil
   MESSAGE initFields_PreGameScrollSelectio_fdadc0c4be METHOD jm1()
   MESSAGE jinit_PreGameScrollSelectionTouc_71497e9896 METHOD jm2()
   METHOD getList_0()
ENDCLASS

CREATE CLASS PreGameScrollSelectionTouchButtonsBuilder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PreGameScrollSelectionTouchButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreGameScrollSelectionTouchButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreGameScrollSelectionTouchButtonsBuilder_jstatics
   RETURN Self

METHOD jm1() CLASS PreGameScrollSelectionTouchButtonsBuilder
   PreGameScrollSelectionTouchButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS PreGameScrollSelectionTouchButtonsBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_PreGameScrollSelectio_fdadc0c4be()
   RETURN Self

    
METHOD getList_0() CLASS PreGameScrollSelectionTouchButtonsBuilder
   LOCAL l_list, l_touchButtonLocationHelper, l_commonButtons, l_basicTouchButtonCellPositionFactory, l_LEFT, l_RIGHT, l_START, jvrv, jvx := "", jvcN69209, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_GET_LIST )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper():jinit_TouchButtonLocationHelper_0()
            l_commonButtons := CommonButtons_jcls():getInstance_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory():jinit_BasicTouchButtonCellPositionFactory_0()
            l_LEFT := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_LEFT, TouchButtonStrafeLeftResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_TOP_LEFT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_RIGHT := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_RIGHT, TouchButtonStrafeRightResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_TOP_RIGHT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_START := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_SPECIAL_BUTTON_FIVE, TouchButtonStartResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_BOTTOM_RIGHT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_list:add_1( l_LEFT )
            l_list:add_1( l_RIGHT )
            l_list:add_1( l_START )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69209
            IF ValType( jvcN69209 ) != "C"
                jvcN69209 := JR_Caught( jvcN69209 )
                IF JR_InstanceOf( jvcN69209, "Exception" )
                l_e := jvcN69209
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_LIST, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN69209 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



