// Generated Code Do Not Modify
// package org.allbinary.game.layer.building
#include "hbclass.ch"

CREATE CLASS BuildingLayer INHERIT AdvancedRTSGameLayer
   VAR f_buildingLevelCost INIT 0
   VAR f_productivity INIT 0
   VAR f_efficiency INIT 0
   VAR f_efficiencyPerLevel INIT 0
   VAR f_trackingEvent
   VAR f_damageFloaters
   VAR f_damageFloatersPaintableInterface
   VAR f_healthBar
   VAR f_pathsHashtable
   VAR f_local INIT .F.
   VAR f_timeDelayHelper
   METHOD initFields_BuildingLayer()
   METHOD jifaces()
   METHOD jinit_BuildingLayer_17(l_remoteInfo, l_buildingPropertiesFactory, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y)
   METHOD initVisibility_1(l_rtsPlayerLayerInterface)
   METHOD construct_1(l_rtsPlayerLayerInterface)
   METHOD onMovement_1(l_trackingEvent)
   METHOD processBuiltTick_1(l_allBinaryLayerManager)
   METHOD calculateEfficiency_0()
   METHOD getCost_0()
   METHOD getDowngradeCost_0()
   METHOD getUpgradeCost_0()
   METHOD downgrade_0()
   METHOD upgrade_0()
   METHOD getBuildingLevelCost_0()
   METHOD setBuildingLevelCost_1(l_buildingLevelCost)
   METHOD getProductivity_0()
   METHOD setProductivity_1(l_productivity)
   METHOD getEfficiency_0()
   METHOD setEfficiency_1(l_efficiency)
   METHOD generateMoveOutOfBuildAreaPaths_0()
   METHOD getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition)
   METHOD getEndGeographicMapCellPositionList_0()
   METHOD shouldHandleStartSameAsEnd_0()
   METHOD paint_1(l_graphics)
   METHOD damage_2(l_damage, l_damageType)
   METHOD getDamage_1(l_damageType)
   METHOD addVisibility_0()
   METHOD removeVisibility_0()
   METHOD setDestroyed_1(l_destroyed)
   METHOD createHudPaintable_0()
   METHOD getHudPaintable_0()
   METHOD getType_0()
   METHOD getRotationAnimationInterface_0()
   METHOD setFrame_1(l_index)
ENDCLASS

CREATE CLASS BuildingLayer_jstatics
   METHOD jclinit()
   METHOD createSimulated_0()
   METHOD getStaticType_0()
ENDCLASS

FUNCTION BuildingLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingLayer_jstatics
   RETURN Self

METHOD initFields_BuildingLayer() CLASS BuildingLayer
   BuildingLayer_jcls()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 3000 )
   RETURN Self

METHOD jifaces() CLASS BuildingLayer
   RETURN " RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface " + ::AdvancedRTSGameLayer:jifaces()

    
METHOD createSimulated_0() CLASS BuildingLayer_jstatics
   LOCAL l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceF_2f47b6ed76
        l_nullAnimationInterfaceFactoryInterface := NullAnimationFactory_jcls():getFactoryInstance_0()
        l_nullIndexedAnimationInterfaceF_2f47b6ed76 := NullIndexedAnimationFactory_jcls():getFactoryInstance_0()
        RETURN BuildingLayer():jinit_BuildingLayer_17( RemoteInfo_jcls():f_REMOTE_INFO, SimulatedBuildingPropertiesFactory_jcls():getInstance_0(), AdvancedRTSProperties_jcls():createPropertiesSimulated_0(), GroupFactory_jcls():getInstance_0():f_NULL_GROUP_ARRAY, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Health_jcls():f_NULL_HEALTH, NullRTSFormInputFactory_jcls():getInstance_0(), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceF_2f47b6ed76, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceF_2f47b6ed76, NullIndexedAnimationFactory_jcls():getFactoryInstance_0(), RectangleFactory_jcls():f_SINGLETON, 0, 0 )

    
