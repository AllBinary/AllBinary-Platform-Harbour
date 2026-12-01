// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPosition INHERIT CellPosition
   VAR f_point
   VAR f_midPoint
   METHOD initFields_GeographicMapCellPosition()
   METHOD jinit_GeographicMapCellPosition_6(l_column, l_row, l_columns, l_rows, l_width, l_height)
   METHOD getPoint_0()
   METHOD getMidPoint_0()
   METHOD setMidPoint_1(l_midPoint)
ENDCLASS

CREATE CLASS GeographicMapCellPosition_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPosition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPosition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPosition_jstatics
   RETURN Self

METHOD initFields_GeographicMapCellPosition() CLASS GeographicMapCellPosition
   GeographicMapCellPosition_jcls()
   RETURN Self

    
METHOD jinit_GeographicMapCellPosition_6(l_column, l_row, l_columns, l_rows, l_width, l_height) CLASS GeographicMapCellPosition
   LOCAL l_x, l_y, l_pointFactory
        ::CellPosition:jinit_CellPosition_4( l_column, l_row, l_columns, l_rows )
        ::initFields_GeographicMapCellPosition()
        l_x := JR_I32( ::getColumn_0() * l_width )
        l_y := JR_I32( ::getRow_0() * l_height )
        l_pointFactory := PointFactory_jcls():getInstance_0()
        Self:f_point := l_pointFactory:createXY_2( l_x, l_y )
        Self:f_midPoint := l_pointFactory:createXY_2( JR_I32( l_x + (hb_bitShift( l_width, - hb_bitAnd( 1, 31 ) )) ), JR_I32( l_y + (hb_bitShift( l_height, - hb_bitAnd( 1, 31 ) )) ) )
   RETURN Self

    
METHOD getPoint_0() CLASS GeographicMapCellPosition
        RETURN Self:f_point

    
METHOD getMidPoint_0() CLASS GeographicMapCellPosition
        RETURN Self:f_midPoint

    
METHOD setMidPoint_1(l_midPoint) CLASS GeographicMapCellPosition
        Self:f_midPoint := l_midPoint
    RETURN NIL



