// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFinder INHERIT GeographicPathFinderBase
   VAR f_logUtil
   VAR f_basicArrayListUtil
   VAR f_mathUtil
   VAR f_openPriorityQueue
   VAR f_closedSet
   VAR f_geographicMapInterface
   VAR f_costArray
   METHOD initFields_PathFinder()
   METHOD jinit_PathFinder_0()
   METHOD init_1(l_geographicMapInterface)
   METHOD searchTotalPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths)
   METHOD searchTotalPathN_4(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState)
   METHOD search_2(l_startPathFindingNode, l_endPathFindingNode)
   METHOD searchStart_3(l_startPathFindingNode, l_endPathFindingNode, l_multipassState)
   METHOD searchN_3(l_startPathFindingNode, l_endPathFindingNode, l_multipassState)
   METHOD findPath_2(l_start, l_target)
   METHOD findPathStart_3(l_start, l_target, l_multipassState)
   METHOD findPathEnd_3(l_start, l_target, l_multipassState)
   METHOD extractPath_2(l_start, l_current)
ENDCLASS

CREATE CLASS PathFinder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFinder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFinder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFinder_jstatics
   RETURN Self

METHOD initFields_PathFinder() CLASS PathFinder
   PathFinder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
    ::f_mathUtil := MathUtil_jcls():getInstance_0()
    ::f_openPriorityQueue := ABPriorityQueue():jinit_ABPriorityQueue_0()
    ::f_closedSet := ABHashSet():jinit_ABHashSet_0()
    ::f_geographicMapInterface := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
    ::f_costArray := PathFindingNodeCost_jcls():f_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
   RETURN Self

METHOD jinit_PathFinder_0() CLASS PathFinder
   ::GeographicPathFinderBase:jinit_GeographicPathFinderBase_0()
   ::initFields_PathFinder()
   RETURN Self

    
