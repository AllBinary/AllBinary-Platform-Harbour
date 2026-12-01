// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS CellPosition INHERIT V
   VAR f_id INIT 0
   VAR f_column INIT 0
   VAR f_row INIT 0
   METHOD initFields_CellPosition()
   METHOD jinit_CellPosition_4(l_column, l_row, l_columns, l_rows)
   METHOD getColumn_0()
   METHOD getRow_0()
   METHOD toString_0()
   METHOD getId_0()
ENDCLASS

CREATE CLASS CellPosition_jstatics
   METHOD jclinit()
   METHOD toStringCellPosition_1(l_basicGeographicMapCellPosition)
   METHOD toStringColRow_2(l_i_column, l_i_row)
ENDCLASS

FUNCTION CellPosition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CellPosition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CellPosition_jstatics
   RETURN Self

METHOD initFields_CellPosition() CLASS CellPosition
   CellPosition_jcls()
   RETURN Self

    
METHOD jinit_CellPosition_4(l_column, l_row, l_columns, l_rows) CLASS CellPosition
   ::V:jinit_V_0()
   ::initFields_CellPosition()
        Self:f_column := l_column
        Self:f_row := l_row
        Self:f_id := JR_I32( (JR_I32( l_row * l_columns )) + l_column )
   RETURN Self

    
METHOD getColumn_0() CLASS CellPosition
        RETURN Self:f_column

    
METHOD getRow_0() CLASS CellPosition
        RETURN Self:f_row

    
METHOD toString_0() CLASS CellPosition
        RETURN CellPosition_jcls():toStringColRow_2( ::getColumn_0(), ::getRow_0() )

    
METHOD toStringCellPosition_1(l_basicGeographicMapCellPosition) CLASS CellPosition_jstatics
        RETURN CellPosition_jcls():toStringColRow_2( l_basicGeographicMapCellPosition:getColumn_0(), l_basicGeographicMapCellPosition:getRow_0() )

    
METHOD toStringColRow_2(l_i_column, l_i_row) CLASS CellPosition_jstatics
   LOCAL l_stringBuffer, l_commonSeps
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringBuffer:append_1( l_commonSeps:f_PARENTHESIS_OPEN )
        l_stringBuffer:appendint_1( l_i_column )
        l_stringBuffer:append_1( l_commonSeps:f_COMMA )
        l_stringBuffer:appendint_1( l_i_row )
        l_stringBuffer:append_1( l_commonSeps:f_PARENTHESIS_CLOSE )
        RETURN l_stringBuffer:toString_0()

    
METHOD getId_0() CLASS CellPosition
        RETURN Self:f_id



