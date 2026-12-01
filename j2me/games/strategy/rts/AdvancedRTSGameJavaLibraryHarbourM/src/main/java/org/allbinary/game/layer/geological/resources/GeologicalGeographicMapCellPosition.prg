// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
#include "hbclass.ch"

CREATE CLASS GeologicalGeographicMapCellPosition INHERIT GeographicMapCellPosition
   VAR f_geologicalResource
   MESSAGE initFields_GeologicalGeographicM_88cb8261a7 METHOD jm1()
   MESSAGE jinit_GeologicalGeographicMapCellPosition_7 METHOD jm2(l_column, l_row, l_columns, l_rows, l_width, l_height, l_geologicalResource)
   METHOD getGeologicalResource_0()
ENDCLASS

CREATE CLASS GeologicalGeographicMapCellPosition_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeologicalGeographicMapCellPosition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeologicalGeographicMapCellPosition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeologicalGeographicMapCellPosition_jstatics
   RETURN Self

METHOD jm1() CLASS GeologicalGeographicMapCellPosition
   GeologicalGeographicMapCellPosition_jcls()
   RETURN Self

    
METHOD jm2(l_column, l_row, l_columns, l_rows, l_width, l_height, l_geologicalResource) CLASS GeologicalGeographicMapCellPosition
        ::GeographicMapCellPosition:jinit_GeographicMapCellPosition_6( l_column, l_row, l_columns, l_rows, l_width, l_height )
        ::initFields_GeologicalGeographicM_88cb8261a7()
        Self:f_geologicalResource := l_geologicalResource
   RETURN Self

    
METHOD getGeologicalResource_0() CLASS GeologicalGeographicMapCellPosition
        RETURN Self:f_geologicalResource



