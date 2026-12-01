// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
#include "hbclass.ch"

CREATE CLASS GeologicalGeographicMapCellPositionFactory INHERIT JObject
   VAR f_resourcePerMapCellType
   MESSAGE initFields_GeologicalGeographicM_fed6468d63 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GeologicalGeographicMapCel_7b717cc18e METHOD jm2(l_resourcePerMapCellType)
   METHOD getInstance_7(l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height)
ENDCLASS

CREATE CLASS GeologicalGeographicMapCellPositionFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeologicalGeographicMapCellPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeologicalGeographicMapCellPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeologicalGeographicMapCellPositionFactory_jstatics
   RETURN Self

METHOD jm1() CLASS GeologicalGeographicMapCellPositionFactory
   GeologicalGeographicMapCellPositionFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS GeologicalGeographicMapCellPositionFactory
   RETURN " GeographicMapCellPositionFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_resourcePerMapCellType) CLASS GeologicalGeographicMapCellPositionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GeologicalGeographicM_fed6468d63()
        Self:f_resourcePerMapCellType := l_resourcePerMapCellType
   RETURN Self

    
METHOD getInstance_7(l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height) CLASS GeologicalGeographicMapCellPositionFactory
   LOCAL l_tiledLayer, l_resources
        l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_resources := JR_I32( Self:f_resourcePerMapCellType[ l_tiledLayer:getCell_2( l_i_column, l_i_row ) + 1 ] + MyRandomFactory_jcls():getInstance_0():getAbsoluteNextInt_1( 1000 ) )
        RETURN GeologicalGeographicMapCellPosition():jinit_GeologicalGeographicMapCellPosition_7( l_i_column, l_i_row, l_columns, l_rows, l_width, l_height, GeologicalResource():jinit_GeologicalResource_1( l_resources ) )



