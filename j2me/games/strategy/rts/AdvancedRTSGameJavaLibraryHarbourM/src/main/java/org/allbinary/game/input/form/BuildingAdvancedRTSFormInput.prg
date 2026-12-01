// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS BuildingAdvancedRTSFormInput INHERIT BuildingRTSFormInput
   VAR f_atLeastOneHouseGameNotificationEvent
   VAR f_BUILD_BUILDING_RTS_LAYER_EVENT
   MESSAGE initFields_BuildingAdvancedRTSFormInput METHOD jm1()
   MESSAGE jinit_BuildingAdvancedRTSFormInput_2 METHOD jm2(l_groupInterface, l_isUnitProducer)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD isPositionBlocked_0()
   METHOD isBuildAttemptValid_2(l_rtsPlayerLayerInterface, l_layerInterface)
   METHOD add_3(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface)
ENDCLASS

CREATE CLASS BuildingAdvancedRTSFormInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BuildingAdvancedRTSFormInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingAdvancedRTSFormInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingAdvancedRTSFormInput_jstatics
   RETURN Self

METHOD jm1() CLASS BuildingAdvancedRTSFormInput
   BuildingAdvancedRTSFormInput_jcls()
    ::f_BUILD_BUILDING_RTS_LAYER_EVENT := RTSLayerEvent():jinit_RTSLayerEvent_1( NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER )
   RETURN Self

    
METHOD jm2(l_groupInterface, l_isUnitProducer) CLASS BuildingAdvancedRTSFormInput
   LOCAL l_basicColorFactory
        ::BuildingRTSFormInput:jinit_BuildingRTSFormInput_2( l_groupInterface, l_isUnitProducer )
        ::initFields_BuildingAdvancedRTSFormInput()
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        Self:f_atLeastOneHouseGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, e"Build At Least One House First", SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS BuildingAdvancedRTSFormInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        ::BuildingRTSFormInput:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        Self:f_atLeastOneHouseGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
    RETURN NIL

    
METHOD isPositionBlocked_0() CLASS BuildingAdvancedRTSFormInput
        IF ( DropCellPositionHistory_jcls():getInstance_0():isCellPositionWithDrop_1( ::getSelectedGeographicCellPosition_0() ) .OR. WaypointCellPositionHistory_jcls():getInstance_0():isCellPositionWithDrop_1( ::getSelectedGeographicCellPosition_0() ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isBuildAttemptValid_2(l_rtsPlayerLayerInterface, l_layerInterface) CLASS BuildingAdvancedRTSFormInput
   LOCAL l_advancedRTSPlayerLayerInterface, l_advancedPlayerOwnedRTSLayers, l_totalHouses
        l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
        l_advancedPlayerOwnedRTSLayers := l_advancedRTSPlayerLayerInterface:getAdvancedPlayerOwnedRTSLayers_0()
        l_totalHouses := l_advancedPlayerOwnedRTSLayers:getHouseList_0():size_0()
        IF ( ( l_totalHouses < 1 ) .AND. ( l_layerInterface:getName_0():indexOf_1( e" House" ) < 0 ) )
            l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_atLeastOneHouseGameNotificationEvent )
            ENDIF
            RETURN .F.
        ENDIF
        RETURN ::BuildingRTSFormInput:isBuildAttemptValid_2( l_rtsPlayerLayerInterface, l_layerInterface )

    
METHOD add_3(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface) CLASS BuildingAdvancedRTSFormInput
        Self:f_BUILD_BUILDING_RTS_LAYER_EVENT:setRtsLayer_1( l_layerInterface )
        BuildingEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_BUILD_BUILDING_RTS_LAYER_EVENT )
        IF (l_rtsPlayerLayerInterface):isLocalPlayer_0()
            LocalPlayerBuildingEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_BUILD_BUILDING_RTS_LAYER_EVENT )
        ENDIF
        ::BuildingRTSFormInput:add_3( l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface )
    RETURN NIL



