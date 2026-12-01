// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS PathFindingInfoFactory INHERIT BasePathFindingInfoFactory
   VAR f_MAX_DIRECTIONS INIT 0
   VAR f_pathFindingInfo
   VAR f_basicGeographicMapGraph
   VAR f_basicGeographicMapPathFinder
   VAR f_pathFinderGraphVisitorFactoryInterface
   METHOD initFields_PathFindingInfoFactory()
   METHOD jinit_PathFindingInfoFactory_2(l_pathFinderGraphVisitorFactoryInterface, l_max)
   METHOD getInstancePathFindingInfo_2(l_geographicMapInterface, l_mapArray)
   METHOD init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
   METHOD buildPathFindingNodesForCellPosition_4(l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_cellPosition)
   METHOD buildPathFindingNodes_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
ENDCLASS

CREATE CLASS PathFindingInfoFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD initMax_1(l_max)
ENDCLASS

FUNCTION PathFindingInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingInfoFactory_jstatics
   RETURN Self

METHOD initFields_PathFindingInfoFactory() CLASS PathFindingInfoFactory
   PathFindingInfoFactory_jcls()
    ::f_MAX_DIRECTIONS := 4
   RETURN Self

    
METHOD getInstance_0() CLASS PathFindingInfoFactory_jstatics
        RETURN PathFindingInfoFactory_jcls():f_instance

    
METHOD initMax_1(l_max) CLASS PathFindingInfoFactory_jstatics
        PathFindingInfoFactory_jcls():f_instance := PathFindingInfoFactory():jinit_PathFindingInfoFactory_2( SimplePathFinderGraphVisitorFactory():jinit_SimplePathFinderGraphVisitorFactory_3( 1, 1, Integer_jcls():f_MAX_VALUE ), l_max )
    RETURN NIL

    
METHOD jinit_PathFindingInfoFactory_2(l_pathFinderGraphVisitorFactoryInterface, l_max) CLASS PathFindingInfoFactory
   LOCAL l_commonStrings
   ::BasePathFindingInfoFactory:jinit_BasePathFindingInfoFactory_0()
   ::initFields_PathFindingInfoFactory()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        PreLogUtil_jcls():put_3( e"Using Dynamic Path Finding", Self, l_commonStrings:f_GET_INSTANCE )
        Self:f_basicGeographicMapPathFinder := BasicGeographicMapPathFinder():jinit_BasicGeographicMapPathFinder_1( l_max )
        Self:f_pathFindingInfo := PathFindingInfo():jinit_PathFindingInfo_3( PathFindingNodeCostInfoFactory():jinit_PathFindingNodeCostInfoFactory_1( l_max ), BasicArrayListS():jinit_BasicArrayListS_1( 1 ), BasicArrayListS():jinit_BasicArrayListS_1( 1 ) )
        Self:f_basicGeographicMapGraph := BasicGeographicMapGraph():jinit_BasicGeographicMapGraph_1( Self:f_pathFindingInfo:getPathFindingNodeCostInfoFactoryInterface_0() )
        Self:f_pathFinderGraphVisitorFactoryInterface := l_pathFinderGraphVisitorFactoryInterface
   RETURN Self

    
METHOD getInstancePathFindingInfo_2(l_geographicMapInterface, l_mapArray) CLASS PathFindingInfoFactory
   LOCAL l_pathFindingInfo
        l_pathFindingInfo := PathFindingInfo():jinit_PathFindingInfo_3( Self:f_pathFindingInfo:getPathFindingNodeCostInfoFactoryInterface_0(), BasicArrayListS():jinit_BasicArrayListS_1( 1 ), BasicArrayListS():jinit_BasicArrayListS_1( 1 ) )
        RaceTrackRoadsGeographicMapCellH_96c38fec7f_jcls():getInstance_0():init_0()
        ::init_3( l_geographicMapInterface, l_pathFindingInfo, l_mapArray )
        Self:f_basicGeographicMapPathFinder:init_3( l_geographicMapInterface, Self:f_basicGeographicMapGraph, Self:f_pathFinderGraphVisitorFactoryInterface:getInstance_1( l_geographicMapInterface ) )
        l_pathFindingInfo:setPathFinder_1( Self:f_basicGeographicMapPathFinder )
        RETURN l_pathFindingInfo

    
