// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
#include "hbclass.ch"

CREATE CLASS AnyRandomDropCellPositionGenerator INHERIT BaseDropCellPositionGenerator
   VAR f_list
   VAR f_geographicMapInterface
   MESSAGE initFields_AnyRandomDropCellPosi_7706bcd01b METHOD jm1()
   MESSAGE jinit_AnyRandomDropCellPositionGenerator_0 METHOD jm2()
   METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface)
   METHOD processTick_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS AnyRandomDropCellPositionGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnyRandomDropCellPositionGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnyRandomDropCellPositionGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnyRandomDropCellPositionGenerator_jstatics
   RETURN Self

METHOD jm1() CLASS AnyRandomDropCellPositionGenerator
   AnyRandomDropCellPositionGenerator_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_geographicMapInterface := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm2() CLASS AnyRandomDropCellPositionGenerator
   ::BaseDropCellPositionGenerator:jinit_BaseDropCellPositionGenerator_0()
   ::initFields_AnyRandomDropCellPosi_7706bcd01b()
   RETURN Self

    
METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) CLASS AnyRandomDropCellPositionGenerator
   LOCAL l_basicGeographicMapCellPositionFactory, l_randomFactory, l_tiledLayer, l_total, l_randomColumn, l_randomRow, l_geographicMapCellPosition, l_index
        Self:f_geographicMapInterface := l_geographicMapInterface
        l_basicGeographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_randomFactory := MyRandomFactory_jcls():getInstance_0()
        l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_total := JR_I32( l_tiledLayer:getColumns_0() * l_tiledLayer:getRows_0() )
        l_randomColumn := 0
        l_randomRow := 0
        l_geographicMapCellPosition := NIL
        l_index := l_total
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_randomColumn := l_randomFactory:getAbsoluteNextInt_1( l_tiledLayer:getColumns_0() )
            l_randomRow := l_randomFactory:getAbsoluteNextInt_1( l_tiledLayer:getRows_0() )
            l_geographicMapCellPosition := l_basicGeographicMapCellPositionFactory:getAt_2( l_randomColumn, l_randomRow )
            IF ::isDropAllowedAt_1( l_geographicMapCellPosition )
                Self:f_list:add_1( l_geographicMapCellPosition )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS AnyRandomDropCellPositionGenerator
    RETURN NIL



