// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointRunnableSelectedLogHelper INHERIT WaypointRunnableLogHelper
   VAR f_logUtil
   VAR f_commonStrings
   MESSAGE initFields_WaypointRunnableSelectedLogHelper METHOD jm1()
   MESSAGE jinit_WaypointRunnableSelectedLogHelper_0 METHOD jm2()
   METHOD start_1(l_pathFindingLayerInterface)
   METHOD end_1(l_pathFindingLayerInterface)
ENDCLASS

CREATE CLASS WaypointRunnableSelectedLogHelper_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WaypointRunnableSelectedLogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointRunnableSelectedLogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointRunnableSelectedLogHelper_jstatics
    ::f_instanceC := WaypointRunnableSelectedLogHelper():jinit_WaypointRunnableSelectedLogHelper_0()
   RETURN Self

METHOD jm1() CLASS WaypointRunnableSelectedLogHelper
   WaypointRunnableSelectedLogHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS WaypointRunnableSelectedLogHelper
   ::WaypointRunnableLogHelper:jinit_WaypointRunnableLogHelper_0()
   ::initFields_WaypointRunnableSelectedLogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS WaypointRunnableSelectedLogHelper_jstatics
        RETURN WaypointRunnableSelectedLogHelper_jcls():f_instanceC

    
METHOD start_1(l_pathFindingLayerInterface) CLASS WaypointRunnableSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( Self:f_commonStrings:f_START_RUNNABLE ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL

    
METHOD end_1(l_pathFindingLayerInterface) CLASS WaypointRunnableSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( Self:f_commonStrings:f_END_RUNNABLE ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL



