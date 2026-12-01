// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayer2LogHelper INHERIT JObject
   METHOD initFields_RTSLayer2LogHelper()
   METHOD jinit_RTSLayer2LogHelper_0()
   METHOD steeringUp_1(l_pathFindingLayerInterface)
   METHOD steeringFireOrStop_1(l_pathFindingLayerInterface)
   METHOD buildingAbove_1(l_pathFindingLayerInterface)
   METHOD buildingChaseLeft_2(l_pathFindingLayerInterface, l_angle)
   METHOD buildingChaseRight_2(l_pathFindingLayerInterface, l_angle)
   METHOD buildingDown_1(l_pathFindingLayerInterface)
   METHOD buildingChaseDown_2(l_pathFindingLayerInterface, l_angle)
   METHOD buildingChaseUp_2(l_pathFindingLayerInterface, l_angle)
   METHOD buildingLeft_0()
   METHOD buildingRight_0()
ENDCLASS

CREATE CLASS RTSLayer2LogHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RTSLayer2LogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayer2LogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayer2LogHelper_jstatics
    ::f_instance := RTSLayer2LogHelper():jinit_RTSLayer2LogHelper_0()
   RETURN Self

METHOD initFields_RTSLayer2LogHelper() CLASS RTSLayer2LogHelper
   RTSLayer2LogHelper_jcls()
   RETURN Self

METHOD jinit_RTSLayer2LogHelper_0() CLASS RTSLayer2LogHelper
   ::JObject:jinit_JObject_0()
   ::initFields_RTSLayer2LogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS RTSLayer2LogHelper_jstatics
        RETURN RTSLayer2LogHelper_jcls():f_instance

    
METHOD steeringUp_1(l_pathFindingLayerInterface) CLASS RTSLayer2LogHelper
    RETURN NIL

    
METHOD steeringFireOrStop_1(l_pathFindingLayerInterface) CLASS RTSLayer2LogHelper
    RETURN NIL

    
METHOD buildingAbove_1(l_pathFindingLayerInterface) CLASS RTSLayer2LogHelper
    RETURN NIL

    
METHOD buildingChaseLeft_2(l_pathFindingLayerInterface, l_angle) CLASS RTSLayer2LogHelper
    RETURN NIL

    
METHOD buildingChaseRight_2(l_pathFindingLayerInterface, l_angle) CLASS RTSLayer2LogHelper
    RETURN NIL

    
METHOD buildingDown_1(l_pathFindingLayerInterface) CLASS RTSLayer2LogHelper
    RETURN NIL

    
METHOD buildingChaseDown_2(l_pathFindingLayerInterface, l_angle) CLASS RTSLayer2LogHelper
    RETURN NIL

    
METHOD buildingChaseUp_2(l_pathFindingLayerInterface, l_angle) CLASS RTSLayer2LogHelper
    RETURN NIL

    
METHOD buildingLeft_0() CLASS RTSLayer2LogHelper
    RETURN NIL

    
METHOD buildingRight_0() CLASS RTSLayer2LogHelper
    RETURN NIL