METHOD init_1(l_geographicMapInterface) CLASS PathFinder
   LOCAL l_tiledLayer, l_basicGeographicMapCellPositionFactory, l_node, l_sizeX, l_sizeY, l_column, jvforN71821, l_row, jvforN71829, l_geographicMapCellType, l_raceTrackGeographicMapCellType
        Self:f_geographicMapInterface := l_geographicMapInterface
        l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        Self:f_costArray := JR_NewArray2( l_tiledLayer:getColumns_0(), l_tiledLayer:getRows_0(), NIL )
        l_basicGeographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_node := NIL
        l_sizeX := Len( Self:f_costArray )
        l_sizeY := Len( Self:f_costArray[ 1 ] )
        l_column := 0
        jvforN71821 := .T.
        DO WHILE IIF( jvforN71821, ( jvforN71821 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < l_sizeX ) )
            l_row := 0
            jvforN71829 := .T.
            DO WHILE IIF( jvforN71829, ( jvforN71829 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_sizeY ) )
                l_geographicMapCellType := l_geographicMapInterface:getCellTypeAt_1( l_basicGeographicMapCellPositionFactory:getAt_2( l_column, l_row ) )
                l_raceTrackGeographicMapCellType := l_geographicMapCellType
                l_node := PathFindingNodeCost():jinit_PathFindingNodeCost_3( NullUtil_jcls():getInstance_0():f_NULL_OBJECT, l_basicGeographicMapCellPositionFactory:getAt_2( l_column, l_row ), PathFindingNodeCostInfo():jinit_PathFindingNodeCostInfo_2( l_raceTrackGeographicMapCellType:getTravelCost_0(), JR_I32( - ( 1 ) ) ) )
                Self:f_costArray[ l_column + 1 ][ l_row + 1 ] := l_node
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD searchTotalPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths) CLASS PathFinder
   LOCAL jvrv, jvx := "", jvcN72374, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::search_2( l_startPathFindingNodeList:get_1( 0 ), l_endPathFindingNodeList:get_1( 0 ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72374
            IF ValType( jvcN72374 ) != "C"
                jvcN72374 := JR_Caught( jvcN72374 )
                IF JR_InstanceOf( jvcN72374, "Exception" )
                l_e := jvcN72374
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"search", l_e )
            RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()
                ELSE
                    Break( jvcN72374 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD searchTotalPathN_4(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState) CLASS PathFinder
        IF ( l_multipassState:f_step == 0 )
            l_multipassState:f_step++
        ELSEIF ( l_multipassState:f_step == 1 )
            ::searchStart_3( l_startPathFindingNodeList:get_1( 0 ), l_endPathFindingNodeList:get_1( 0 ), l_multipassState )
        ELSEIF ( l_multipassState:f_step == 2 )
            RETURN ::searchN_3( l_startPathFindingNodeList:get_1( 0 ), l_endPathFindingNodeList:get_1( 0 ), l_multipassState )
        ENDIF
        RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()

    
METHOD search_2(l_startPathFindingNode, l_endPathFindingNode) CLASS PathFinder
   LOCAL l_list, l_pathList
        l_list := ::findPath_2( l_startPathFindingNode:f_geographicMapCellPosition, l_endPathFindingNode:f_geographicMapCellPosition )
        l_pathList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_pathList:add_1( l_list )
        RETURN l_pathList

    
METHOD searchStart_3(l_startPathFindingNode, l_endPathFindingNode, l_multipassState) CLASS PathFinder
        ::findPathStart_3( l_startPathFindingNode:f_geographicMapCellPosition, l_endPathFindingNode:f_geographicMapCellPosition, l_multipassState )
    RETURN NIL

    
METHOD searchN_3(l_startPathFindingNode, l_endPathFindingNode, l_multipassState) CLASS PathFinder
   LOCAL l_list, l_pathList
        l_list := ::findPathEnd_3( l_startPathFindingNode:f_geographicMapCellPosition, l_endPathFindingNode:f_geographicMapCellPosition, l_multipassState )
        IF ( l_list == NIL )
            RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()
        ENDIF
        l_pathList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_pathList:add_1( l_list )
        l_multipassState:f_iteration := 0
        l_multipassState:f_step := 0
        RETURN l_pathList

    
METHOD findPath_2(l_start, l_target) CLASS PathFinder
   LOCAL l_discoveryCalculation, l_node, l_targetColumn, l_targetRow, l_sizeX, l_sizeY, l_column, jvforN74391, l_row, jvforN74399, l_startNode, l_geographicMapInterface, l_basicGeographicMapCellPositionFactory, l_allBinaryTiledLayer, l_targetNode, l_current, jvdoN75173, l_neighbor, l_neighborInfo, l_calculatedCost, jvforN75400, jvforN75408
        Self:f_openPriorityQueue:clear_0()
        Self:f_closedSet:clear_0()
        l_discoveryCalculation := 0
        l_node := NIL
        l_targetColumn := l_target:getColumn_0()
        l_targetRow := l_target:getRow_0()
        l_sizeX := Len( Self:f_costArray )
        l_sizeY := Len( Self:f_costArray[ 1 ] )
        l_column := 0
        jvforN74391 := .T.
        DO WHILE IIF( jvforN74391, ( jvforN74391 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < l_sizeX ) )
            l_row := 0
            jvforN74399 := .T.
            DO WHILE IIF( jvforN74399, ( jvforN74399 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_sizeY ) )
                l_discoveryCalculation := JR_I64( Self:f_mathUtil:abs_1( JR_I32( l_column - l_targetColumn ) ) + Self:f_mathUtil:abs_1( JR_I32( l_row - l_targetRow ) ) )
                l_node := Self:f_costArray[ l_column + 1 ][ l_row + 1 ]
                l_node:f_pathFindingNodeCostInfoP:f_totalCostP := 0
                l_node:f_pathFindingNodeCostInfoP:f_costToEndP := l_discoveryCalculation
            ENDDO
        ENDDO
        l_startNode := Self:f_costArray[ l_start:getColumn_0() + 1 ][ l_start:getRow_0() + 1 ]
        Self:f_openPriorityQueue:add_1( l_startNode )
        l_geographicMapInterface := Self:f_geographicMapInterface
        l_basicGeographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_targetNode := Self:f_costArray[ l_target:getColumn_0() + 1 ][ l_target:getRow_0() + 1 ]
        l_current := NIL
        jvdoN75173 := .T.
        DO WHILE jvdoN75173 .OR. ( ( ! Self:f_openPriorityQueue:isEmpty_0() ) )
            jvdoN75173 := .F.
            l_current := Self:f_openPriorityQueue:poll_0()
            Self:f_closedSet:add_1( l_current )
            IF l_current:equals_1( l_targetNode )
                RETURN ::extractPath_2( l_start, l_current )
            ENDIF
            l_neighbor := NIL
            l_neighborInfo := NIL
            l_calculatedCost := 0
            l_column := JR_I32( l_current:f_geographicMapCellPosition:getColumn_0() - 1 )
            jvforN75400 := .T.
            DO WHILE IIF( jvforN75400, ( jvforN75400 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < JR_I32( l_current:f_geographicMapCellPosition:getColumn_0() + 2 ) ) )
                l_row := JR_I32( l_current:f_geographicMapCellPosition:getRow_0() - 1 )
                jvforN75408 := .T.
                DO WHILE IIF( jvforN75408, ( jvforN75408 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < JR_I32( l_current:f_geographicMapCellPosition:getRow_0() + 2 ) ) )
                    IF ( ( ( ( ( l_column > 0 ) .AND. ( l_row > 0 ) ) .AND. ( l_column < l_allBinaryTiledLayer:getColumns_0() ) ) .AND. ( l_row < l_allBinaryTiledLayer:getRows_0() ) ) .AND. l_geographicMapInterface:isOnMap_1( l_basicGeographicMapCellPositionFactory:getAt_2( l_column, l_row ) ) )
                        l_neighbor := Self:f_costArray[ l_column + 1 ][ l_row + 1 ]
                        IF Self:f_closedSet:contains_1( l_neighbor )
                            LOOP
                        ENDIF
                        l_neighborInfo := l_neighbor:f_pathFindingNodeCostInfoP
                        l_calculatedCost := JR_I64( JR_I64( l_neighborInfo:f_costToEndP + l_neighborInfo:f_costFromStartP ) + l_current:f_pathFindingNodeCostInfoP:f_totalCostP )
                        IF ( ( l_calculatedCost < l_neighborInfo:f_totalCostP ) .OR. ( ! Self:f_openPriorityQueue:contains_1( l_neighbor ) ) )
                            l_neighborInfo:f_totalCostP := l_calculatedCost
                            l_neighbor:f_parent := l_current
                            IF ( ! Self:f_openPriorityQueue:contains_1( l_neighbor ) )
                                IF l_geographicMapInterface:isOfFourDirections_2( l_current:f_geographicMapCellPosition, l_neighbor:f_geographicMapCellPosition )
                                    Self:f_openPriorityQueue:add_1( l_neighbor )
                                ENDIF
                            ENDIF
                        ENDIF
                    ENDIF
                ENDDO
            ENDDO
        ENDDO
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD findPathStart_3(l_start, l_target, l_multipassState) CLASS PathFinder
   LOCAL l_discoveryCalculation, l_node, l_targetColumn, l_targetRow, l_sizeX, l_sizeY, l_column, jvforN76767, l_row, jvforN76775, l_startNode
        Self:f_openPriorityQueue:clear_0()
        Self:f_closedSet:clear_0()
        l_discoveryCalculation := 0
        l_node := NIL
        l_targetColumn := l_target:getColumn_0()
        l_targetRow := l_target:getRow_0()
        l_sizeX := Len( Self:f_costArray )
        l_sizeY := Len( Self:f_costArray[ 1 ] )
        l_column := 0
        jvforN76767 := .T.
        DO WHILE IIF( jvforN76767, ( jvforN76767 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < l_sizeX ) )
            l_row := 0
            jvforN76775 := .T.
            DO WHILE IIF( jvforN76775, ( jvforN76775 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_sizeY ) )
                l_discoveryCalculation := JR_I64( Self:f_mathUtil:abs_1( JR_I32( l_column - l_targetColumn ) ) + Self:f_mathUtil:abs_1( JR_I32( l_row - l_targetRow ) ) )
                l_node := Self:f_costArray[ l_column + 1 ][ l_row + 1 ]
                l_node:f_pathFindingNodeCostInfoP:f_totalCostP := 0
                l_node:f_pathFindingNodeCostInfoP:f_costToEndP := l_discoveryCalculation
            ENDDO
        ENDDO
        l_startNode := Self:f_costArray[ l_start:getColumn_0() + 1 ][ l_start:getRow_0() + 1 ]
        Self:f_openPriorityQueue:add_1( l_startNode )
        l_multipassState:f_step++
    RETURN NIL

    
METHOD findPathEnd_3(l_start, l_target, l_multipassState) CLASS PathFinder
   LOCAL l_geographicMapInterface, l_basicGeographicMapCellPositionFactory, l_allBinaryTiledLayer, l_targetNode, l_current, l_total, jvdoN77721, l_neighbor, l_neighborInfo, l_calculatedCost, l_column, jvforN77948, l_row, jvforN77956
        l_geographicMapInterface := Self:f_geographicMapInterface
        l_basicGeographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_targetNode := Self:f_costArray[ l_target:getColumn_0() + 1 ][ l_target:getRow_0() + 1 ]
        l_current := NIL
        l_total := 0
        jvdoN77721 := .T.
        DO WHILE jvdoN77721 .OR. ( ( ! Self:f_openPriorityQueue:isEmpty_0() ) )
            jvdoN77721 := .F.
            l_current := Self:f_openPriorityQueue:poll_0()
            Self:f_closedSet:add_1( l_current )
            IF l_current:equals_1( l_targetNode )
                RETURN ::extractPath_2( l_start, l_current )
            ENDIF
            l_neighbor := NIL
            l_neighborInfo := NIL
            l_calculatedCost := 0
            l_column := JR_I32( l_current:f_geographicMapCellPosition:getColumn_0() - 1 )
            jvforN77948 := .T.
            DO WHILE IIF( jvforN77948, ( jvforN77948 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < JR_I32( l_current:f_geographicMapCellPosition:getColumn_0() + 2 ) ) )
                l_row := JR_I32( l_current:f_geographicMapCellPosition:getRow_0() - 1 )
                jvforN77956 := .T.
                DO WHILE IIF( jvforN77956, ( jvforN77956 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < JR_I32( l_current:f_geographicMapCellPosition:getRow_0() + 2 ) ) )
                    IF ( ( ( ( ( l_column > 0 ) .AND. ( l_row > 0 ) ) .AND. ( l_column < l_allBinaryTiledLayer:getColumns_0() ) ) .AND. ( l_row < l_allBinaryTiledLayer:getRows_0() ) ) .AND. l_geographicMapInterface:isOnMap_1( l_basicGeographicMapCellPositionFactory:getAt_2( l_column, l_row ) ) )
                        l_neighbor := Self:f_costArray[ l_column + 1 ][ l_row + 1 ]
                        IF Self:f_closedSet:contains_1( l_neighbor )
                            LOOP
                        ENDIF
                        l_neighborInfo := l_neighbor:f_pathFindingNodeCostInfoP
                        l_calculatedCost := JR_I64( JR_I64( l_neighborInfo:f_costToEndP + l_neighborInfo:f_costFromStartP ) + l_current:f_pathFindingNodeCostInfoP:f_totalCostP )
                        IF ( ( l_calculatedCost < l_neighborInfo:f_totalCostP ) .OR. ( ! Self:f_openPriorityQueue:contains_1( l_neighbor ) ) )
                            l_neighborInfo:f_totalCostP := l_calculatedCost
                            l_neighbor:f_parent := l_current
                            IF ( ! Self:f_openPriorityQueue:contains_1( l_neighbor ) )
                                IF l_geographicMapInterface:isOfFourDirections_2( l_current:f_geographicMapCellPosition, l_neighbor:f_geographicMapCellPosition )
                                    Self:f_openPriorityQueue:add_1( l_neighbor )
                                ENDIF
                            ENDIF
                        ENDIF
                    ENDIF
                ENDDO
            ENDDO
            l_total++
            IF ( l_total > 10 )
                RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()
            ENDIF
        ENDDO
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD extractPath_2(l_start, l_current) CLASS PathFinder
   LOCAL l_path
        l_path := BasicArrayListD():jinit_BasicArrayListD_0()
        DO WHILE ( ! JR_Eq( l_current:f_parent, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            l_path:add_1( l_current:f_geographicMapCellPosition )
            l_current := l_current:f_parent
        ENDDO
        l_path:add_1( l_start )
        Self:f_basicArrayListUtil:reverse_1( l_path )
        RETURN l_path



