// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS CachingGeographicMapCellPositionFactory INHERIT BasicGeographicMapCellPositionFactory
   MESSAGE initFields_CachingGeographicMapC_33e6bea448 METHOD jm1()
   MESSAGE jinit_CachingGeographicMapCellPo_01b8fc7b61 METHOD jm2(l_geographicMapInterface)
   METHOD createInstance_4(l_i_column, l_i_row, l_width, l_height)
ENDCLASS

CREATE CLASS CachingGeographicMapCellPositionFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CachingGeographicMapCellPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CachingGeographicMapCellPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CachingGeographicMapCellPositionFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CachingGeographicMapCellPositionFactory
   CachingGeographicMapCellPositionFactory_jcls()
   RETURN Self

    
METHOD jm2(l_geographicMapInterface) CLASS CachingGeographicMapCellPositionFactory
        ::BasicGeographicMapCellPositionFactory:jinit_BasicGeographicMapCellPosi_6199047d90( l_geographicMapInterface )
        ::initFields_CachingGeographicMapC_33e6bea448()
   RETURN Self

    
METHOD createInstance_4(l_i_column, l_i_row, l_width, l_height) CLASS CachingGeographicMapCellPositionFactory
   LOCAL l_hashtable, l_cellPositionKey, l_cellPositionCanBeNull
        l_hashtable := GeographicMapCellPositionFactory_jcls():getHashtable_0()
        l_cellPositionKey := CellPosition_jcls():toStringColRow_2( l_i_column, l_i_row )
        l_cellPositionCanBeNull := l_hashtable:get_1( l_cellPositionKey )
        IF ( l_cellPositionCanBeNull == NIL )
            l_cellPositionCanBeNull := Self:f_geographicMapCellPositionFactoryInterface:getInstance_7( Self:f_geographicMapInterface, l_i_column, l_i_row, ::getColumns_0(), ::getRows_0(), l_width, l_height )
            Self:f_geographicMapCellPositionArray[ l_i_row + 1 ][ l_i_column + 1 ] := l_cellPositionCanBeNull
            l_hashtable:put_2( l_cellPositionKey, l_cellPositionCanBeNull )
        ENDIF
        RETURN l_cellPositionCanBeNull



