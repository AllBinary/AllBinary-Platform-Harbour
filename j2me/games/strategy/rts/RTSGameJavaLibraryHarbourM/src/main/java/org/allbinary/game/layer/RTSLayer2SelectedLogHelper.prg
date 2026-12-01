// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayer2SelectedLogHelper INHERIT RTSLayer2LogHelper
   VAR f_logUtil
   VAR f_TRACK_TO_FIRE_OR_MOVE
   VAR f_BUILDING_CHASE
   MESSAGE initFields_RTSLayer2SelectedLogHelper METHOD jm1()
   METHOD jinit_RTSLayer2SelectedLogHelper_0()
   METHOD steeringUp_1(l_pathFindingLayerInterface)
   METHOD steeringFireOrStop_1(l_pathFindingLayerInterface)
   METHOD buildingAbove_1(l_pathFindingLayerInterface)
   METHOD buildingChaseLeft_2(l_pathFindingLayerInterface, l_angle)
   METHOD buildingChaseRight_2(l_pathFindingLayerInterface, l_angle)
   METHOD buildingDown_1(l_pathFindingLayerInterface)
   METHOD buildingChaseDown_2(l_pathFindingLayerInterface, l_angle)
   METHOD buildingChaseUp_2(l_pathFindingLayerInterface, l_angle)
   METHOD buildingLeft_1(l_pathFindingLayerInterface)
   METHOD buildingRight_1(l_pathFindingLayerInterface)
ENDCLASS

CREATE CLASS RTSLayer2SelectedLogHelper_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RTSLayer2SelectedLogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayer2SelectedLogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayer2SelectedLogHelper_jstatics
    ::f_instanceC := RTSLayer2SelectedLogHelper():jinit_RTSLayer2SelectedLogHelper_0()
   RETURN Self

METHOD jm1() CLASS RTSLayer2SelectedLogHelper
   RTSLayer2SelectedLogHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_TRACK_TO_FIRE_OR_MOVE := e"trackTo:fireOrMove"
    ::f_BUILDING_CHASE := e"buildingChase"
   RETURN Self

METHOD jinit_RTSLayer2SelectedLogHelper_0() CLASS RTSLayer2SelectedLogHelper
   ::RTSLayer2LogHelper:jinit_RTSLayer2LogHelper_0()
   ::initFields_RTSLayer2SelectedLogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS RTSLayer2SelectedLogHelper_jstatics
        RETURN RTSLayer2SelectedLogHelper_jcls():f_instanceC

    
METHOD steeringUp_1(l_pathFindingLayerInterface) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" steering - Up" ):toString_0(), Self, Self:f_TRACK_TO_FIRE_OR_MOVE )
    RETURN NIL

    
METHOD steeringFireOrStop_1(l_pathFindingLayerInterface) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" steering - Fire/All Stop" ):toString_0(), Self, Self:f_TRACK_TO_FIRE_OR_MOVE )
    RETURN NIL

    
METHOD buildingAbove_1(l_pathFindingLayerInterface) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" Building Above" ):toString_0(), Self, Self:f_BUILDING_CHASE )
    RETURN NIL

    
METHOD buildingChaseLeft_2(l_pathFindingLayerInterface, l_angle) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" steering - Going Left: " ):appendint_1( l_angle ):toString_0(), Self, Self:f_BUILDING_CHASE )
    RETURN NIL

    
METHOD buildingChaseRight_2(l_pathFindingLayerInterface, l_angle) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" steering - Going Right: " ):appendint_1( l_angle ):toString_0(), Self, Self:f_BUILDING_CHASE )
    RETURN NIL

    
METHOD buildingDown_1(l_pathFindingLayerInterface) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" Building Below" ):toString_0(), Self, Self:f_BUILDING_CHASE )
    RETURN NIL

    
METHOD buildingChaseDown_2(l_pathFindingLayerInterface, l_angle) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" steering - Going Down: " ):appendint_1( l_angle ):toString_0(), Self, Self:f_BUILDING_CHASE )
    RETURN NIL

    
METHOD buildingChaseUp_2(l_pathFindingLayerInterface, l_angle) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" steering - Going Up: " ):appendint_1( l_angle ):toString_0(), Self, Self:f_BUILDING_CHASE )
    RETURN NIL

    
METHOD buildingLeft_1(l_pathFindingLayerInterface) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" Building Left" ):toString_0(), Self, Self:f_BUILDING_CHASE )
    RETURN NIL

    
METHOD buildingRight_1(l_pathFindingLayerInterface) CLASS RTSLayer2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_pathFindingLayerInterface:getName_0() ):append_1( e" Building Right" ):toString_0(), Self, Self:f_BUILDING_CHASE )
    RETURN NIL



