// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS WaypointRTSFormInput INHERIT RTSFormInput
   VAR f_WAYPOINT_EVENT
   VAR f_dragToSpotGameNotificationEvent
   VAR f_spotTakenGameNotificationEvent
   VAR f_buildingCollisionGameNotificationEvent
   VAR f_roadCollisionGameNotificationEvent
   VAR f_newWaypointGameNotificationEvent
   VAR f_noMoneyGameNotificationEvent
   VAR f_isPrimaryWaypointCreator INIT .F.
   VAR f_stickyAssociatedRtsLayer
   METHOD initFields_WaypointRTSFormInput()
   METHOD jinit_WaypointRTSFormInput_2(l_groupInterface, l_isPrimaryWaypointCreator)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point)
   METHOD processCellPosition_3(l_rtsPlayerLayerInterface, l_layerManager, l_geographicMapCellPosition)
   METHOD processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
   METHOD attemptBuild_4(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex)
   METHOD addWayPoint_1(l_layerInterface)
ENDCLASS

CREATE CLASS WaypointRTSFormInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WaypointRTSFormInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointRTSFormInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointRTSFormInput_jstatics
   RETURN Self

METHOD initFields_WaypointRTSFormInput() CLASS WaypointRTSFormInput
   WaypointRTSFormInput_jcls()
    ::f_WAYPOINT_EVENT := RTSLayerEvent():jinit_RTSLayerEvent_1( NullRTSLayer_jcls():f_NULL_RTS_LAYER )
    ::f_stickyAssociatedRtsLayer := NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER
   RETURN Self

    
METHOD jinit_WaypointRTSFormInput_2(l_groupInterface, l_isPrimaryWaypointCreator) CLASS WaypointRTSFormInput
   LOCAL l_smallIntegerSingletonFactory, l_basicColorFactory
        ::RTSFormInput:jinit_RTSFormInput_1( l_groupInterface )
        ::initFields_WaypointRTSFormInput()
        Self:f_isPrimaryWaypointCreator := l_isPrimaryWaypointCreator
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        Self:f_dragToSpotGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_DRAG_TO_SPOT, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_spotTakenGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_SPOT_TAKEN, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_buildingCollisionGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_BUILDING_COLLISION, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_roadCollisionGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_ROAD_COLLISION, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_newWaypointGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_NEW_WAYPOINT, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_noMoneyGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_NO_MONEY, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS WaypointRTSFormInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        ::RTSFormInput:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        Self:f_dragToSpotGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_spotTakenGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_buildingCollisionGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_roadCollisionGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_newWaypointGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_noMoneyGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
    RETURN NIL

    
METHOD processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) CLASS WaypointRTSFormInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface, l_allBinaryTiledLayer, l_x, l_y, l_geographicMapCellPosition
        ::RTSFormInput:process_1( l_layerManager )
        IF ( ::isStickyItemSelected_0() .OR. ( JR_Eq( l_associatedRtsLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) )
            IF ( ::isStickyItemSelected_0() .AND. ( JR_Eq( l_associatedRtsLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) )
                l_geographicMapCompositeInterface := l_layerManager
                l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
                l_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
                l_x := JR_I32( l_point:getX_0() + l_allBinaryTiledLayer:getXP_0() )
                l_y := JR_I32( l_point:getY_0() + l_allBinaryTiledLayer:getYP_0() )
                l_geographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXY_2( l_x, l_y )
                ::processCellPosition_3( l_rtsPlayerLayerInterface, l_layerManager, l_geographicMapCellPosition )
            ELSE
                IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                    GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_dragToSpotGameNotificationEvent )
                ENDIF
            ENDIF
        ELSE
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_spotTakenGameNotificationEvent )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD processCellPosition_3(l_rtsPlayerLayerInterface, l_layerManager, l_geographicMapCellPosition) CLASS WaypointRTSFormInput
   LOCAL l_itemIndex, l_cellPoint, l_rtsLayer, l_geographicMapCompositeInterface, l_geographicMapInterface
        l_itemIndex := ::getSelectedStickyItemIndex_0()
        IF ( JR_Eq( Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ], CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ] := ::getInstance_3( l_layerManager, ::getSelectedStickyItem_0(), l_geographicMapCellPosition )
        ELSE
            l_cellPoint := l_geographicMapCellPosition:getPoint_0()
            l_rtsLayer := Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ]
            l_rtsLayer:setPosition_3( l_cellPoint:getX_0(), l_cellPoint:getY_0(), l_rtsLayer:getZP_0() )
            l_geographicMapCompositeInterface := l_rtsLayer:f_allBinaryGameLayerManagerP
            l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
            l_rtsLayer:f_geographicMapCellPositionAreaBase:update_1( l_geographicMapInterface )
        ENDIF
        ::attemptBuild_4( l_rtsPlayerLayerInterface, l_layerManager, Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ], l_itemIndex )
    RETURN NIL

    
