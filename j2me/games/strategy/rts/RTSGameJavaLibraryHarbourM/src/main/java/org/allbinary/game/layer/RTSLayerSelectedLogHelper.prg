// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayerSelectedLogHelper INHERIT RTSLayerLogHelper
   VAR f_logUtil
   VAR f_commonSeps
   VAR f_positionStrings
   VAR f_TRACKTO_TURNTO
   METHOD initFields_RTSLayerSelectedLogHelper()
   METHOD jinit_RTSLayerSelectedLogHelper_0()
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

CREATE CLASS RTSLayerSelectedLogHelper_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RTSLayerSelectedLogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerSelectedLogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerSelectedLogHelper_jstatics
    ::f_instanceC := RTSLayerSelectedLogHelper():jinit_RTSLayerSelectedLogHelper_0()
   RETURN Self

METHOD initFields_RTSLayerSelectedLogHelper() CLASS RTSLayerSelectedLogHelper
   RTSLayerSelectedLogHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_positionStrings := PositionStrings_jcls():getInstance_0()
    ::f_TRACKTO_TURNTO := e"trackTo:turnTo"
   RETURN Self

METHOD jinit_RTSLayerSelectedLogHelper_0() CLASS RTSLayerSelectedLogHelper
   ::RTSLayerLogHelper:jinit_RTSLayerLogHelper_0()
   ::initFields_RTSLayerSelectedLogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS RTSLayerSelectedLogHelper_jstatics
        RETURN RTSLayerSelectedLogHelper_jcls():f_instanceC

    
METHOD setClosestGeographicMapCellHistory_2(l_associatedAdvancedRTSGameLayer, l_pathsList) CLASS RTSLayerSelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_START )
        l_stringBuffer:appendint_1( l_pathsList:size_0() )
        l_stringBuffer:append_1( e" -> " )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_pathsList ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: setClosestGeographicMapCellHistory" )
    RETURN NIL

    
METHOD trackTo_5(l_associatedAdvancedRTSGameLayer, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason) CLASS RTSLayerSelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_nextUnvisitedPathGeographicMapCellPosition ) )
        l_stringBuffer:append_1( Self:f_positionStrings:f_DX_LABEL )
        l_stringBuffer:appendint_1( l_dx )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_positionStrings:f_DY_LABEL )
        l_stringBuffer:appendint_1( l_dy )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_reason )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: trackTo" )
    RETURN NIL

    
METHOD turnTo_8(l_associatedAdvancedRTSGameLayer, l_dx, l_dy, l_angleInfo, l_angle, l_movementAngle, l_evading, l_targetAngle) CLASS RTSLayerSelectedLogHelper
   LOCAL l_stringBuffer, l_angleIncrement
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" steering - " )
        l_stringBuffer:append_1( Self:f_positionStrings:f_DX_LABEL )
        l_stringBuffer:appendint_1( l_dx )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_positionStrings:f_DY_LABEL )
        l_stringBuffer:appendint_1( l_dy )
        l_stringBuffer:append_1( e" angle: " )
        l_stringBuffer:appendint_1( l_angle )
        l_stringBuffer:append_1( e" movementAngle: " )
        l_stringBuffer:append_1( l_movementAngle:f_name )
        l_stringBuffer:append_1( Self:f_commonSeps:f_FORWARD_SLASH )
        l_stringBuffer:appendshort_1( l_movementAngle:getValue_0() )
        IF ( l_angleInfo != NIL )
            l_angleIncrement := l_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0()
            l_stringBuffer:append_1( e" angleIncrement: " )
            l_stringBuffer:appendshort_1( l_angleIncrement )
        ENDIF
        l_stringBuffer:append_1( e" Evading: " )
        l_stringBuffer:appendboolean_1( l_evading )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD doneMoving_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - done moving 0,0" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD closeEnough_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - close enough" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD movingLeft_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - allow movingLeft" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD movingRight_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - allow movingRight" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD movingUp_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - allow movingUp" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD movingDown_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - allow movingDown" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD currentMoveEnded_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - correct angle, but movement not needed for current deltas so reseting movement angle" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD evade_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - evade" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD rotateLeft_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - rotating left" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD rotateRight_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - rotating right" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD handle_2(l_associatedAdvancedRTSGameLayer, l_movementAngle) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - movementAngle: " ):append_1( l_movementAngle:f_name ):append_1( Self:f_commonSeps:f_FORWARD_SLASH ):appendshort_1( l_movementAngle:getValue_0() ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD noRotation_1(l_associatedAdvancedRTSGameLayer) CLASS RTSLayerSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" steering - Do not rotate" ):toString_0(), Self, Self:f_TRACKTO_TURNTO )
    RETURN NIL

    
METHOD notOnPath_4(l_associatedAdvancedRTSGameLayer, l_geographicMapCellHistory, l_currentGeographicMapCellPosition, l_pathList) CLASS RTSLayerSelectedLogHelper
   LOCAL l_stringUtil
        l_stringUtil := StringUtil_jcls():getInstance_0()
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):appendint_1( l_geographicMapCellHistory:getTotalVisited_0() ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( l_stringUtil:toString_1( l_currentGeographicMapCellPosition ) ):append_1( e" - trying to move but not on path: " ):append_1( l_stringUtil:toString_1( l_pathList ) ):toString_0(), Self, e"turnTo" )
    RETURN NIL



