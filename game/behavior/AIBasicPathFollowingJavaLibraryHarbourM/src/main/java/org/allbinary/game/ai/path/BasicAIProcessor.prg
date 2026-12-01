// Generated Code Do Not Modify
// package org.allbinary.game.ai.path
#include "hbclass.ch"

CREATE CLASS BasicAIProcessor INHERIT JObject
   VAR f_name
   VAR f_geographicMapCellHistory
   VAR f_geographicMapCellPositionBasicArrayList
   VAR f_geographicMapCellPathHistoryInfo
   VAR f_basicAI
   VAR f_geographicMapDirectionUtil
   METHOD initFields_BasicAIProcessor()
   METHOD jinit_BasicAIProcessor_6(l_name, l_geographicMapCellHistory, l_geographicMapCellPathHistoryInfo, l_chosenPathList, l_angleInfo, l_seed)
   METHOD setNewPath_2(l_geographicMapCellHistory, l_chosenPathList)
   METHOD init_0()
   METHOD goTowardNextChosenOnPathPosition_1(l_currentGeographicMapCellPosition)
   METHOD update_0()
   METHOD processAI_2(l_myManager, l_currentGeographicMapCellPosition)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD getGeographicMapCellPathHistoryInfo_0()
   METHOD setGeographicMapCellPathHistoryInfo_1(l_geographicMapCellPathHistoryInfo)
   METHOD getGeographicMapCellHistory_0()
   METHOD setGeographicMapCellHistory_1(l_geographicMapCellHistory)
ENDCLASS

CREATE CLASS BasicAIProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicAIProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicAIProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicAIProcessor_jstatics
   RETURN Self

METHOD initFields_BasicAIProcessor() CLASS BasicAIProcessor
   BasicAIProcessor_jcls()
    ::f_geographicMapDirectionUtil := GeographicMapDirectionUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicAIProcessor_6(l_name, l_geographicMapCellHistory, l_geographicMapCellPathHistoryInfo, l_chosenPathList, l_angleInfo, l_seed) CLASS BasicAIProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_BasicAIProcessor()
        Self:f_name := l_name
        Self:f_geographicMapCellHistory := l_geographicMapCellHistory
        Self:f_geographicMapCellPositionBasicArrayList := l_chosenPathList
        Self:f_geographicMapCellPathHistoryInfo := l_geographicMapCellPathHistoryInfo
        ::setName_1( l_name )
        ::setNewPath_2( l_geographicMapCellHistory, l_chosenPathList )
        Self:f_basicAI := BasicDirectionAIHelper():jinit_BasicDirectionAIHelper_2( ::getName_0(), l_angleInfo )
   RETURN Self

    
METHOD setNewPath_2(l_geographicMapCellHistory, l_chosenPathList) CLASS BasicAIProcessor
        ::setGeographicMapCellHistory_1( l_geographicMapCellHistory )
        Self:f_geographicMapCellPositionBasicArrayList := l_chosenPathList
        ::init_0()
    RETURN NIL

    
METHOD init_0() CLASS BasicAIProcessor
        Self:f_geographicMapCellPathHistoryInfo := GeographicMapCellPathHistoryInfo():jinit_GeographicMapCellPathHistoryInfo_0()
        Self:f_geographicMapCellPathHistoryInfo:setPreviousOnPathGeographicMapCellPosition_1( Self:f_geographicMapCellPositionBasicArrayList:get_1( JR_I32( Self:f_geographicMapCellPositionBasicArrayList:size_0() - 1 ) ) )
        Self:f_geographicMapCellPathHistoryInfo:setNextOnPathGeographicMapCellPosition_1( Self:f_geographicMapCellPositionBasicArrayList:get_1( JR_I32( Self:f_geographicMapCellPositionBasicArrayList:size_0() - 1 ) ) )
        ::update_0()
    RETURN NIL

    
METHOD goTowardNextChosenOnPathPosition_1(l_currentGeographicMapCellPosition) CLASS BasicAIProcessor
   LOCAL l_keyDirection, l_goToGeographicMapCellPosition, l_geographicMapDirectionData
        l_keyDirection := JR_I32( - ( 1 ) )
        l_goToGeographicMapCellPosition := Self:f_geographicMapCellPathHistoryInfo:getNextChosenOnPathGeographicMap_b394325547()
        l_geographicMapDirectionData := Self:f_geographicMapDirectionUtil:getDirectionFromCellPositionToAd_ccbf9125be( l_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition )
        IF ( JR_Eq( l_geographicMapDirectionData, DirectionFactory_jcls():getInstance_0():f_NOT_BORDERED_WITH ) )
            l_geographicMapDirectionData := Self:f_geographicMapDirectionUtil:getDirectionFromCellPositionToCellPosition_2( l_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition )
        ENDIF
        l_keyDirection := Self:f_basicAI:getAIKeyPressedFromDirection_1( l_geographicMapDirectionData )
        RETURN l_keyDirection

    
METHOD update_0() CLASS BasicAIProcessor
        Self:f_geographicMapCellPathHistoryInfo:setNextUnvisitedOnPathGeographic_579e7165bd( ::getGeographicMapCellHistory_0():getFirstUnvisited_0() )
        Self:f_geographicMapCellPathHistoryInfo:setNextChosenOnPathGeographicMap_0045ccf8bc( Self:f_geographicMapCellPathHistoryInfo:getNextUnvisitedOnPathGeographic_67a3fe2db0() )
    RETURN NIL

    
METHOD processAI_2(l_myManager, l_currentGeographicMapCellPosition) CLASS BasicAIProcessor
   LOCAL l_keyDirection
        l_keyDirection := JR_I32( - ( 1 ) )
        IF Self:f_geographicMapCellPositionBasicArrayList:contains_1( l_currentGeographicMapCellPosition )
            ::update_0()
            l_keyDirection := ::goTowardNextChosenOnPathPosition_1( l_currentGeographicMapCellPosition )
            Self:f_geographicMapCellPathHistoryInfo:setPreviousOnPathGeographicMapCellPosition_1( l_currentGeographicMapCellPosition )
        ELSE
            l_keyDirection := ::goTowardNextChosenOnPathPosition_1( l_currentGeographicMapCellPosition )
        ENDIF
        RETURN l_keyDirection

    
METHOD getName_0() CLASS BasicAIProcessor
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS BasicAIProcessor
        Self:f_name := l_name
    RETURN NIL

    
METHOD getGeographicMapCellPathHistoryInfo_0() CLASS BasicAIProcessor
        RETURN Self:f_geographicMapCellPathHistoryInfo

    
METHOD setGeographicMapCellPathHistoryInfo_1(l_geographicMapCellPathHistoryInfo) CLASS BasicAIProcessor
        Self:f_geographicMapCellPathHistoryInfo := l_geographicMapCellPathHistoryInfo
    RETURN NIL

    
METHOD getGeographicMapCellHistory_0() CLASS BasicAIProcessor
        RETURN Self:f_geographicMapCellHistory

    
METHOD setGeographicMapCellHistory_1(l_geographicMapCellHistory) CLASS BasicAIProcessor
        Self:f_geographicMapCellHistory := l_geographicMapCellHistory
    RETURN NIL



