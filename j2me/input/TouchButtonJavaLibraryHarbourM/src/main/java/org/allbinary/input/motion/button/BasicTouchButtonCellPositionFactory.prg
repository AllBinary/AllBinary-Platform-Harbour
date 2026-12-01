// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS BasicTouchButtonCellPositionFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_TOP_RIGHT
   VAR f_TOP_LEFT
   VAR f_SECOND_FROM_TOP_LEFT
   VAR f_SECOND_FROM_TOP_RIGHT
   VAR f_TOP_SECOND_FROM_LEFT
   VAR f_TOP_SECOND_FROM_RIGHT
   VAR f_BOTTOM_RIGHT
   VAR f_BOTTOM_SECOND_FROM_RIGHT
   VAR f_SECOND_FROM_BOTTOM_RIGHT
   VAR f_THIRD_FROM_BOTTOM_RIGHT
   VAR f_FOURTH_FROM_BOTTOM_RIGHT
   VAR f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT
   VAR f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT
   VAR f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT
   VAR f_BOTTOM_THIRD_FROM_RIGHT
   VAR f_BOTTOM_FOURTH_FROM_RIGHT
   VAR f_BOTTOM_SECOND_FROM_LEFT
   VAR f_SECOND_FROM_BOTTOM_LEFT
   VAR f_THIRD_FROM_BOTTOM_LEFT
   VAR f_BOTTOM_LEFT
   VAR f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT
   MESSAGE initFields_BasicTouchButtonCellP_237ee13c4b METHOD jm1()
   MESSAGE jinit_BasicTouchButtonCellPositionFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS BasicTouchButtonCellPositionFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTouchButtonCellPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTouchButtonCellPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTouchButtonCellPositionFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicTouchButtonCellPositionFactory
   BasicTouchButtonCellPositionFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS BasicTouchButtonCellPositionFactory
   LOCAL l_touchButtonLocationHelper, l_cellPositionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicTouchButtonCellP_237ee13c4b()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        l_touchButtonLocationHelper := TouchButtonLocationHelper():jinit_TouchButtonLocationHelper_0()
        l_cellPositionFactory := CellPositionFactory_jcls():getInstance_0()
        l_cellPositionFactory:init_2( l_touchButtonLocationHelper:getTotalColumns_0(), l_touchButtonLocationHelper:getTotalRows_0() )
        Self:f_TOP_LEFT := l_cellPositionFactory:getInstanceColRow_2( 0, 0 )
        Self:f_TOP_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 1 ), 0 )
        Self:f_BOTTOM_LEFT := l_cellPositionFactory:getInstanceColRow_2( 0, JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 1 ) )
        Self:f_BOTTOM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 1 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 1 ) )
        Self:f_BOTTOM_SECOND_FROM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 2 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 1 ) )
        Self:f_SECOND_FROM_BOTTOM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 1 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 2 ) )
        Self:f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 2 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 2 ) )
        Self:f_BOTTOM_SECOND_FROM_LEFT := l_cellPositionFactory:getInstanceColRow_2( 1, JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 1 ) )
        Self:f_SECOND_FROM_BOTTOM_LEFT := l_cellPositionFactory:getInstanceColRow_2( 0, JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 2 ) )
        Self:f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT := l_cellPositionFactory:getInstanceColRow_2( 1, JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 2 ) )
        IF ( l_touchButtonLocationHelper:getTotalRows_0() > 2 )
            Self:f_SECOND_FROM_TOP_LEFT := l_cellPositionFactory:getInstanceColRow_2( 0, 1 )
            Self:f_SECOND_FROM_TOP_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 1 ), 1 )
        ELSE
            Self:f_SECOND_FROM_TOP_LEFT := l_cellPositionFactory:f_NONE
            Self:f_SECOND_FROM_TOP_RIGHT := l_cellPositionFactory:f_NONE
        ENDIF
        IF ( l_touchButtonLocationHelper:getTotalRows_0() >= 4 )
            Self:f_THIRD_FROM_BOTTOM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 1 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 3 ) )
            Self:f_FOURTH_FROM_BOTTOM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 1 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 4 ) )
            Self:f_THIRD_FROM_BOTTOM_LEFT := l_cellPositionFactory:getInstanceColRow_2( 0, JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 3 ) )
        ELSE
            Self:f_THIRD_FROM_BOTTOM_RIGHT := l_cellPositionFactory:f_NONE
            Self:f_FOURTH_FROM_BOTTOM_RIGHT := l_cellPositionFactory:f_NONE
            Self:f_THIRD_FROM_BOTTOM_LEFT := l_cellPositionFactory:f_NONE
        ENDIF
        IF ( l_touchButtonLocationHelper:getTotalColumns_0() >= 4 )
            Self:f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 3 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 2 ) )
            Self:f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 4 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 2 ) )
            Self:f_BOTTOM_THIRD_FROM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 3 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 1 ) )
            Self:f_BOTTOM_FOURTH_FROM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 4 ), JR_I32( l_touchButtonLocationHelper:getTotalRows_0() - 1 ) )
            Self:f_TOP_SECOND_FROM_LEFT := l_cellPositionFactory:getInstanceColRow_2( 1, 0 )
            Self:f_TOP_SECOND_FROM_RIGHT := l_cellPositionFactory:getInstanceColRow_2( JR_I32( l_touchButtonLocationHelper:getTotalColumns_0() - 2 ), 0 )
        ELSE
            Self:f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT := l_cellPositionFactory:f_NONE
            Self:f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT := l_cellPositionFactory:f_NONE
            Self:f_BOTTOM_THIRD_FROM_RIGHT := l_cellPositionFactory:f_NONE
            Self:f_BOTTOM_FOURTH_FROM_RIGHT := l_cellPositionFactory:f_NONE
            Self:f_TOP_SECOND_FROM_LEFT := l_cellPositionFactory:f_NONE
            Self:f_TOP_SECOND_FROM_RIGHT := l_cellPositionFactory:f_NONE
        ENDIF
   RETURN Self



