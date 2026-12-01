// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS BuildingRTSFormInput INHERIT RTSFormInput
   VAR f_isUnitProducer INIT .F.
   VAR f_buildOnPathGameNotificationEvent
   VAR f_spotTakenGameNotificationEvent
   VAR f_selectBuildSpotGameNotificationEvent
   VAR f_roadCollisionGameNotificationEvent
   VAR f_noMoneyGameNotificationEvent
   VAR f_buildingCollisionGameNotificationEvent
   VAR f_structureToCloseCollisionGameN_48bf840f53
   VAR f_buildingGameNotificationEvent
   VAR f_mapEdgeGameNotificationEvent
   VAR f_dropCellPositionHistory
   METHOD initFields_BuildingRTSFormInput()
   METHOD jinit_BuildingRTSFormInput_2(l_groupInterface, l_isUnitProducer)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex)
   METHOD isPositionBlocked_0()
   METHOD isDemoLocked_1(l_item)
   METHOD buildFromMotionInput_4(l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex)
   METHOD attemptBuild_4(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex)
   METHOD isBuildAttemptValid_2(l_rtsPlayerLayerInterface, l_layerInterface)
   METHOD add_3(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface)
   METHOD isSurroundingCellsOffMap_1(l_layerInterface)
ENDCLASS

CREATE CLASS BuildingRTSFormInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BuildingRTSFormInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingRTSFormInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingRTSFormInput_jstatics
   RETURN Self

METHOD initFields_BuildingRTSFormInput() CLASS BuildingRTSFormInput
   BuildingRTSFormInput_jcls()
    ::f_dropCellPositionHistory := DropCellPositionHistory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BuildingRTSFormInput_2(l_groupInterface, l_isUnitProducer) CLASS BuildingRTSFormInput
   LOCAL l_smallIntegerSingletonFactory, l_basicColorFactory
        ::RTSFormInput:jinit_RTSFormInput_1( l_groupInterface )
        ::initFields_BuildingRTSFormInput()
        Self:f_isUnitProducer := l_isUnitProducer
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        Self:f_buildOnPathGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_BUILD_ON_PATH, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_spotTakenGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_SPOT_TAKEN, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_selectBuildSpotGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_SELECT_BUILD_SPOT, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_roadCollisionGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_ROAD_COLLISION, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_noMoneyGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_NO_MONEY, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_buildingCollisionGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_BUILDING_COLLISION, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_structureToCloseCollisionGameN_48bf840f53 := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_STRUCTURE_TO_CLOSE, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_buildingGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_BUILDING, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_mapEdgeGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_MAP_EDGE, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS BuildingRTSFormInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        ::RTSFormInput:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        Self:f_buildOnPathGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_spotTakenGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_selectBuildSpotGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_roadCollisionGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_noMoneyGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_buildingCollisionGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_structureToCloseCollisionGameN_48bf840f53:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_buildingGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_mapEdgeGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
    RETURN NIL

    
METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex) CLASS BuildingRTSFormInput
        ::RTSFormInput:process_1( l_layerManager )
        ::buildFromMotionInput_4( l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex )
    RETURN NIL

    
METHOD isPositionBlocked_0() CLASS BuildingRTSFormInput
        RETURN Self:f_dropCellPositionHistory:isCellPositionWithDrop_1( ::getSelectedGeographicCellPosition_0() )

    
