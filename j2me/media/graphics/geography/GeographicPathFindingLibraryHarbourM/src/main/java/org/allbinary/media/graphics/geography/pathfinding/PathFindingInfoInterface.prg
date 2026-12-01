// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingInfoInterface INHERIT JObject
   METHOD jinit_PathFindingInfoInterface_0()
   METHOD getStartPathFindingNodeList_0()
   METHOD getEndPathFindingNodeList_0()
   METHOD getPathFinder_0()
ENDCLASS

CREATE CLASS PathFindingInfoInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingInfoInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingInfoInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingInfoInterface_jstatics
   RETURN Self

METHOD jinit_PathFindingInfoInterface_0() CLASS PathFindingInfoInterface
   RETURN Self

    
METHOD getStartPathFindingNodeList_0() CLASS PathFindingInfoInterface
   Break( JR_AbstractMethod( "getStartPathFindingNodeList" ) )
   RETURN NIL

    
METHOD getEndPathFindingNodeList_0() CLASS PathFindingInfoInterface
   Break( JR_AbstractMethod( "getEndPathFindingNodeList" ) )
   RETURN NIL

    
METHOD getPathFinder_0() CLASS PathFindingInfoInterface
   Break( JR_AbstractMethod( "getPathFinder" ) )
   RETURN NIL



