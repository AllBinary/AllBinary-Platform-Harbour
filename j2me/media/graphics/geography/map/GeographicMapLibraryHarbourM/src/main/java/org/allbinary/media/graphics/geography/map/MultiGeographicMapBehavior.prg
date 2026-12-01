// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS MultiGeographicMapBehavior INHERIT JObject
   MESSAGE initFields_MultiGeographicMapBehavior METHOD jm1()
   METHOD jinit_MultiGeographicMapBehavior_0()
   METHOD getCellTypeAt_3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS MultiGeographicMapBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultiGeographicMapBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultiGeographicMapBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultiGeographicMapBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS MultiGeographicMapBehavior
   MultiGeographicMapBehavior_jcls()
   RETURN Self

METHOD jinit_MultiGeographicMapBehavior_0() CLASS MultiGeographicMapBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_MultiGeographicMapBehavior()
   RETURN Self

    
METHOD getCellTypeAt_3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition) CLASS MultiGeographicMapBehavior
   LOCAL l_size, l_cellType, l_index
        l_size := Len( l_geographicMapInterfaceArray )
        l_cellType := GeographicMapCellType_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_TYPE
        l_index := l_size
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_cellType := l_geographicMapInterfaceArray[ l_index + 1 ]:getCellTypeAt_1( l_geographicMapCellPosition )
            l_geographicMapCellTypeArray[ l_index + 1 ] := l_cellType
        ENDDO
        RETURN l_geographicMapCellTypeArray



