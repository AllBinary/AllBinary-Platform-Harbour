// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionFactoryInterface INHERIT JObject
   MESSAGE jinit_GeographicMapCellPositionF_a4bce55266 METHOD jm1()
   METHOD getInstance_7(l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height)
ENDCLASS

CREATE CLASS GeographicMapCellPositionFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionFactoryInterface
   RETURN Self

    
METHOD getInstance_7(l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height) CLASS GeographicMapCellPositionFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