METHOD init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) CLASS PathFindingInfoFactory
        ::BasePathFindingInfoFactory:init_3( l_geographicMapInterface, l_pathFindingInfo, l_mapArray )
        ::buildPathFindingNodes_3( l_geographicMapInterface, l_pathFindingInfo, l_mapArray )
    RETURN NIL

    
METHOD buildPathFindingNodesForCellPosition_4(l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_cellPosition) CLASS PathFindingInfoFactory
   LOCAL l_geographicMapCellPositionFactory, l_cellTypeId, l_geographicMapCellType, l_raceTrackGeographicMapCellType, l_allBinaryTiledLayer, l_pathFindingNodeCostInfoFactoryInterface, l_basicGeographicMapUtil, l_row, l_column, l_goingToGeographicMapCellPosition, l_costFromStart, l_costToEnd, l_index, jvforN72847
        l_geographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_cellTypeId := l_mapArray[ l_cellPosition:getRow_0() + 1 ][ l_cellPosition:getColumn_0() + 1 ]
        l_geographicMapCellType := GeographicMapCellTypeFactory_jcls():getInstance_0():get_1( l_geographicMapInterface:getCellTypeFromMapCellTypeInt_1( l_cellTypeId ) )
        l_raceTrackGeographicMapCellType := l_geographicMapCellType
        l_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_pathFindingNodeCostInfoFactoryInterface := l_pathFindingInfo:getPathFindingNodeCostInfoFactoryInterface_0()
        l_basicGeographicMapUtil := BasicGeographicMapUtil_jcls():getInstance_0()
        l_row := 0
        l_column := 0
        l_goingToGeographicMapCellPosition := NIL
        l_costFromStart := 0
        l_costToEnd := 0
        l_index := 0
        jvforN72847 := .T.
        DO WHILE IIF( jvforN72847, ( jvforN72847 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_MAX_DIRECTIONS ) )
            l_row := l_basicGeographicMapUtil:getBorderingRow_2( l_index, l_cellPosition )
            l_column := l_basicGeographicMapUtil:getBorderingColumn_2( l_index, l_cellPosition )
            IF ( ( ( ( l_row < l_allBinaryTiledLayer:getRows_0() ) .AND. ( l_column < l_allBinaryTiledLayer:getColumns_0() ) ) .AND. ( l_row >= 0 ) ) .AND. ( l_column >= 0 ) )
                l_goingToGeographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( l_column, l_row )
                l_costFromStart := l_raceTrackGeographicMapCellType:getTravelCost_0()
                l_costToEnd := l_costFromStart
                l_pathFindingNodeCostInfoFactoryInterface:create_5( l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_cellPosition, l_costFromStart, l_costToEnd )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD buildPathFindingNodes_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) CLASS PathFindingInfoFactory
   LOCAL l_geographicMapCellPositionFactory, l_allBinaryTiledLayer, l_totalColumns, l_totalRows, l_column, jvforN73677, l_row, jvforN73685
        l_geographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_totalColumns := l_allBinaryTiledLayer:getColumns_0()
        l_totalRows := l_allBinaryTiledLayer:getRows_0()
        l_column := 0
        jvforN73677 := .T.
        DO WHILE IIF( jvforN73677, ( jvforN73677 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < l_totalColumns ) )
            l_row := 0
            jvforN73685 := .T.
            DO WHILE IIF( jvforN73685, ( jvforN73685 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_totalRows ) )
                ::buildPathFindingNodesForCellPosition_4( l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_geographicMapCellPositionFactory:getAt_2( l_column, l_row ) )
            ENDDO
        ENDDO
    RETURN NIL



