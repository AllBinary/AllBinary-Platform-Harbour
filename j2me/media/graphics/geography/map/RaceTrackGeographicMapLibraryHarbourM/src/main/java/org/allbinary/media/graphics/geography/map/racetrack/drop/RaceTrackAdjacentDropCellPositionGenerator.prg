// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack.drop
#include "hbclass.ch"

CREATE CLASS RaceTrackAdjacentDropCellPositionGenerator INHERIT RaceTrackDropCellPositionGenerator
   VAR f_layerCoveringCellPositionsUtil
   VAR f_groupCommonFactory
   VAR f_surroundingCellPositions
   VAR f_hashtable
   VAR f_geographicMapDirectionUtil
   MESSAGE initFields_RaceTrackAdjacentDrop_d58c191d2e METHOD jm1()
   MESSAGE jinit_RaceTrackAdjacentDropCellP_7bfcea8a98 METHOD jm2()
   MESSAGE getFirstNonRoadAdjacentCellPosition_2 METHOD jm3(l_column, l_row)
   METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface)
   METHOD drop_2(l_allBinaryLayerManager, l_index)
ENDCLASS

CREATE CLASS RaceTrackAdjacentDropCellPositionGenerator_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION RaceTrackAdjacentDropCellPositionGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackAdjacentDropCellPositionGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackAdjacentDropCellPositionGenerator_jstatics
    ::f_SINGLETON := RaceTrackAdjacentDropCellPositionGenerator():jinit_RaceTrackAdjacentDropCellP_7bfcea8a98()
   RETURN Self

METHOD jm1() CLASS RaceTrackAdjacentDropCellPositionGenerator
   RaceTrackAdjacentDropCellPositionGenerator_jcls()
    ::f_layerCoveringCellPositionsUtil := LayerCoveringCellPositionsUtil_jcls():getInstance_0()
    ::f_groupCommonFactory := GroupCommonFactory_jcls():getInstance_0()
    ::f_surroundingCellPositions := JR_NewArray( 4, NIL )
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
    ::f_geographicMapDirectionUtil := GeographicMapDirectionUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm1() CLASS RaceTrackAdjacentDropCellPositionGenerator_jstatics
        RETURN RaceTrackAdjacentDropCellPositionGenerator_jcls():f_SINGLETON

    
METHOD jm2() CLASS RaceTrackAdjacentDropCellPositionGenerator
   ::RaceTrackDropCellPositionGenerator:jinit_RaceTrackDropCellPositionGenerator_0()
   ::initFields_RaceTrackAdjacentDrop_d58c191d2e()
   RETURN Self

    
METHOD jm3(l_column, l_row) CLASS RaceTrackAdjacentDropCellPositionGenerator
   LOCAL l_nonRoadGeographicMapCellPosition, l_geographicMapCellPositionFactory, l_baseRaceTrackGeographicMap, l_raceTrackGeographicMapCellTypeFactory, l_geographicMapCellPosition, l_raceTrackGeographicMapCellType, l_index
        l_nonRoadGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        l_geographicMapCellPositionFactory := Self:f_raceTrackGeographicMap:getGeographicMapCellPositionFactory_0()
        Self:f_surroundingCellPositions[ 1 ] := l_geographicMapCellPositionFactory:getAt_2( l_column, JR_I32( l_row - 1 ) )
        Self:f_surroundingCellPositions[ 2 ] := l_geographicMapCellPositionFactory:getAt_2( l_column, JR_I32( l_row + 1 ) )
        Self:f_surroundingCellPositions[ 3 ] := l_geographicMapCellPositionFactory:getAt_2( JR_I32( l_column - 1 ), l_row )
        Self:f_surroundingCellPositions[ 4 ] := l_geographicMapCellPositionFactory:getAt_2( JR_I32( l_column + 1 ), l_row )
        l_baseRaceTrackGeographicMap := Self:f_raceTrackGeographicMap
        l_raceTrackGeographicMapCellTypeFactory := l_baseRaceTrackGeographicMap:getGeographicMapCellTypeFactory_0()
        l_geographicMapCellPosition := NIL
        l_raceTrackGeographicMapCellType := NIL
        l_index := Len( Self:f_surroundingCellPositions )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_geographicMapCellPosition := Self:f_surroundingCellPositions[ l_index + 1 ]
            l_raceTrackGeographicMapCellType := Self:f_raceTrackGeographicMap:getCellTypeAt_1( l_geographicMapCellPosition )
            IF ( ! l_raceTrackGeographicMapCellTypeFactory:isPath_1( l_raceTrackGeographicMapCellType ) )
                l_nonRoadGeographicMapCellPosition := l_geographicMapCellPosition
                EXIT
            ENDIF
        ENDDO
        RETURN l_nonRoadGeographicMapCellPosition

    
METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) CLASS RaceTrackAdjacentDropCellPositionGenerator
        Self:f_hashtable:put_2( AllBinaryGameLayerManager_jcls():f_ID, l_allBinaryGameLayerManager )
        ::RaceTrackDropCellPositionGenerator:update_2( l_allBinaryGameLayerManager, l_geographicMapInterface )
    RETURN NIL

    
METHOD drop_2(l_allBinaryLayerManager, l_index) CLASS RaceTrackAdjacentDropCellPositionGenerator
   LOCAL l_geographicMapCellPosition, l_randomGeographicMapCellPosition, l_dropCellPositionHistory, l_direction, l_objectCanBeNull, l_point, l_x, l_y, l_z, l_layerInterface, l_baseRaceTrackGeographicMap, l_list, l_geographicMapCellType, l_index2
        l_geographicMapCellPosition := Self:f_list:get_1( l_index )
        l_randomGeographicMapCellPosition := ::getFirstNonRoadAdjacentCellPosition_2( l_geographicMapCellPosition:getColumn_0(), l_geographicMapCellPosition:getRow_0() )
        IF ( l_randomGeographicMapCellPosition == NIL )
            RETURN NIL
        ENDIF
        l_dropCellPositionHistory := DropCellPositionHistory_jcls():getInstance_0()
        IF ( ! l_dropCellPositionHistory:isCellPositionWithDrop_1( l_geographicMapCellPosition ) )
            l_direction := Self:f_geographicMapDirectionUtil:getDirectionFromCellPositionToAd_ccbf9125be( l_randomGeographicMapCellPosition, l_geographicMapCellPosition )
            l_objectCanBeNull := Self:f_hashtable:get_1( Self:f_groupCommonFactory:f_ID )
            IF ( l_objectCanBeNull != NIL )
            ELSE
                Self:f_hashtable:put_2( Self:f_groupCommonFactory:f_ID, BasicGroupFactory_jcls():getInstance_0():f_NONE_ARRAY )
            ENDIF
            Self:f_hashtable:put_2( DirectionFactory_jcls():getInstance_0():f_NAME, l_direction )
            l_point := l_randomGeographicMapCellPosition:getPoint_0()
            l_x := l_point:getX_0()
            l_y := l_point:getY_0()
            l_z := l_point:getZ_0()
            l_layerInterface := RaceTrackAdjacentDropLayerFactory_jcls():getInstance_0():getRandomInstance_0():getNextInstance_4( ::f_hashtable, l_x, l_y, l_z )
            l_baseRaceTrackGeographicMap := Self:f_raceTrackGeographicMap
            l_list := Self:f_layerCoveringCellPositionsUtil:getAll_4( l_baseRaceTrackGeographicMap, l_randomGeographicMapCellPosition, l_layerInterface, BasicArrayListD():jinit_BasicArrayListD_0() )
            IF l_dropCellPositionHistory:anyCellPositionWithDrop_1( l_list )
                RETURN NIL
            ENDIF
            l_geographicMapCellType := NIL
            l_index2 := l_list:size_0()
            DO WHILE ( ( ( --l_index2 ) >= 0 ) )
                l_geographicMapCellType := Self:f_raceTrackGeographicMap:getCellTypeAt_1( l_list:get_1( l_index2 ) )
                IF Self:f_raceTrackGeographicMapCellTypeFactory:isPath_1( l_geographicMapCellType )
                    RETURN NIL
                ENDIF
            ENDDO
            l_dropCellPositionHistory:addAll_2( l_list, l_layerInterface )
            l_allBinaryLayerManager:append_1( l_layerInterface )
        ENDIF
    RETURN NIL



