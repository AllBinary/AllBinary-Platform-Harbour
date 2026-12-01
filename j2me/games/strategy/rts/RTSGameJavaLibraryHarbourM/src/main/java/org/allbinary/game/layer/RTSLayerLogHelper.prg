// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayerLogHelper INHERIT JObject
   METHOD initFields_RTSLayerLogHelper()
   METHOD jinit_RTSLayerLogHelper_0()
   METHOD setClosestGeographicMapCellHistory_2(l_associatedAdvancedRTSGameLayer, l_pathsList)
   METHOD trackTo_5(l_associatedAdvancedRTSGameLayer, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason)
   METHOD turnTo_8(l_associatedAdvancedRTSGameLayer, l_dx, l_dy, l_angleInfo, l_angle, l_movementAngle, l_evading, l_targetAngle)
   METHOD doneMoving_1(l_associatedAdvancedRTSGameLayer)
   METHOD closeEnough_1(l_associatedAdvancedRTSGameLayer)
   METHOD movingLeft_1(l_associatedAdvancedRTSGameLayer)
   METHOD movingRight_1(l_associatedAdvancedRTSGameLayer)
   METHOD movingUp_1(l_associatedAdvancedRTSGameLayer)
   METHOD movingDown_1(l_associatedAdvancedRTSGameLayer)
   METHOD currentMoveEnded_1(l_associatedAdvancedRTSGameLayer)
   METHOD evade_1(l_associatedAdvancedRTSGameLayer)
   METHOD rotateLeft_1(l_associatedAdvancedRTSGameLayer)
   METHOD rotateRight_1(l_associatedAdvancedRTSGameLayer)
   METHOD handle_2(l_associatedAdvancedRTSGameLayer, l_movementAngle)
   METHOD noRotation_1(l_associatedAdvancedRTSGameLayer)
   METHOD notOnPath_4(l_associatedAdvancedRTSGameLayer, l_geographicMapCellHistory, l_currentGeographicMapCellPosition, l_pathList)
ENDCLASS

CREATE CLASS RTSLayerLogHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RTSLayerLogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerLogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerLogHelper_jstatics
    ::f_instance := RTSLayerLogHelper():jinit_RTSLayerLogHelper_0()
   RETURN Self

METHOD initFields_RTSLayerLogHelper() CLASS RTSLayerLogHelper
   RTSLayerLogHelper_jcls()
   RETURN Self

METHOD jinit_RTSLayerLogHelper_0() CLASS RTSLayerLogHelper
   ::JObject:jinit_JObject_0()
   ::initFields_RTSLayerLogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS RTSLayerLogHelper_jstatics
        RETURN RTSLayerLogHelper_jcls():f_instance

    
METHOD setClosestGeographicMapCellHistory_2(l_associatedAdvancedRTSGameLayer, l_pathsList) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD trackTo_5(l_associatedAdvancedRTSGameLayer, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD turnTo_8(l_associatedAdvancedRTSGameLayer, l_dx, l_dy, l_angleInfo, l_angle, l_movementAngle, l_evading, l_targetAngle) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD doneMoving_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD closeEnough_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD movingLeft_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD movingRight_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD movingUp_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD movingDown_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD currentMoveEnded_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD evade_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD rotateLeft_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD rotateRight_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD handle_2(l_associatedAdvancedRTSGameLayer, l_movementAngle) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD noRotation_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerLogHelper
    RETURN NIL

    
METHOD notOnPath_4(l_associatedAdvancedRTSGameLayer, l_geographicMapCellHistory, l_currentGeographicMapCellPosition, l_pathList) CLASS RTSLayerLogHelper
    RETURN NIL



