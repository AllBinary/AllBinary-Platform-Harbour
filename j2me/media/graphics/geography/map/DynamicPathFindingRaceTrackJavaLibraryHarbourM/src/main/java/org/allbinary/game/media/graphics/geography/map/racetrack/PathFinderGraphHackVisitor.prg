// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS PathFinderGraphHackVisitor INHERIT BasePathFinderGraphVisitor
   VAR f_logUtil
   MESSAGE initFields_PathFinderGraphHackVisitor METHOD jm1()
   METHOD jinit_PathFinderGraphHackVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight)
   MESSAGE visit_3_SimpleWeightedGraph_Basi_1b5fef67c0 METHOD jm2(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList)
   METHOD fixStart_2(l_graph, l_startPathFindingNodeList)
   METHOD fixEnd_2(l_graph, l_endPathFindingNodeList)
   METHOD fixOverPassEdges_1(l_graph)
   METHOD fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList)
   METHOD removeOverPassEdges_1(l_pathList)
   METHOD isValid_1_GraphPath(l_graphPath)
   MESSAGE visit_3_Any_BasicArrayList_BasicArrayList METHOD jm3(a1, a2, a3)
   METHOD visit_3(a1, a2, a3)
   METHOD isValid_1_Any(a1)
   METHOD isValid_1(a1)
ENDCLASS

CREATE CLASS PathFinderGraphHackVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFinderGraphHackVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFinderGraphHackVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFinderGraphHackVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS PathFinderGraphHackVisitor
   PathFinderGraphHackVisitor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PathFinderGraphHackVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight) CLASS PathFinderGraphHackVisitor
        ::BasePathFinderGraphVisitor:jinit_BasePathFinderGraphVisitor_4( l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight )
        ::initFields_PathFinderGraphHackVisitor()
   RETURN Self

    
METHOD jm2(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList) CLASS PathFinderGraphHackVisitor
        ::fixStart_2( l_graph, l_startPathFindingNodeList )
        ::fixEnd_2( l_graph, l_endPathFindingNodeList )
        ::fixOverPassEdges_1( l_graph )
    RETURN NIL

    