METHOD jinit_BuildingLayer_17(l_remoteInfo, l_buildingPropertiesFactory, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y) CLASS BuildingLayer
        ::AdvancedRTSGameLayer:jinit_AdvancedRTSGameLayer_18( l_remoteInfo, NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y, TileLayerPositionIntoViewPosition():jinit_TileLayerPositionIntoViewPosition_0() )
        ::initFields_BuildingLayer()
        ::setCollidableInferface_1( CollidableRTSBehavior():jinit_CollidableRTSBehavior_1( .T. ) )
        ::getWaypointBehavior_0():setWaypoint_1( Waypoint():jinit_Waypoint_2( Self, SelectSound_jcls():getInstance_0() ) )
        Self:f_damageFloaters := l_buildingPropertiesFactory:getDamageFloaters_1( Self )
        Self:f_damageFloatersPaintableInterface := l_buildingPropertiesFactory:f_damageFloatersPaintableInterface
        Self:f_healthBar := l_buildingPropertiesFactory:getHealthBar_1( Self )
        Self:f_pathsHashtable := l_buildingPropertiesFactory:getHashtable_0()
        ::setMaxLevel_1( 30 )
        ::setProductivity_1( 1 )
        ::setEfficiency_1( ::calculateEfficiency_0() )
        Self:f_efficiencyPerLevel := l_buildingPropertiesFactory:getEfficiencyPerLevel_1( Self )
        Self:f_efficiency := Self:f_efficiencyPerLevel
        ::generateMoveOutOfBuildAreaPaths_0()
        Self:f_trackingEvent := l_buildingPropertiesFactory:getTrackingEvent_1( Self )
   RETURN Self

    
METHOD initVisibility_1(l_rtsPlayerLayerInterface) CLASS BuildingLayer
   LOCAL l_advancedRTSPlayerLayerInterface
        l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
        IF l_advancedRTSPlayerLayerInterface:isLocalPlayer_0()
            Self:f_local := .T.
            ::addVisibility_0()
        ELSE
            Self:f_local := .F.
        ENDIF
        ::AdvancedRTSGameLayer:initVisibility_1( l_rtsPlayerLayerInterface )
    RETURN NIL

    
METHOD construct_1(l_rtsPlayerLayerInterface) CLASS BuildingLayer
        ::AdvancedRTSGameLayer:construct_1( l_rtsPlayerLayerInterface )
        TrackingEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
    RETURN NIL

    
