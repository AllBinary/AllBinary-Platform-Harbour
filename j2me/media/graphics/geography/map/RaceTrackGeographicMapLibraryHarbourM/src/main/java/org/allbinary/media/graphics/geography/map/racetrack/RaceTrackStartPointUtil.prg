// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackStartPointUtil INHERIT JObject
   METHOD initFields_RaceTrackStartPointUtil()
   METHOD jinit_RaceTrackStartPointUtil_0()
ENDCLASS

CREATE CLASS RaceTrackStartPointUtil_jstatics
   METHOD jclinit()
   METHOD get_3(l_geographicMapInterface, l_pathFindingInfo, l_index)
ENDCLASS

FUNCTION RaceTrackStartPointUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackStartPointUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackStartPointUtil_jstatics
   RETURN Self

METHOD initFields_RaceTrackStartPointUtil() CLASS RaceTrackStartPointUtil
   RaceTrackStartPointUtil_jcls()
   RETURN Self

METHOD jinit_RaceTrackStartPointUtil_0() CLASS RaceTrackStartPointUtil
   ::JObject:jinit_JObject_0()
   ::initFields_RaceTrackStartPointUtil()
   RETURN Self

    
METHOD get_3(l_geographicMapInterface, l_pathFindingInfo, l_index) CLASS RaceTrackStartPointUtil_jstatics
   LOCAL l_list, l_startPathFindingNode, l_geographicMapCellPosition, l_point
        l_list := l_pathFindingInfo:getStartPathFindingNodeList_0()
        l_startPathFindingNode := l_list:get_1( l_index )
        l_geographicMapCellPosition := l_startPathFindingNode:f_geographicMapCellPosition
        l_point := l_geographicMapCellPosition:getPoint_0()
        RETURN PointFactory_jcls():getInstance_0():createXY_2( l_point:getX_0(), JR_I32( l_point:getY_0() + l_geographicMapInterface:getAllBinaryTiledLayer_0():getHalfCellHeight_0() ) )



