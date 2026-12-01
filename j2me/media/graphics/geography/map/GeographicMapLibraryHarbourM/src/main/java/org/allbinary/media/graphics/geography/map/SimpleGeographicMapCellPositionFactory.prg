// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS SimpleGeographicMapCellPositionFactory INHERIT JObject
   MESSAGE initFields_SimpleGeographicMapCe_d3033cd7fd METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SimpleGeographicMapCellPos_311b405227 METHOD jm2()
   METHOD getInstance_7(l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height)
ENDCLASS

CREATE CLASS SimpleGeographicMapCellPositionFactory_jstatics
   VAR f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
   METHOD jclinit()
ENDCLASS

FUNCTION SimpleGeographicMapCellPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleGeographicMapCellPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleGeographicMapCellPositionFactory_jstatics
    ::f_NULL_GEOGRAPHIC_MAP_CELL_POSITION := GeographicMapCellPosition():jinit_GeographicMapCellPosition_6( JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ) )
   RETURN Self

METHOD jm1() CLASS SimpleGeographicMapCellPositionFactory
   SimpleGeographicMapCellPositionFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS SimpleGeographicMapCellPositionFactory
   RETURN " GeographicMapCellPositionFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS SimpleGeographicMapCellPositionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SimpleGeographicMapCe_d3033cd7fd()
   RETURN Self

    
METHOD getInstance_7(l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height) CLASS SimpleGeographicMapCellPositionFactory
        RETURN GeographicMapCellPosition():jinit_GeographicMapCellPosition_6( l_i_column, l_i_row, l_columns, l_rows, l_width, l_height )



