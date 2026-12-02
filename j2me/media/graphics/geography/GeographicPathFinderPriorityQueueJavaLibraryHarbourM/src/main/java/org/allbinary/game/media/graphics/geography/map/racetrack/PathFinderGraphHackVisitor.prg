// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS PathFinderGraphHackVisitor INHERIT BasePathFinderGraphVisitor
   MESSAGE initFields_PathFinderGraphHackVisitor METHOD jm1()
   METHOD jinit_PathFinderGraphHackVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight)
   MESSAGE visit_3_Any_BasicArrayList_BasicArrayList METHOD jm2(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList)
   METHOD fixStart_2(l_graph, l_startPathFindingNodeList)
   METHOD fixEnd_2(l_graph, l_endPathFindingNodeList)
   METHOD fixOverPassEdges_1(l_graph)
   METHOD fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList)
   METHOD removeOverPassEdges_1(l_pathList)
   METHOD isValid_1_Any(l_graphPath)
   MESSAGE visit_3_SimpleWeightedGraph_Basi_1b5fef67c0 METHOD jm3(a1, a2, a3)
   METHOD visit_3(a1, a2, a3)
   METHOD isValid_1_GraphPath(a1)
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
    RETURN NIL

    
METHOD fixEnd_2(l_graph, l_endPathFindingNodeList) CLASS PathFinderGraphHackVisitor
    RETURN NIL

    
METHOD fixOverPassEdges_1(l_graph) CLASS PathFinderGraphHackVisitor
    RETURN NIL

    
METHOD fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList) CLASS PathFinderGraphHackVisitor
    RETURN NIL

    
METHOD removeOverPassEdges_1(l_pathList) CLASS PathFinderGraphHackVisitor
    RETURN NIL

    
METHOD isValid_1_Any(l_graphPath) CLASS PathFinderGraphHackVisitor
        RETURN .F.


METHOD jm3(a1, a2, a3) CLASS PathFinderGraphHackVisitor
    RETURN __objSendMsg( ::BasePathFinderGraphVisitor, "visit_3_SimpleWeightedGraph_Basi_1b5fef67c0", a1, a2, a3 )

METHOD visit_3(a1, a2, a3) CLASS PathFinderGraphHackVisitor
    IF JR_IsA(a1, "SimpleWeightedGraph") .AND. JR_IsA(a2, "BasicArrayList") .AND. JR_IsA(a3, "BasicArrayList")
        RETURN ::visit_3_SimpleWeightedGraph_Basi_1b5fef67c0(a1, a2, a3)
    ENDIF
    IF JR_IsA(a2, "BasicArrayList") .AND. JR_IsA(a3, "BasicArrayList")
        RETURN ::visit_3_Any_BasicArrayList_BasicArrayList(a1, a2, a3)
    ENDIF
    RETURN ::visit_3_SimpleWeightedGraph_Basi_1b5fef67c0(a1, a2, a3)

METHOD isValid_1_GraphPath(a1) CLASS PathFinderGraphHackVisitor
    RETURN __objSendMsg( ::BasePathFinderGraphVisitor, "isValid_1_GraphPath", a1 )

METHOD isValid_1(a1) CLASS PathFinderGraphHackVisitor
    IF JR_IsA(a1, "GraphPath")
        RETURN ::isValid_1_GraphPath(a1)
    ENDIF
    RETURN ::isValid_1_Any(a1)