METHOD processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) CLASS WaypointRTSFormInput
        Self:f_logUtil:putF_3( ( e"Set Sticking Item: " + JR_Str( l_item ) ), Self, e"processSticky" )
        ::setSelectedStickyItem_1( l_item )
        ::setSelectedStickyItemIndex_1( l_index )
        ::setStickyItemSelected_1( .T. )
        Self:f_stickyAssociatedRtsLayer := l_associatedRtsLayer
        ::getHashtable_0():put_2( Layer_jcls():f_ID, l_associatedRtsLayer )
    RETURN NIL

    
METHOD attemptBuild_4(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex) CLASS WaypointRTSFormInput
   LOCAL l_geographicMapCellPositionArea, l_list, l_geographicMapCompositeInterface, l_geographicMapInterface, l_raceTrackGeographicMapCellTypeFactory, l_geographicMapCellType, l_index, l_cost, l_capital, l_stringBuffer, l_geographicMapCellPosition, l_waypointLayer, l_rtsPlayerGameInput, l_advancedRTSPlayerLayerInterface, l_waypointAvancedRTSGameLayer
        Self:f_logUtil:putF_3( ( e"Layer: " + JR_Str( l_layerInterface ) ), Self, e"attemptBuild" )
        IF ( l_layerInterface == NIL )
            Self:f_logUtil:put_4( e"Layer was null", Self, e"attemptBuild", Exception():jinit_Exception_0() )
            RETURN .F.
        ENDIF
        l_geographicMapCellPositionArea := l_layerInterface:f_geographicMapCellPositionAreaBase
        l_list := l_geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList_0()
        IF ( DropCellPositionHistory_jcls():getInstance_0():anyCellPositionWithDrop_1( l_list ) .OR. WaypointCellPositionHistory_jcls():getInstance_0():anyCellPositionWithDrop_1( l_list ) )
            l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_buildingCollisionGameNotificationEvent )
            ENDIF
            RETURN .F.
        ENDIF
        l_geographicMapCompositeInterface := l_layerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_raceTrackGeographicMapCellTypeFactory := l_geographicMapInterface:getGeographicMapCellTypeFactory_0()
        l_geographicMapCellType := NIL
        l_index := l_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_geographicMapCellType := l_geographicMapInterface:getCellTypeAt_1( l_list:get_1( l_index ) )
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
            WaypointCellPositionHistory_jcls():getInstance_0():addList_2( l_list, l_layerInterface )
            l_geographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXY_2( l_layerInterface:getXP_0(), l_layerInterface:getYP_0() )
            l_waypointLayer := l_layerInterface
            ::addWayPoint_1( l_waypointLayer )
            l_rtsPlayerGameInput := l_rtsPlayerLayerInterface:getPlayerGameInput_0()
            l_rtsPlayerGameInput:setSelectedRTSLayer_2( l_layerInterface, l_geographicMapCellPosition )
            l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
            l_advancedRTSPlayerLayerInterface:getAdvancedPlayerOwnedRTSLayers_0():addWaypoint_1( l_layerInterface )
            l_layerManager:append_1( l_layerInterface )
            l_waypointAvancedRTSGameLayer := l_waypointLayer
            l_rtsPlayerLayerInterface:add_1( l_waypointAvancedRTSGameLayer:getWaypointBehavior_0():getWaypoint_0():getSound_0() )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_newWaypointGameNotificationEvent )
            ENDIF
            RETURN .T.
        ELSE
            l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_noMoneyGameNotificationEvent )
            ENDIF
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD addWayPoint_1(l_layerInterface) CLASS WaypointRTSFormInput
   LOCAL l_stickyAssociatedAdvandedRtsLayer, l_list
        l_stickyAssociatedAdvandedRtsLayer := Self:f_stickyAssociatedRtsLayer
        l_list := l_stickyAssociatedAdvandedRtsLayer:getWaypointBehavior_0():getOwnedWaypointList_0()
        RTSLayerUtil_jcls():getInstance_0():destroyAndClear_1( l_list )
        l_list:add_1( l_layerInterface )
        IF Self:f_isPrimaryWaypointCreator
            PrimaryWaypointHelper_jcls():getInstance_0():setWaypointLayer_1( l_layerInterface )
        ENDIF
        Self:f_WAYPOINT_EVENT:setRtsLayer_1( l_layerInterface )
        WaypointEventHandlerFactory_jcls():getInstance_1( l_layerInterface:getGroupInterface_0()[ 1 ] ):fireEvent_1( Self:f_WAYPOINT_EVENT )
    RETURN NIL