METHOD fixStart_2(l_graph, l_startPathFindingNodeList) CLASS PathFinderGraphHackVisitor
   LOCAL l_geographicMapCellPositionFactory, l_tiledLayer, l_index, jvforN71739, l_startPathFindingNode, l_geographicMapCellPosition, l_column, l_row, l_nextRow, l_geographicMapCellPositionNeighbor
        l_geographicMapCellPositionFactory := Self:f_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_tiledLayer := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_index := JR_I32( l_startPathFindingNodeList:size_0() - 1 )
        jvforN71739 := .T.
        DO WHILE IIF( jvforN71739, ( jvforN71739 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_startPathFindingNode := l_startPathFindingNodeList:get_1( l_index )
            l_geographicMapCellPosition := l_startPathFindingNode:f_geographicMapCellPosition
            l_column := l_geographicMapCellPosition:getColumn_0()
            l_row := l_geographicMapCellPosition:getRow_0()
            l_nextRow := JR_I32( l_row + 1 )
            IF l_tiledLayer:isOnTileLayer_2( l_column, l_nextRow )
                l_geographicMapCellPositionNeighbor := l_geographicMapCellPositionFactory:getAt_2( l_column, l_nextRow )
                l_graph:removeEdge_2( l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD fixEnd_2(l_graph, l_endPathFindingNodeList) CLASS PathFinderGraphHackVisitor
   LOCAL l_geographicMapCellPositionFactory, l_tiledLayer, l_index, jvforN72397, l_endPathFindingNode, l_geographicMapCellPosition, l_column, l_row, l_nextRow, l_geographicMapCellPositionNeighbor
        l_geographicMapCellPositionFactory := Self:f_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_tiledLayer := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_index := JR_I32( l_endPathFindingNodeList:size_0() - 1 )
        jvforN72397 := .T.
        DO WHILE IIF( jvforN72397, ( jvforN72397 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_endPathFindingNode := l_endPathFindingNodeList:get_1( l_index )
            l_geographicMapCellPosition := l_endPathFindingNode:f_geographicMapCellPosition
            l_graph:addVertex_1( l_geographicMapCellPosition )
            l_column := l_geographicMapCellPosition:getColumn_0()
            l_row := l_geographicMapCellPosition:getRow_0()
            l_nextRow := JR_I32( l_row + 1 )
            IF l_tiledLayer:isOnTileLayer_2( l_column, l_nextRow )
                l_geographicMapCellPositionNeighbor := l_geographicMapCellPositionFactory:getAt_2( l_column, l_nextRow )
                l_graph:addEdge_2( l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD fixOverPassEdges_1(l_graph) CLASS PathFinderGraphHackVisitor
   LOCAL l_geographicMapCellPositionFactory, l_raceTrackGeographicMap, l_CellPositionArray, l_index, jvforN73146, l_overPassGeographicMapCellPosition, l_underPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition
        l_geographicMapCellPositionFactory := Self:f_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_raceTrackGeographicMap := Self:f_geographicMapInterface
        l_CellPositionArray := l_raceTrackGeographicMap:getRaceTrackData_0():getOverPassGeographicMapCellPositionArray_0()
        l_index := JR_I32( Len( l_CellPositionArray ) - 1 )
        jvforN73146 := .T.
        DO WHILE IIF( jvforN73146, ( jvforN73146 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_overPassGeographicMapCellPosition := l_CellPositionArray[ l_index + 1 ]
            Self:f_logUtil:putF_3( ( ( ( e"Fixing Over Pass: " + JR_Str( l_overPassGeographicMapCellPosition:getColumn_0() ) ) + e", " ) + JR_Str( l_overPassGeographicMapCellPosition:getRow_0() ) ), Self, e"fixOverPassEdges" )
            l_underPassGeographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( l_overPassGeographicMapCellPosition:getColumn_0(), l_overPassGeographicMapCellPosition:getRow_0() )
            l_rightUnderPassGeographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( JR_I32( l_overPassGeographicMapCellPosition:getColumn_0() + 1 ), l_overPassGeographicMapCellPosition:getRow_0() )
            l_leftUnderPassGeographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( JR_I32( l_overPassGeographicMapCellPosition:getColumn_0() - 1 ), l_overPassGeographicMapCellPosition:getRow_0() )
            l_graph:removeEdge_2( l_underPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition )
            l_graph:removeEdge_2( l_underPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition )
            l_graph:addVertex_1( l_overPassGeographicMapCellPosition )
            l_graph:addEdge_2( l_overPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition )
            l_graph:addEdge_2( l_overPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition )
        ENDDO
    RETURN NIL

    
METHOD fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList) CLASS PathFinderGraphHackVisitor
   LOCAL l_index, jvforN73891, l_endPathFindingNode, l_startPathFindingNode
        l_index := JR_I32( l_startPathFindingNodeList:size_0() - 1 )
        jvforN73891 := .T.
        DO WHILE IIF( jvforN73891, ( jvforN73891 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_endPathFindingNode := l_endPathFindingNodeList:get_1( l_index )
            l_startPathFindingNode := l_startPathFindingNodeList:get_1( l_index )
            IF BasicGeographicMapUtil_jcls():getInstance_0():isSameCellPosition_2( l_startPathFindingNode:f_geographicMapCellPosition, l_endPathFindingNode:f_geographicMapCellPosition )
                IF l_pathList:remove_1( l_endPathFindingNode:f_geographicMapCellPosition )
                    l_pathList:remove_1( l_startPathFindingNode:f_geographicMapCellPosition )
                    l_pathList:addAt_2( 0, l_startPathFindingNode:f_geographicMapCellPosition )
                ENDIF
            ENDIF
        ENDDO
        ::removeOverPassEdges_1( l_pathList )
    RETURN NIL

    
METHOD removeOverPassEdges_1(l_pathList) CLASS PathFinderGraphHackVisitor
   LOCAL l_geographicMapCellPositionFactory, l_raceTrackGeographicMap, l_CellPositionArray, l_index, jvforN74593, l_overPassGeographicMapCellPosition, l_underPassGeographicMapCellPosition, l_indexOf
        l_geographicMapCellPositionFactory := Self:f_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_raceTrackGeographicMap := Self:f_geographicMapInterface
        l_CellPositionArray := l_raceTrackGeographicMap:getRaceTrackData_0():getOverPassGeographicMapCellPositionArray_0()
        l_index := JR_I32( Len( l_CellPositionArray ) - 1 )
        jvforN74593 := .T.
        DO WHILE IIF( jvforN74593, ( jvforN74593 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_overPassGeographicMapCellPosition := l_CellPositionArray[ l_index + 1 ]
            l_underPassGeographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( l_overPassGeographicMapCellPosition:getColumn_0(), l_overPassGeographicMapCellPosition:getRow_0() )
            l_indexOf := l_pathList:indexOf_1( l_overPassGeographicMapCellPosition )
            IF ( l_indexOf != JR_I32( - ( 1 ) ) )
                l_pathList:set_2( l_indexOf, l_underPassGeographicMapCellPosition )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD isValid_1_GraphPath(l_graphPath) CLASS PathFinderGraphHackVisitor
        IF ( ( ( l_graphPath:getEdgeList_0():size_0() > ::f_edgeMinimum ) .AND. ( l_graphPath:getWeight_0() < ::f_maxPathWeight ) ) .AND. ( l_graphPath:getWeight_0() > ::f_minPathWeight ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL


METHOD jm3(a1, a2, a3) CLASS PathFinderGraphHackVisitor
    RETURN __objSendMsg( ::BasePathFinderGraphVisitor, "visit_3_Any_BasicArrayList_BasicArrayList", a1, a2, a3 )

METHOD visit_3(a1, a2, a3) CLASS PathFinderGraphHackVisitor
    IF JR_IsA(a1, "SimpleWeightedGraph") .AND. JR_IsA(a2, "BasicArrayList") .AND. JR_IsA(a3, "BasicArrayList")
        RETURN ::visit_3_SimpleWeightedGraph_Basi_1b5fef67c0(a1, a2, a3)
    ENDIF
    IF JR_IsA(a2, "BasicArrayList") .AND. JR_IsA(a3, "BasicArrayList")
        RETURN ::visit_3_Any_BasicArrayList_BasicArrayList(a1, a2, a3)
    ENDIF
    RETURN ::visit_3_SimpleWeightedGraph_Basi_1b5fef67c0(a1, a2, a3)

METHOD isValid_1_Any(a1) CLASS PathFinderGraphHackVisitor
    RETURN __objSendMsg( ::BasePathFinderGraphVisitor, "isValid_1_Any", a1 )

METHOD isValid_1(a1) CLASS PathFinderGraphHackVisitor
    IF JR_IsA(a1, "GraphPath")
        RETURN ::isValid_1_GraphPath(a1)
    ENDIF
    RETURN ::isValid_1_Any(a1)