METHOD onMovement_1(l_trackingEvent) CLASS BuildingLayer
   LOCAL l_layerInterface, jvcN87517, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_layerInterface := l_trackingEvent:getLayerInterface_0()
            IF ( ! JR_Eq( l_layerInterface:getGroupInterface_0()[ 1 ], ::getGroupInterface_0()[ 1 ] ) )
                l_layerInterface:onMovementFound_1( Self:f_trackingEvent )
            ENDIF
        RECOVER USING jvcN87517
            IF ValType( jvcN87517 ) != "C"
                jvcN87517 := JR_Caught( jvcN87517 )
                IF JR_InstanceOf( jvcN87517, "Exception" )
                l_e := jvcN87517
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onMovement", l_e )
                ELSE
                    Break( jvcN87517 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processBuiltTick_1(l_allBinaryLayerManager) CLASS BuildingLayer
   LOCAL l_currentFrame, l_size
        IF ::getHealthInterface_0():isDamaged_0()
            ::setAnimationInterface_1( Self:f_destroyAnimationInterface )
        ENDIF
        IF ( ! ::getHealthInterface_0():isAlive_0() )
            IF ::isReadyForExplosion_0()
                l_currentFrame := Self:f_destroyAnimationInterface:getFrame_0()
                l_size := JR_I32( Self:f_destroyAnimationInterface:getSize_0() - 1 )
                IF ( ( l_currentFrame == l_size ) .AND. ( ! Self:f_timeDelayHelper:isTimeTNT_0() ) )
                    IF ( ! ::getHealthInterface_0():isAlive_0() )
                        ::setDestroyed_1( .T. )
                    ENDIF
                ELSE
                    Self:f_destroyAnimationInterface:nextFrame_0()
                ENDIF
            ELSE
                ::setAnimationInterface_1( Self:f_destroyAnimationInterface )
                SecondaryPlayerQueueFactory_jcls():getInstance_0():add_1( ExplosionBasicSound_jcls():getInstance_0() )
                Self:f_shakeListener:onSmallShakeEvent_0()
                Self:f_vibration:vibrate_3( Self:f_duration, 0, 0 )
                Self:f_timeDelayHelper:setStartTimeTNT_0()
                ::setReadyForExplosion_1( .T. )
            ENDIF
        ELSE
            ::AdvancedRTSGameLayer:processBuiltTick_1( l_allBinaryLayerManager )
        ENDIF
        Self:f_indexedButShouldBeRotationAnim_b6bfe62e77:nextFrame_0()
    RETURN NIL

    
METHOD calculateEfficiency_0() CLASS BuildingLayer
        RETURN Self:f_efficiencyPerLevel

    
METHOD getCost_0() CLASS BuildingLayer
   LOCAL l_total
        l_total := RTSLayerUtil_jcls():getInstance_0():getCostExponential_1( (JR_I32( ::getLevel_0() * ::getBuildingLevelCost_0() )) )
        RETURN JR_I32( l_total )

    
METHOD getDowngradeCost_0() CLASS BuildingLayer
   LOCAL l_downgradeCost
        l_downgradeCost := RTSLayerUtil_jcls():getInstance_0():getCostExponential_1( (JR_I32( (JR_I32( ::getLevel_0() - 1 )) * ::getBuildingLevelCost_0() )) )
        Self:f_logUtil:putF_3( ( e"Cost: " + JR_Str( l_downgradeCost ) ), Self, e"getDowngradeCost" )
        RETURN JR_IDiv( JR_I32( JR_I32( l_downgradeCost ) * 9 ), 10 )

    
METHOD getUpgradeCost_0() CLASS BuildingLayer
   LOCAL l_upgradeCost
        l_upgradeCost := RTSLayerUtil_jcls():getInstance_0():getCostExponential_1( (JR_I32( (JR_I32( ::getLevel_0() + 1 )) * ::getBuildingLevelCost_0() )) )
        RETURN JR_I32( l_upgradeCost )

    
METHOD downgrade_0() CLASS BuildingLayer
        ::AdvancedRTSGameLayer:downgrade_0()
        ::setProductivity_1( JR_I32( ::getProductivity_0() - 1 ) )
        ::setEfficiency_1( JR_I32( ::getEfficiency_0() - ::calculateEfficiency_0() ) )
        ::getHealthInterface_0():setMaxHealth_1( JR_I32( ::getHealthInterface_0():getMaxHealth_0() - (JR_I32( (JR_I32( ::getLevel_0() + 1 )) * 100 )) ) )
    RETURN NIL

    
METHOD upgrade_0() CLASS BuildingLayer
        ::AdvancedRTSGameLayer:upgrade_0()
        ::setProductivity_1( JR_I32( ::getProductivity_0() + 1 ) )
        ::setEfficiency_1( JR_I32( ::getEfficiency_0() + ::calculateEfficiency_0() ) )
        ::getHealthInterface_0():setMaxHealth_1( JR_I32( ::getHealthInterface_0():getMaxHealth_0() + (JR_I32( ::getLevel_0() * 100 )) ) )
    RETURN NIL

    
METHOD getBuildingLevelCost_0() CLASS BuildingLayer
        RETURN Self:f_buildingLevelCost

    
METHOD setBuildingLevelCost_1(l_buildingLevelCost) CLASS BuildingLayer
        Self:f_buildingLevelCost := l_buildingLevelCost
    RETURN NIL

    
METHOD getProductivity_0() CLASS BuildingLayer
        RETURN Self:f_productivity

    
METHOD setProductivity_1(l_productivity) CLASS BuildingLayer
        Self:f_productivity := l_productivity
    RETURN NIL

    
METHOD getEfficiency_0() CLASS BuildingLayer
        RETURN Self:f_efficiency

    
METHOD setEfficiency_1(l_efficiency) CLASS BuildingLayer
        Self:f_efficiency := l_efficiency
    RETURN NIL

    
METHOD generateMoveOutOfBuildAreaPaths_0() CLASS BuildingLayer
   LOCAL l_occupyList, l_surroundList, l_NO_DIRECTION, l_geographicMapDirectionUtil, l_pathsList, l_occupyGeographicMapCellPosition, l_surroundGeographicMapCellPosition, l_list, l_index2, jvforN90337, l_index, jvforN90430
        l_occupyList := Self:f_geographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList_0()
        l_surroundList := Self:f_geographicMapCellPositionAreaBase:getSurroundingGeographicMapCellP_bc9e72174c()
        l_NO_DIRECTION := DirectionFactory_jcls():getInstance_0():f_NO_DIRECTION
        l_geographicMapDirectionUtil := GeographicMapDirectionUtil_jcls():getInstance_0()
        l_pathsList := NIL
        l_occupyGeographicMapCellPosition := NIL
        l_surroundGeographicMapCellPosition := NIL
        l_list := NIL
        l_index2 := JR_I32( l_occupyList:size_0() - 1 )
        jvforN90337 := .T.
        DO WHILE IIF( jvforN90337, ( jvforN90337 := .F., .T. ), ( l_index2--, .T. ) ) .AND. ( ( l_index2 >= 0 ) )
            l_pathsList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_occupyGeographicMapCellPosition := l_occupyList:get_1( l_index2 )
            l_index := JR_I32( l_surroundList:size_0() - 1 )
            jvforN90430 := .T.
            DO WHILE IIF( jvforN90430, ( jvforN90430 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_surroundGeographicMapCellPosition := l_surroundList:get_1( l_index )
                IF ( ! JR_Eq( l_geographicMapDirectionUtil:getEightDirectionFromCellPositio_a0dc12a8f1( l_surroundGeographicMapCellPosition, l_occupyGeographicMapCellPosition ), l_NO_DIRECTION ) )
                    l_list := BasicArrayListS():jinit_BasicArrayListS_1( 1 )
                    l_list:add_1( l_surroundGeographicMapCellPosition )
                    l_pathsList:add_1( l_list )
                ENDIF
            ENDDO
            Self:f_pathsHashtable:put_2( l_occupyGeographicMapCellPosition, l_pathsList )
        ENDDO
    RETURN NIL

    
METHOD getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition) CLASS BuildingLayer
   LOCAL l_pathsList
        l_pathsList := Self:f_pathsHashtable:get_1( l_geographicMapCellPosition )
        RETURN l_pathsList

    
METHOD getEndGeographicMapCellPositionList_0() CLASS BuildingLayer
        RETURN Self:f_geographicMapCellPositionAreaBase:getSurroundingGeographicMapCellP_bc9e72174c()

    
METHOD shouldHandleStartSameAsEnd_0() CLASS BuildingLayer
        RETURN .F.

    
METHOD paint_1(l_graphics) CLASS BuildingLayer
        IF ::isVisible_0()
            ::AdvancedRTSGameLayer:paint_1( l_graphics )
            Self:f_damageFloatersPaintableInterface:paint_1( l_graphics )
            Self:f_healthBar:paint_1( l_graphics )
        ENDIF
    RETURN NIL

    
METHOD damage_2(l_damage, l_damageType) CLASS BuildingLayer
        ::AdvancedRTSGameLayer:damage_2( l_damage, l_damageType )
        Self:f_damageFloaters:add_1( l_damage )
        IF ( l_damage > 0 )
            ::getHealthInterface_0():damage_1( l_damage )
        ENDIF
    RETURN NIL

    
METHOD getDamage_1(l_damageType) CLASS BuildingLayer
        RETURN 0

    
METHOD addVisibility_0() CLASS BuildingLayer
   LOCAL l_geographicMapCellPositionArea, l_occupyList, l_surroundList
        l_geographicMapCellPositionArea := Self:f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList_0()
        VisibleCellPositionsSingleton_jcls():getInstance_0():addStationaryCellPositions_1( l_occupyList )
        l_surroundList := l_geographicMapCellPositionArea:getSurroundingGeographicMapCellP_bc9e72174c()
        VisibleCellPositionsSingleton_jcls():getInstance_0():addStationaryCellPositions_1( l_surroundList )
    RETURN NIL

    
METHOD removeVisibility_0() CLASS BuildingLayer
   LOCAL l_occupyList, l_surroundList
        l_occupyList := Self:f_geographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList_0()
        VisibleCellPositionsSingleton_jcls():getInstance_0():removeStationaryCellPositions_1( l_occupyList )
        l_surroundList := Self:f_geographicMapCellPositionAreaBase:getSurroundingGeographicMapCellP_bc9e72174c()
        VisibleCellPositionsSingleton_jcls():getInstance_0():removeStationaryCellPositions_1( l_surroundList )
    RETURN NIL

    
METHOD setDestroyed_1(l_destroyed) CLASS BuildingLayer
   LOCAL l_damage
        ::AdvancedRTSGameLayer:setDestroyed_1( l_destroyed )
        IF ::isDestroyed_0()
            DropCellPositionHistory_jcls():getInstance_0():removeAll_1( Self )
            TrackingEventHandler_jcls():getInstance_0():removeListener_1( Self )
            IF Self:f_local
                ::removeVisibility_0()
            ENDIF
            IF ( ! ::getHealthInterface_0():isAlive_0() )
                l_damage := ::getHealthInterface_0():getMaxHealth_0()
                IF ( l_damage > 10 )
                    SecondaryPlayerQueueFactory_jcls():getInstance_0():add_1( ExplosionBasicSound_jcls():getInstance_0() )
                    IF ( l_damage < 100 )
                        Self:f_shakeListener:onSmallShakeEvent_0()
                        Self:f_vibration:vibrate_3( Self:f_duration, 0, 0 )
                    ELSEIF ( l_damage < 1000 )
                        Self:f_shakeListener:onMediumShakeEvent_0()
                        Self:f_vibration:vibrate_3( ( Self:f_duration * 2 ), 0, 0 )
                    ELSEIF ( l_damage < 3000 )
                        Self:f_shakeListener:onLargeShakeEvent_0()
                        Self:f_vibration:vibrate_3( ( Self:f_duration * 4 ), 0, 0 )
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD createHudPaintable_0() CLASS BuildingLayer
   LOCAL l_buildingInfoHudPaintable
        l_buildingInfoHudPaintable := BuildingInfoHudPaintable_jcls():getInstance_0()
        l_buildingInfoHudPaintable:setBasicColorP_1( Self:f_allBinaryGameLayerManagerP:getForegroundBasicColor_0() )
        l_buildingInfoHudPaintable:setRtsLayer_1( Self )
        RETURN l_buildingInfoHudPaintable

    
METHOD getHudPaintable_0() CLASS BuildingLayer
   LOCAL l_buildingInfoHudPaintable
        l_buildingInfoHudPaintable := BuildingInfoHudPaintable_jcls():getInstance_0()
        RETURN l_buildingInfoHudPaintable

    
METHOD getType_0() CLASS BuildingLayer
        RETURN BuildingLayer_jcls():getStaticType_0()

    
METHOD getStaticType_0() CLASS BuildingLayer_jstatics
        RETURN 2

    
METHOD getRotationAnimationInterface_0() CLASS BuildingLayer
        RETURN ::AdvancedRTSGameLayer:getRotationAnimationInterface_0()

    
METHOD setFrame_1(l_index) CLASS BuildingLayer
        ::AdvancedRTSGameLayer:setFrame_1( l_index )
    RETURN NIL