METHOD isDemoLocked_1(l_item) CLASS BuildingRTSFormInput
   LOCAL l_factoryItem, l_layerInterfaceFactoryInterface
        l_factoryItem := l_item
        l_layerInterfaceFactoryInterface := l_factoryItem:getLayerInterfaceFactoryInterface_0()
        IF ( LockedUtil_jcls():getInstance_0():isLocked_0() .AND. l_layerInterfaceFactoryInterface:isDemoLocked_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD buildFromMotionInput_4(l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex) CLASS BuildingRTSFormInput
   LOCAL l_commonStrings, l_geographicMapCompositeInterface, l_geographicMapInterface, l_geographicMapCellPosition, l_geographicMapCellType, l_raceTrackGeographicMapCellTypeFactory, l_positionedLayer, l_cellPoint, l_rtsLayer
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, e"buildFromMotionInput" )
        IF ( l_layerManager == NIL )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
        ENDIF
        l_geographicMapCompositeInterface := l_layerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        IF ::isDemoLocked_1( l_item )
            l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
            LockedFeatureNotificationUtil_jcls():getInstance_0():fireWithColor_1( l_geographicMapInterface:getForegroundBasicColor_0() )
            RETURN NIL
        ENDIF
        l_geographicMapCellPosition := ::getSelectedGeographicCellPosition_0()
        IF ( ! JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            IF ( ! ::isPositionBlocked_0() )
                l_geographicMapCellType := l_geographicMapInterface:getCellTypeAt_1( l_geographicMapCellPosition )
                l_raceTrackGeographicMapCellTypeFactory := l_geographicMapInterface:getGeographicMapCellTypeFactory_0()
                IF ( ! l_raceTrackGeographicMapCellTypeFactory:isPath_1( l_geographicMapCellType ) )
                    IF ( JR_Eq( Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ], CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
                        Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ] := ::getInstance_3( l_layerManager, l_item, l_geographicMapCellPosition )
                    ELSE
                        l_positionedLayer := Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ]
                        l_cellPoint := l_geographicMapCellPosition:getPoint_0()
                        l_positionedLayer:setPosition_3( l_cellPoint:getX_0(), l_cellPoint:getY_0(), l_cellPoint:getZ_0() )
                        l_positionedLayer:f_geographicMapCellPositionAreaBase:update_1( l_geographicMapInterface )
                    ENDIF
                    l_rtsLayer := Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ]
                    ::attemptBuild_4( l_rtsPlayerLayerInterface, l_layerManager, l_rtsLayer, l_itemIndex )
                ELSE
                    l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
                    IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                        GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_buildOnPathGameNotificationEvent )
                    ENDIF
                ENDIF
            ELSE
                l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
                IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                    GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_spotTakenGameNotificationEvent )
                ENDIF
            ENDIF
        ELSE
            l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_selectBuildSpotGameNotificationEvent )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD attemptBuild_4(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex) CLASS BuildingRTSFormInput
   LOCAL l_geographicMapCellPositionArea, l_occupyList, l_geographicMapCellType, l_index, jvforN92568, l_geographicMapCompositeInterface, l_geographicMapInterface, l_raceTrackGeographicMapCellTypeFactory, l_cost, l_capital, l_stringBuffer
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Layer: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_layerInterface ) ):toString_0(), Self, e"attemptBuild" )
        l_geographicMapCellPositionArea := l_layerInterface:f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList_0()
        IF ( ! ::isBuildAttemptValid_2( l_rtsPlayerLayerInterface, l_layerInterface ) )
            RETURN .F.
        ENDIF
        l_geographicMapCellType := NIL
        l_index := JR_I32( l_occupyList:size_0() - 1 )
        jvforN92568 := .T.
        DO WHILE IIF( jvforN92568, ( jvforN92568 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_geographicMapCompositeInterface := l_layerManager
            l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
            l_geographicMapCellType := l_geographicMapInterface:getCellTypeAt_1( l_occupyList:get_1( l_index ) )
            l_raceTrackGeographicMapCellTypeFactory := l_geographicMapInterface:getGeographicMapCellTypeFactory_0()
            IF l_raceTrackGeographicMapCellTypeFactory:isPath_1( l_geographicMapCellType )
                l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
                IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                    GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_roadCollisionGameNotificationEvent )
                ENDIF
                RETURN .F.
            ENDIF
        ENDDO
        l_cost := l_layerInterface:getCost_0()
        l_capital := l_rtsPlayerLayerInterface:getCapital_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Trying to Build: " )
        l_stringBuffer:append_1( l_layerInterface:getName_0() )
        l_stringBuffer:append_1( e" for: $" )
        l_stringBuffer:appendint_1( l_cost )
        l_stringBuffer:append_1( e" with " )
        l_stringBuffer:appendint_1( l_capital:getTotalMoney_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"attemptBuild" )
        IF ( l_cost <= l_capital:getTotalMoney_0() )
            l_layerInterface:construct_1( l_rtsPlayerLayerInterface )
            Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ] := CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
            l_capital:removeMoney_1( l_cost )
            ::add_3( l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface )
            RETURN .T.
        ELSE
            l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_noMoneyGameNotificationEvent )
            ENDIF
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isBuildAttemptValid_2(l_rtsPlayerLayerInterface, l_layerInterface) CLASS BuildingRTSFormInput
   LOCAL l_geographicMapCellPositionArea, l_occupyList
        l_geographicMapCellPositionArea := l_layerInterface:f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList_0()
        IF Self:f_dropCellPositionHistory:anyCellPositionWithDrop_1( l_occupyList )
            l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_buildingCollisionGameNotificationEvent )
            ENDIF
            RETURN .F.
        ENDIF
        IF ( Self:f_isUnitProducer .AND. Self:f_dropCellPositionHistory:anyCellPositionWithDrop_1( l_geographicMapCellPositionArea:getSurroundingGeographicMapCellP_bc9e72174c() ) )
            l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_structureToCloseCollisionGameN_48bf840f53 )
            ENDIF
            RETURN .F.
        ELSE
            IF ::isSurroundingCellsOffMap_1( l_layerInterface )
                l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
                IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                    GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_mapEdgeGameNotificationEvent )
                ENDIF
                RETURN .F.
            ENDIF
        ENDIF
        RETURN .T.

    
