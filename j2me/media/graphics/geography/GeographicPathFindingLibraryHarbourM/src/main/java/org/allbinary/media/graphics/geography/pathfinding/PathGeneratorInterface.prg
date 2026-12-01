// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathGeneratorInterface INHERIT JObject
   METHOD jinit_PathGeneratorInterface_0()
   METHOD createList_4(l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths)
ENDCLASS

CREATE CLASS PathGeneratorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathGeneratorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathGeneratorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathGeneratorInterface_jstatics
   RETURN Self

METHOD jinit_PathGeneratorInterface_0() CLASS PathGeneratorInterface
   RETURN Self

    
METHOD createList_4(l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths) CLASS PathGeneratorInterface
   Break( JR_AbstractMethod( "createList" ) )
   RETURN NIL



