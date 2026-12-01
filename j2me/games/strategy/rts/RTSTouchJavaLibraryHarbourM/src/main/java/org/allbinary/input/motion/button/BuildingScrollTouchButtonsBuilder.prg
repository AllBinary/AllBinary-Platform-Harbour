// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS BuildingScrollTouchButtonsBuilder INHERIT BaseTouchInput
   VAR f_logUtil
   MESSAGE initFields_BuildingScrollTouchButtonsBuilder METHOD jm1()
   MESSAGE jinit_BuildingScrollTouchButtonsBuilder_0 METHOD jm2()
   METHOD getList_0()
ENDCLASS

CREATE CLASS BuildingScrollTouchButtonsBuilder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BuildingScrollTouchButtonsBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingScrollTouchButtonsBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingScrollTouchButtonsBuilder_jstatics
   RETURN Self

METHOD jm1() CLASS BuildingScrollTouchButtonsBuilder
   BuildingScrollTouchButtonsBuilder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS BuildingScrollTouchButtonsBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_BuildingScrollTouchButtonsBuilder()
   RETURN Self

    
METHOD getList_0() CLASS BuildingScrollTouchButtonsBuilder
   LOCAL l_list, l_touchButtonLocationHelper, l_commonButtons, l_basicTouchButtonCellPositionFactory, l_LEFT, l_RIGHT, jvrv, jvx := "", jvcN69187, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper():jinit_TouchButtonLocationHelper_0()
            l_commonButtons := CommonButtons_jcls():getInstance_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory():jinit_BasicTouchButtonCellPositionFactory_0()
            l_LEFT := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_LEFT, TouchButtonStrafeLeftResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_TOP_LEFT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_RIGHT := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_RIGHT, TouchButtonStrafeRightResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory:f_TOP_RIGHT, l_touchButtonLocationHelper:getColumnsRemainderHalf_0(), l_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            l_list:add_1( l_LEFT )
            l_list:add_1( l_RIGHT )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69187
            IF ValType( jvcN69187 ) != "C"
                jvcN69187 := JR_Caught( jvcN69187 )
                IF JR_InstanceOf( jvcN69187, "Exception" )
                l_e := jvcN69187
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN69187 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