METHOD add_3(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface) CLASS BuildingRTSFormInput
   LOCAL l_geographicMapCellPositionArea, l_occupyList, l_rtsPlayerGameInput
        l_geographicMapCellPositionArea := l_layerInterface:f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList_0()
        Self:f_dropCellPositionHistory:addAll_2( l_occupyList, l_layerInterface )
        l_rtsPlayerGameInput := l_rtsPlayerLayerInterface:getPlayerGameInput_0()
        l_rtsPlayerGameInput:setSelectedRTSLayer_2( l_layerInterface, ::getSelectedGeographicCellPosition_0() )
        l_layerManager:append_1( l_layerInterface )
        l_rtsPlayerLayerInterface:add_1( BuildingSound_jcls():getInstance_0() )
        IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
            GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_buildingGameNotificationEvent )
        ENDIF
    RETURN NIL

    
METHOD isSurroundingCellsOffMap_1(l_layerInterface) CLASS BuildingRTSFormInput
   LOCAL l_geographicMapCellPositionArea, l_occupyList, l_surroundList, l_occupySize, l_surroundSize, l_stringBuffer, l_isSurroundOffMap
        l_geographicMapCellPositionArea := l_layerInterface:f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList_0()
        l_surroundList := l_geographicMapCellPositionArea:getSurroundingGeographicMapCellP_bc9e72174c()
        l_occupySize := l_occupyList:size_0()
        l_surroundSize := l_surroundList:size_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"occupySize: " )
        l_stringBuffer:appendint_1( l_occupySize )
        l_stringBuffer:append_1( e" surroundSize: " )
        l_stringBuffer:appendint_1( l_surroundSize )
        l_stringBuffer:append_1( e" surroundList: " )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_surroundList ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"isSurroundingCellsOffMap" )
        l_isSurroundOffMap := .F.
        IF ( ( l_occupySize == 1 ) .AND. ( l_surroundSize != 8 ) )
            l_isSurroundOffMap := .T.
        ELSEIF ( ( l_occupySize == 4 ) .AND. ( l_surroundSize != 12 ) )
            l_isSurroundOffMap := .T.
        ENDIF
        IF ( ( l_occupySize == 0 ) .OR. l_isSurroundOffMap )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



