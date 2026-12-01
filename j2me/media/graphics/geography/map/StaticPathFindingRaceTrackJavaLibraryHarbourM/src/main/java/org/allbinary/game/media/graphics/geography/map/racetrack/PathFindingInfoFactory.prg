// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS PathFindingInfoFactory INHERIT BasePathFindingInfoFactory
   METHOD initFields_PathFindingInfoFactory()
   METHOD jinit_PathFindingInfoFactory_0()
   METHOD getInstancePathFindingInfo_2(l_geographicMapInterface, l_graphArray)
ENDCLASS

CREATE CLASS PathFindingInfoFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PathFindingInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingInfoFactory_jstatics
    ::f_instance := PathFindingInfoFactory():jinit_PathFindingInfoFactory_0()
   RETURN Self

METHOD initFields_PathFindingInfoFactory() CLASS PathFindingInfoFactory
   PathFindingInfoFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS PathFindingInfoFactory_jstatics
        RETURN PathFindingInfoFactory_jcls():f_instance

    
METHOD jinit_PathFindingInfoFactory_0() CLASS PathFindingInfoFactory
   ::BasePathFindingInfoFactory:jinit_BasePathFindingInfoFactory_0()
   ::initFields_PathFindingInfoFactory()
   RETURN Self

    
METHOD getInstancePathFindingInfo_2(l_geographicMapInterface, l_graphArray) CLASS PathFindingInfoFactory
   LOCAL l_commonStrings, l_pathFindingInfo
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        PreLogUtil_jcls():put_3( l_commonStrings:f_START, Self, l_commonStrings:f_GET_INSTANCE )
        l_pathFindingInfo := PathFindingInfo():jinit_PathFindingInfo_3( PathFindingNodeCostInfoFactoryBase():jinit_PathFindingNodeCostInfoFactoryBase_0(), BasicArrayListS():jinit_BasicArrayListS_1( 1 ), BasicArrayListS():jinit_BasicArrayListS_1( 1 ) )
        RaceTrackRoadsGeographicMapCellH_96c38fec7f_jcls():getInstance_0():init_0()
        ::init_3( l_geographicMapInterface, l_pathFindingInfo, l_graphArray )
        RETURN l_pathFindingInfo



