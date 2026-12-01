// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFinderGraphVisitorBase INHERIT JObject
   MESSAGE initFields_PathFinderGraphVisitorBase METHOD jm1()
   METHOD jinit_PathFinderGraphVisitorBase_0()
   METHOD visit_3(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList)
   METHOD fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList)
   METHOD isValid_1(l_graphPath)
   METHOD getInvalidReason_1(l_graphPath)
ENDCLASS

CREATE CLASS PathFinderGraphVisitorBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFinderGraphVisitorBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFinderGraphVisitorBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFinderGraphVisitorBase_jstatics
   RETURN Self

METHOD jm1() CLASS PathFinderGraphVisitorBase
   PathFinderGraphVisitorBase_jcls()
   RETURN Self

METHOD jinit_PathFinderGraphVisitorBase_0() CLASS PathFinderGraphVisitorBase
   ::JObject:jinit_JObject_0()
   ::initFields_PathFinderGraphVisitorBase()
   RETURN Self

    
METHOD visit_3(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList) CLASS PathFinderGraphVisitorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList) CLASS PathFinderGraphVisitorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isValid_1(l_graphPath) CLASS PathFinderGraphVisitorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getInvalidReason_1(l_graphPath) CLASS PathFinderGraphVisitorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



