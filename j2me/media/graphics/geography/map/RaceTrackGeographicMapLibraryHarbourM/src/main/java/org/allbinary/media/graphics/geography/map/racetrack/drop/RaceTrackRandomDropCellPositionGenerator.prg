// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack.drop
#include "hbclass.ch"

CREATE CLASS RaceTrackRandomDropCellPositionGenerator INHERIT RaceTrackDropCellPositionGenerator
   VAR f_myRandomFactory
   VAR f_cellsPerRowOrColumn INIT 0
   VAR f_totalCells INIT 0
   VAR f_rowArray
   VAR f_columnArray
   VAR f_cellWidth INIT 0
   VAR f_cellHeight INIT 0
   MESSAGE initFields_RaceTrackRandomDropCe_03cd4c3e8d METHOD jm1()
   MESSAGE jinit_RaceTrackRandomDropCellPos_aa0e98ca77 METHOD jm2()
   METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface)
   METHOD drop_2(l_allBinaryLayerManager, l_index)
ENDCLASS

CREATE CLASS RaceTrackRandomDropCellPositionGenerator_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RaceTrackRandomDropCellPositionGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackRandomDropCellPositionGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackRandomDropCellPositionGenerator_jstatics
    ::f_SINGLETON := RaceTrackRandomDropCellPositionGenerator():jinit_RaceTrackRandomDropCellPos_aa0e98ca77()
   RETURN Self

METHOD jm1() CLASS RaceTrackRandomDropCellPositionGenerator
   RaceTrackRandomDropCellPositionGenerator_jcls()
    ::f_myRandomFactory := MyRandomFactory_jcls():getInstance_0()
    ::f_cellsPerRowOrColumn := 3
    ::f_totalCells := JR_I32( Self:f_cellsPerRowOrColumn * Self:f_cellsPerRowOrColumn )
    ::f_rowArray := { 0, 1, 2, 0, 1, 2, 0, 1, 2 }
    ::f_columnArray := { 0, 0, 0, 1, 1, 1, 2, 2, 2 }
   RETURN Self

    
METHOD getInstance_0() CLASS RaceTrackRandomDropCellPositionGenerator_jstatics
        RETURN RaceTrackRandomDropCellPositionGenerator_jcls():f_SINGLETON

    
METHOD jm2() CLASS RaceTrackRandomDropCellPositionGenerator
   ::RaceTrackDropCellPositionGenerator:jinit_RaceTrackDropCellPositionGenerator_0()
   ::initFields_RaceTrackRandomDropCe_03cd4c3e8d()
   RETURN Self

    
METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) CLASS RaceTrackRandomDropCellPositionGenerator
   LOCAL l_tiledLayer
        ::RaceTrackDropCellPositionGenerator:update_2( l_allBinaryGameLayerManager, l_geographicMapInterface )
        l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        Self:f_cellWidth := JR_IDiv( l_tiledLayer:getCellWidth_0(), Self:f_cellsPerRowOrColumn )
        Self:f_cellHeight := JR_IDiv( l_tiledLayer:getCellHeight_0(), Self:f_cellsPerRowOrColumn )
    RETURN NIL

    
METHOD drop_2(l_allBinaryLayerManager, l_index) CLASS RaceTrackRandomDropCellPositionGenerator
   LOCAL l_geographicMapCellPosition, l_point, l_randomCell, l_row, l_column, l_x, l_y, l_pickedUpLayerInterfaceFactory, l_tiledLayer, l_pickupLayer
        l_geographicMapCellPosition := Self:f_list:get_1( l_index )
        l_point := l_geographicMapCellPosition:getPoint_0()
        l_randomCell := Self:f_myRandomFactory:getAbsoluteNextInt_1( Self:f_totalCells )
        l_row := Self:f_rowArray[ l_randomCell + 1 ]
        l_column := Self:f_columnArray[ l_randomCell + 1 ]
        l_x := JR_I32( l_point:getX_0() + (JR_I32( l_row * Self:f_cellWidth )) )
        l_y := JR_I32( l_point:getY_0() + (JR_I32( l_column * Self:f_cellHeight )) )
        l_pickedUpLayerInterfaceFactory := DropLayerFactory_jcls():getInstance_0():getRandomInstance_0()
        l_tiledLayer := Self:f_raceTrackGeographicMap:getAllBinaryTiledLayer_0()
        l_pickupLayer := PickupLayerCircularStaticPool_jcls():getInstance_0():getInstanceXYZ_4( l_pickedUpLayerInterfaceFactory, l_x, l_y, JR_I32( l_tiledLayer:getZP_0() + 3 ) )
        l_pickupLayer:setTiledLayer_1( l_tiledLayer )
        l_allBinaryLayerManager:append_1( l_pickupLayer )
    RETURN NIL



