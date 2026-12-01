// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include "hbclass.ch"

CREATE CLASS NonPlayerTopViewCharacterBehavior INHERIT TopViewCharacterBehavior
   VAR f_geographicMapBehavior
   VAR f_CLIFF
   MESSAGE initFields_NonPlayerTopViewCharacterBehavior METHOD jm1()
   MESSAGE jinit_NonPlayerTopViewCharacterBehavior_0 METHOD jm2()
   METHOD terrainEvent_7(l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition)
   METHOD terrainMove_4(l_layer, l_geographicMapInterfaceArray, l_x, l_y)
ENDCLASS

CREATE CLASS NonPlayerTopViewCharacterBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NonPlayerTopViewCharacterBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NonPlayerTopViewCharacterBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NonPlayerTopViewCharacterBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS NonPlayerTopViewCharacterBehavior
   NonPlayerTopViewCharacterBehavior_jcls()
    ::f_geographicMapBehavior := MultiGeographicMapBehavior():jinit_MultiGeographicMapBehavior_0()
    ::f_CLIFF := BasicTerrainInfo():jinit_BasicTerrainInfo_1( AngleFactory_jcls():getInstance_0():f_DOWN )
   RETURN Self

METHOD jm2() CLASS NonPlayerTopViewCharacterBehavior
   ::TopViewCharacterBehavior:jinit_TopViewCharacterBehavior_0()
   ::initFields_NonPlayerTopViewCharacterBehavior()
   RETURN Self

    
METHOD terrainEvent_7(l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition) CLASS NonPlayerTopViewCharacterBehavior
   LOCAL l_maxColumns, l_nextTerrainGeographicMapCellPosition, l_geographicMapCellPositionFactory, l_hasSolidBlock, l_terrainEvent
        l_maxColumns := l_geographicMapInterfaceArray[ 1 ]:getAllBinaryTiledLayer_0():getColumns_0()
        IF ( ( l_geographicMapCellPosition:getColumn_0() > 0 ) .AND. ( l_geographicMapCellPosition:getColumn_0() < l_maxColumns ) )
            l_nextTerrainGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
            l_geographicMapCellPositionFactory := l_geographicMapInterfaceArray[ 1 ]:getGeographicMapCellPositionFactory_0()
            IF ( JR_Eq( l_direction, DirectionFactory_jcls():getInstance_0():f_LEFT ) )
                l_nextTerrainGeographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( JR_I32( l_geographicMapCellPosition:getColumn_0() - 1 ), l_geographicMapCellPosition:getRow_0() )
            ELSEIF ( JR_Eq( l_direction, DirectionFactory_jcls():getInstance_0():f_RIGHT ) )
                l_nextTerrainGeographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( JR_I32( l_geographicMapCellPosition:getColumn_0() + 1 ), l_geographicMapCellPosition:getRow_0() )
            ENDIF
            Self:f_geographicMapBehavior:getCellTypeAt_3( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_nextTerrainGeographicMapCellPosition )
            l_hasSolidBlock := ::hasSolidBlock_2( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray )
            IF ( ! l_hasSolidBlock )
                l_terrainEvent := TerrainEventCircularStaticPool_jcls():getInstance_0():getNext_1( Self:f_CLIFF )
                TerrainEventHandler_jcls():getInstance_1( l_layer ):fireEvent_1( l_terrainEvent )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD terrainMove_4(l_layer, l_geographicMapInterfaceArray, l_x, l_y) CLASS NonPlayerTopViewCharacterBehavior
        l_layer:moveDXY_2( l_x, l_y )
    RETURN NIL



