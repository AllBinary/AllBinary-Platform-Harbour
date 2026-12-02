// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS BasePathFinderGraphVisitor INHERIT PathFinderGraphVisitorBase
   VAR f_geographicMapInterface
   VAR f_edgeMinimum INIT 0
   VAR f_minPathWeight INIT 0
   VAR f_maxPathWeight INIT 0
   MESSAGE initFields_BasePathFinderGraphVisitor METHOD jm1()
   METHOD jinit_BasePathFinderGraphVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight)
   MESSAGE visit_3_SimpleWeightedGraph_Basi_1b5fef67c0 METHOD jm2(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList)
   METHOD fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList)
   METHOD isValid_1_GraphPath(l_graphPath)
   METHOD getInvalidReason_1_GraphPath(l_graphPath)
   MESSAGE visit_3_Any_BasicArrayList_BasicArrayList METHOD jm3(a1, a2, a3)
   METHOD visit_3(a1, a2, a3)
   METHOD isValid_1_Any(a1)
   METHOD isValid_1(a1)
   METHOD getInvalidReason_1_Any(a1)
   METHOD getInvalidReason_1(a1)
ENDCLASS

CREATE CLASS BasePathFinderGraphVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasePathFinderGraphVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasePathFinderGraphVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasePathFinderGraphVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS BasePathFinderGraphVisitor
   BasePathFinderGraphVisitor_jcls()
   RETURN Self

    
METHOD jinit_BasePathFinderGraphVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight) CLASS BasePathFinderGraphVisitor
   ::PathFinderGraphVisitorBase:jinit_PathFinderGraphVisitorBase_0()
   ::initFields_BasePathFinderGraphVisitor()
        Self:f_geographicMapInterface := l_geographicMapInterface
        Self:f_edgeMinimum := l_edgeMinimum
        Self:f_minPathWeight := l_minPathWeight
        Self:f_maxPathWeight := l_maxPathWeight
   RETURN Self

    
METHOD jm2(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList) CLASS BasePathFinderGraphVisitor
    RETURN NIL

    
METHOD fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList) CLASS BasePathFinderGraphVisitor
   LOCAL l_index, jvforN69104, l_startPathFindingNode
        l_index := JR_I32( l_startPathFindingNodeList:size_0() - 1 )
        jvforN69104 := .T.
        DO WHILE IIF( jvforN69104, ( jvforN69104 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_startPathFindingNode := l_startPathFindingNodeList:get_1( l_index )
            l_pathList:remove_1( l_startPathFindingNode:f_geographicMapCellPosition )
            l_pathList:addAt_2( 0, l_startPathFindingNode:f_geographicMapCellPosition )
        ENDDO
    RETURN NIL

    
METHOD isValid_1_GraphPath(l_graphPath) CLASS BasePathFinderGraphVisitor
        IF ( ( ( l_graphPath:getEdgeList_0():size_0() > Self:f_edgeMinimum ) .AND. ( l_graphPath:getWeight_0() < Self:f_maxPathWeight ) ) .AND. ( l_graphPath:getWeight_0() > Self:f_minPathWeight ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getInvalidReason_1_GraphPath(l_graphPath) CLASS BasePathFinderGraphVisitor
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        IF ( l_graphPath:getEdgeList_0():size_0() < Self:f_edgeMinimum )
            l_stringBuffer:append_1( ( e"Ignoring Small: " + JR_Str( l_graphPath:getEdgeList_0():size_0() ) ) )
        ENDIF
        IF ( l_graphPath:getWeight_0() <= Self:f_minPathWeight )
            l_stringBuffer:append_1( ( e" Low Weighted Path: " + JR_Str( l_graphPath:getWeight_0() ) ) )
        ENDIF
        IF ( l_graphPath:getWeight_0() >= Self:f_maxPathWeight )
            l_stringBuffer:append_1( ( e" To High Weighted Path: " + JR_Str( l_graphPath:getWeight_0() ) ) )
        ENDIF
        RETURN l_stringBuffer:toString_0()


METHOD jm3(a1, a2, a3) CLASS BasePathFinderGraphVisitor
    RETURN __objSendMsg( ::PathFinderGraphVisitorBase, "visit_3_Any_BasicArrayList_BasicArrayList", a1, a2, a3 )

METHOD visit_3(a1, a2, a3) CLASS BasePathFinderGraphVisitor
    IF JR_IsA(a1, "SimpleWeightedGraph") .AND. JR_IsA(a2, "BasicArrayList") .AND. JR_IsA(a3, "BasicArrayList")
        RETURN ::visit_3_SimpleWeightedGraph_Basi_1b5fef67c0(a1, a2, a3)
    ENDIF
    IF JR_IsA(a2, "BasicArrayList") .AND. JR_IsA(a3, "BasicArrayList")
        RETURN ::visit_3_Any_BasicArrayList_BasicArrayList(a1, a2, a3)
    ENDIF
    RETURN ::visit_3_SimpleWeightedGraph_Basi_1b5fef67c0(a1, a2, a3)

METHOD isValid_1_Any(a1) CLASS BasePathFinderGraphVisitor
    RETURN __objSendMsg( ::PathFinderGraphVisitorBase, "isValid_1_Any", a1 )

METHOD isValid_1(a1) CLASS BasePathFinderGraphVisitor
    IF JR_IsA(a1, "GraphPath")
        RETURN ::isValid_1_GraphPath(a1)
    ENDIF
    RETURN ::isValid_1_Any(a1)

METHOD getInvalidReason_1_Any(a1) CLASS BasePathFinderGraphVisitor
    RETURN __objSendMsg( ::PathFinderGraphVisitorBase, "getInvalidReason_1_Any", a1 )

METHOD getInvalidReason_1(a1) CLASS BasePathFinderGraphVisitor
    IF JR_IsA(a1, "GraphPath")
        RETURN ::getInvalidReason_1_GraphPath(a1)
    ENDIF
    RETURN ::getInvalidReason_1_Any(a1)


