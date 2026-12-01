// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS UnitLayer INHERIT AdvancedRTSGameLayer
   VAR f_basicColorFactory
   VAR f_groupCommonFactory
   VAR f_layerPartialCellPositionsUtil
   VAR f_layerDistanceUtil
   VAR f_angleFactory
   VAR f_cellPositionFactory
   VAR f_maxResourceLoad INIT 0
   VAR f_vehicleProperties
   VAR f_accelerationBasicDecimal
   VAR f_decelerationBasicDecimal
   VAR f_trackingEvent
   VAR f_damageFloaters
   VAR f_damageFloatersPaintableInterface
   VAR f_healthBar
   VAR f_moveSoundInterface
   VAR f_initResourceAnimation
   VAR f_resourceAnimation
   VAR f_initPathAnimation
   VAR f_pathAnimation
   VAR f_captionAnimationHelper
   VAR f_decalAnimation
   VAR f_waypointLayerInterfaceFactoryInterface
   VAR f_resourceLoad INIT 0
   VAR f_weaponRange INIT 0
   VAR f_rtsLogHelper
   VAR f_rotationAnimationInterfaceP
   VAR f_movementAngle
   VAR f_steeringInsideGeographicMapCellPosition
   VAR f_sensorGeographicMapCellPositionList
   VAR f_CAPITAL_EVENT
   METHOD initFields_UnitLayer()
   METHOD jifaces()
   METHOD jinit_UnitLayer_25(l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_vehicleProperties, l_healthInterface, l_maxResourceLoad, l_moveSoundInterface, l_waypointLayerInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_decalAnimationInterfaceFactoryInterface, l_resourceAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_direction, l_x, l_y, l_z, l_viewPosition)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD updateWaypointBehavior_1(l_geographicMapInterface)
   METHOD construct_1(l_rtsPlayerLayerInterface)
   METHOD updateSensorGeographicMapCellPositionList_0()
   METHOD getSensorGeographicMapCellPositionList_0()
   METHOD select_0()
   METHOD deselect_0()
   METHOD setSelected_1(l_selected)
   METHOD setClosestGeographicMapCellHistory_1(l_pathsList)
   METHOD init_2(l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList)
   METHOD onMovement_1(l_trackingEvent)
   METHOD onMovementFound_1(l_trackingEvent)
   METHOD initRangeHack_0()
   METHOD processBuiltTick_1(l_allBinaryLayerManager)
   METHOD teleportTo_1(l_geographicMapCellPosition)
   METHOD getCurrentGeographicMapCellPosition_0()
   METHOD fire_2(l_layerManager, l_gameKeyEvent)
   METHOD left_0()
   METHOD right_0()
   METHOD down_0()
   METHOD up_0()
   METHOD initInputProcessors_0()
   METHOD processInput_1(l_layerManager)
   METHOD accelerate_1(l_accelerate)
   METHOD fireAll_1(l_layerManager)
   METHOD downgrade_0()
   METHOD upgrade_0()
   METHOD groundFriction_0()
   METHOD trackTo_1(l_reason)
   METHOD trackToDXY_2(l_dx, l_dy)
   METHOD turnTo_3(l_dx, l_dy, l_targetAngle)
   METHOD handleDeltalX_2(l_dx, l_dy)
   METHOD handleDeltalY_2(l_dx, l_dy)
   METHOD trackToDXYTargetAngle_3(l_dx, l_dy, l_targetAngle)
   METHOD fireOrMove_0()
   METHOD move_0()
   METHOD allStop_0()
   METHOD paint_1(l_graphics)
   METHOD onBuildingEvent_1(l_event)
   METHOD getVehicleProperties_0()
   METHOD damage_2(l_damage, l_damageType)
   METHOD getDamage_1(l_damageType)
   METHOD setDestroyed_1(l_destroyed)
   METHOD getLoad_0()
   METHOD clearResourceAnimation_0()
   METHOD setLoad_1(l_resource)
   METHOD addLoad_1(l_resource)
   METHOD handleCost_1(l_ownerLayer)
   METHOD createHudPaintable_0()
   METHOD getHudPaintable_0()
   METHOD getType_0()
   METHOD getUnitWaypointBehavior_0()
   METHOD getTrackingEvent_0()
   METHOD getCaptionAnimationHelper_0()
   METHOD isSelfUpgradeable_0()
   METHOD getMaxResourceLoad_0()
ENDCLASS

CREATE CLASS UnitLayer_jstatics
   VAR f_partialPositionList
   VAR f_SENSOR_RANGE_MULTIPLIER INIT 6
   VAR f_MOVE INIT e"Moving"
   METHOD jclinit()
   METHOD getStaticType_0()
   METHOD getPartialpositionlist_0()
ENDCLASS

FUNCTION UnitLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitLayer_jstatics
    ::f_partialPositionList := BasicArrayListS():jinit_BasicArrayListS_1( 4 )
   RETURN Self

METHOD initFields_UnitLayer() CLASS UnitLayer
   UnitLayer_jcls()
    ::f_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
    ::f_groupCommonFactory := GroupCommonFactory_jcls():getInstance_0()
    ::f_layerPartialCellPositionsUtil := LayerPartialCellPositionsUtil_jcls():getInstance_0()
    ::f_layerDistanceUtil := LayerDistanceUtil_jcls():getInstance_0()
    ::f_angleFactory := AngleFactory_jcls():getInstance_0()
    ::f_cellPositionFactory := CellPositionFactory_jcls():getInstance_0()
    ::f_accelerationBasicDecimal := BasicDecimal():jinit_BasicDecimal_1( 1600 )
    ::f_decelerationBasicDecimal := BasicDecimal():jinit_BasicDecimal_1( JR_I32( - ( 1000 ) ) )
    ::f_resourceAnimation := NullIndexedAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
    ::f_pathAnimation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
    ::f_captionAnimationHelper := CaptionAnimationHelper():jinit_CaptionAnimationHelper_5( FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( LayerCaptionResources_jcls():getInstance_0():f_RESOURCE ):getInstance_1( 0 ), JR_I32( - ( 23 ) ), JR_I32( - ( 25 ) ), 6, 0 )
    ::f_resourceLoad := 0
    ::f_rtsLogHelper := RTSLayerLogHelper_jcls():getInstance_0()
    ::f_movementAngle := Self:f_angleFactory:f_NOT_ANGLE
    ::f_steeringInsideGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_sensorGeographicMapCellPositionList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_CAPITAL_EVENT := CapitalEvent():jinit_CapitalEvent_1( Self )
   RETURN Self

METHOD jifaces() CLASS UnitLayer
   RETURN " BuildingEventListenerInterface TrackingEventListenerInterface " + ::AdvancedRTSGameLayer:jifaces()

    
METHOD jinit_UnitLayer_25(l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_vehicleProperties, l_healthInterface, l_maxResourceLoad, l_moveSoundInterface, l_waypointLayerInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_decalAnimationInterfaceFactoryInterface, l_resourceAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_direction, l_x, l_y, l_z, l_viewPosition) CLASS UnitLayer
        ::AdvancedRTSGameLayer:jinit_AdvancedRTSGameLayer_18( l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, WaypointRTSFormInput():jinit_WaypointRTSFormInput_2( l_groupInterface, .T. ), l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y, l_viewPosition )
        ::initFields_UnitLayer()
        ::setCollidableInferface_1( CollidableUnitBehavior():jinit_CollidableUnitBehavior_1( .T. ) )
        Self:f_waypointLayerInterfaceFactoryInterface := l_waypointLayerInterfaceFactoryInterface
        Self:f_maxResourceLoad := l_maxResourceLoad:shortValue_0()
        Self:f_moveSoundInterface := l_moveSoundInterface
        IF Features_jcls():getInstance_0():isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_DAMAGE_FLOATERS )
            Self:f_damageFloaters := PtsDamageFloaters():jinit_PtsDamageFloaters_1( Self )
            Self:f_damageFloatersPaintableInterface := Self:f_damageFloaters
        ELSE
            Self:f_damageFloatersPaintableInterface := NullPaintable_jcls():getInstance_0()
            Self:f_damageFloaters := DamageFloaters():jinit_DamageFloaters_0()
        ENDIF
        IF Features_jcls():getInstance_0():isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_HEALTH_BARS )
            Self:f_healthBar := HealthBar():jinit_HealthBar_4( Self, ::getHealthInterface_0(), HealthBarTwodAnimation():jinit_HealthBarTwodAnimation_2( Self, BasicHudFactory_jcls():getInstance_0():f_BOTTOMLEFT ), JR_I32( - ( 1 ) ) )
        ELSE
            Self:f_healthBar := NullPaintable_jcls():getInstance_0()
        ENDIF
        Self:f_decalAnimation := l_decalAnimationInterfaceFactoryInterface:getInstance_1( 0 )
        Self:f_initResourceAnimation := l_resourceAnimationInterfaceFactoryInterface:getInstance_1( 0 )
        Self:f_initResourceAnimation:setFrameByDirection_1( l_direction )
        Self:f_decalAnimation:setFrameByDirection_1( l_direction )
        Self:f_rotationAnimationInterfaceP := Self:f_indexedButShouldBeRotationAnim_b6bfe62e77
        Self:f_rotationAnimationInterfaceP:setFrameByDirection_1( l_direction )
        ::setMaxLevel_1( 12 )
        Self:f_vehicleProperties := l_vehicleProperties
        Self:f_trackingEvent := TrackingEvent():jinit_TrackingEvent_1( Self )
        Self:f_initPathAnimation := PathAnimation():jinit_PathAnimation_2( Self, LinePathRelativeAnimation_jcls():getInstance_0() )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS UnitLayer
        ::AdvancedRTSGameLayer:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        Self:f_initPathAnimation:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
    RETURN NIL

    
METHOD updateWaypointBehavior_1(l_geographicMapInterface) CLASS UnitLayer
   LOCAL l_hashtable, l_features, l_waypoint
        l_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
        l_hashtable:put_2( Self:f_groupCommonFactory:f_ID, ::getGroupInterface_0() )
        l_hashtable:put_2( Layer_jcls():f_ID, Self )
        l_hashtable:put_2( AllBinaryGameLayerManager_jcls():f_ID, Self:f_allBinaryGameLayerManagerP )
        ::setWaypointBehavior_1( UnitWaypointBehavior2():jinit_UnitWaypointBehavior2_2( Self, Self:f_waypointLayerInterfaceFactoryInterface:getNextInstance_4( l_hashtable, Self:f_x, Self:f_y, Self:f_z ) ) )
        l_features := Features_jcls():getInstance_0()
        l_waypoint := IIF( J2MEUtil_jcls():isHTML_0(), MultipassNoCacheWaypoint():jinit_MultipassNoCacheWaypoint_2( Self, AttackSound_jcls():getInstance_0() ), NoCacheWaypoint():jinit_NoCacheWaypoint_2( Self, AttackSound_jcls():getInstance_0() ) )
        ::getWaypointBehavior_0():setWaypoint_1( l_waypoint )
        ::AdvancedRTSGameLayer:updateWaypointBehavior_1( l_geographicMapInterface )
        ::initRangeHack_0()
    RETURN NIL

    
METHOD construct_1(l_rtsPlayerLayerInterface) CLASS UnitLayer
        ::AdvancedRTSGameLayer:construct_1( l_rtsPlayerLayerInterface )
        TrackingEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
        WaypointEventHandlerFactory_jcls():getInstance_1( ::getGroupInterface_0()[ 1 ] ):addListenerInterface_1( ::getUnitWaypointBehavior_0() )
        BuildingEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
        ::getUnitWaypointBehavior_0():setCurrentPathGeographicMapCellPosition_1( ::getCurrentGeographicMapCellPosition_0() )
        ::updateSensorGeographicMapCellPositionList_0()
        ::getUnitWaypointBehavior_0():setLastPathGeographicMapCellPosition_1( ::getUnitWaypointBehavior_0():getCurrentPathGeographicMapCellPosition_0() )
    RETURN NIL

    
METHOD updateSensorGeographicMapCellPositionList_0() CLASS UnitLayer
   LOCAL l_currentGeographicMapCellPosition, l_sensorRange, l_geographicMapCompositeInterface, l_geographicMapInterface, l_tiledLayer, l_totalCells, l_geographicMapCellPositionFactory, l_column, l_row, l_lastColumn, l_lastRow, l_firstColumn, l_firstRow, l_index, jvforN105293, l_index2, jvforN105301, l_geographicMapCellPosition
        IF VisibleCellPositionsSingleton_jcls():getInstance_0():shouldProcess_0()
            l_currentGeographicMapCellPosition := ::getCurrentGeographicMapCellPosition_0()
            Self:f_sensorGeographicMapCellPositionList:clear_0()
            Self:f_sensorGeographicMapCellPositionList:add_1( l_currentGeographicMapCellPosition )
            l_sensorRange := JR_I32( Self:f_weaponRange * UnitLayer_jcls():f_SENSOR_RANGE_MULTIPLIER )
            l_geographicMapCompositeInterface := Self:f_allBinaryGameLayerManagerP
            l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
            l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
            l_totalCells := JR_IDiv( (JR_IDiv( l_sensorRange, l_tiledLayer:getCellHeight_0() )), 2 )
            l_geographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
            l_column := l_currentGeographicMapCellPosition:getColumn_0()
            l_row := l_currentGeographicMapCellPosition:getRow_0()
            l_lastColumn := JR_I32( l_column + l_totalCells )
            l_lastRow := JR_I32( l_row + l_totalCells )
            IF ( l_lastColumn > l_tiledLayer:getColumns_0() )
                l_lastColumn := l_tiledLayer:getColumns_0()
            ENDIF
            IF ( l_lastRow > l_tiledLayer:getRows_0() )
                l_lastRow := l_tiledLayer:getRows_0()
            ENDIF
            l_firstColumn := JR_I32( l_column - l_totalCells )
            l_firstRow := JR_I32( l_row - l_totalCells )
            IF ( l_firstColumn < 0 )
                l_firstColumn := 0
            ENDIF
            IF ( l_firstRow < 0 )
                l_firstRow := 0
            ENDIF
            l_index := JR_I32( l_lastColumn - 1 )
            jvforN105293 := .T.
            DO WHILE IIF( jvforN105293, ( jvforN105293 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= l_firstColumn ) )
                l_index2 := JR_I32( l_lastRow - 1 )
                jvforN105301 := .T.
                DO WHILE IIF( jvforN105301, ( jvforN105301 := .F., .T. ), ( l_index2--, .T. ) ) .AND. ( ( l_index2 >= l_firstRow ) )
                    l_geographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( l_index, l_index2 )
                    IF ( ! Self:f_sensorGeographicMapCellPositionList:contains_1( l_geographicMapCellPosition ) )
                        Self:f_sensorGeographicMapCellPositionList:add_1( l_geographicMapCellPosition )
                    ENDIF
                ENDDO
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD getSensorGeographicMapCellPositionList_0() CLASS UnitLayer
        RETURN Self:f_sensorGeographicMapCellPositionList

    
METHOD select_0() CLASS UnitLayer
        Self:f_pathAnimation := Self:f_initPathAnimation
        ::AdvancedRTSGameLayer:select_0()
    RETURN NIL

    
METHOD deselect_0() CLASS UnitLayer
        Self:f_pathAnimation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
        ::AdvancedRTSGameLayer:deselect_0()
    RETURN NIL

    
METHOD setSelected_1(l_selected) CLASS UnitLayer
        ::AdvancedRTSGameLayer:setSelected_1( l_selected )
        IF l_selected
            IF Self:f_debug
                Self:f_rtsLogHelper := RTSLayerSelectedLogHelper_jcls():getInstance_0()
            ENDIF
            Self:f_rtsLayer2LogHelper := RTSLayer2SelectedLogHelper_jcls():getInstance_0()
        ELSE
            IF Self:f_debug
                Self:f_rtsLogHelper := RTSLayerLogHelper_jcls():getInstance_0()
            ENDIF
            Self:f_rtsLayer2LogHelper := RTSLayer2LogHelper_jcls():getInstance_0()
        ENDIF
    RETURN NIL

    
METHOD setClosestGeographicMapCellHistory_1(l_pathsList) CLASS UnitLayer
   LOCAL l_closestIndex, l_shortestDistance, l_currentDistance, l_index, jvforN106332, l_geographicMapCellPositionBasicArrayList, l_geographicMapCellPosition
        Self:f_rtsLogHelper:setClosestGeographicMapCellHistory_2( Self, l_pathsList )
        l_closestIndex := JR_I32( - ( 1 ) )
        l_shortestDistance := Integer_jcls():f_MAX_VALUE
        l_currentDistance := Integer_jcls():f_MAX_VALUE
        l_index := JR_I32( l_pathsList:size_0() - 1 )
        jvforN106332 := .T.
        DO WHILE IIF( jvforN106332, ( jvforN106332 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_geographicMapCellPositionBasicArrayList := l_pathsList:get_1( l_index )
            l_geographicMapCellPosition := l_geographicMapCellPositionBasicArrayList:get_1( JR_I32( l_geographicMapCellPositionBasicArrayList:size_0() - 1 ) )
            l_currentDistance := Self:f_layerDistanceUtil:getDistanceAt_2( Self, l_geographicMapCellPosition:getMidPoint_0() )
            IF ( l_currentDistance < l_shortestDistance )
                l_shortestDistance := l_currentDistance
                l_closestIndex := l_index
            ENDIF
        ENDDO
        IF ( l_closestIndex >= 0 )
            l_geographicMapCellPositionBasicArrayList := l_pathsList:get_1( l_closestIndex )
            l_geographicMapCellPosition := l_geographicMapCellPositionBasicArrayList:get_1( 0 )
            ::teleportTo_1( l_geographicMapCellPosition )
        ENDIF
    RETURN NIL

    
METHOD init_2(l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList) CLASS UnitLayer
        l_geographicMapCellHistory:trackAll_1( l_geographicMapCellPositionBasicArrayList )
    RETURN NIL

    
METHOD onMovement_1(l_trackingEvent) CLASS UnitLayer
   LOCAL l_layerInterface, jvcN107131, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_layerInterface := l_trackingEvent:getLayerInterface_0()
            IF ( ! JR_Eq( l_layerInterface:getGroupInterface_0()[ 1 ], ::getGroupInterface_0()[ 1 ] ) )
                ::getUnitWaypointBehavior_0():getPossibleTargetList_0():add_1( l_layerInterface )
                l_layerInterface:onMovementFound_1( ::getTrackingEvent_0() )
            ENDIF
        RECOVER USING jvcN107131
            IF ValType( jvcN107131 ) != "C"
                jvcN107131 := JR_Caught( jvcN107131 )
                IF JR_InstanceOf( jvcN107131, "Exception" )
                l_e := jvcN107131
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onMovement", l_e )
                ELSE
                    Break( jvcN107131 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onMovementFound_1(l_trackingEvent) CLASS UnitLayer
   LOCAL l_layerInterface
        l_layerInterface := l_trackingEvent:getLayerInterface_0()
        IF ( ! JR_Eq( l_layerInterface:getGroupInterface_0()[ 1 ], ::getGroupInterface_0()[ 1 ] ) )
            ::getUnitWaypointBehavior_0():getPossibleTargetList_0():add_1( l_layerInterface )
        ENDIF
    RETURN NIL

    
METHOD initRangeHack_0() CLASS UnitLayer
   LOCAL l_basicWeaponPart, l_weaponProperties, l_sensorRange
        l_basicWeaponPart := ::getPartInterfaceArray_0()[ 1 ]
        l_weaponProperties := l_basicWeaponPart:getWeaponProperties_0()
        Self:f_weaponRange := l_weaponProperties:getRange_0()
        Self:f_initRangeAnimation := AdjustedCircleAnimation_jcls():createW_4( Self:f_weaponRange, Self:f_weaponRange, ::getWidth_0(), Self:f_basicColorFactory:f_GREEN )
        l_sensorRange := JR_I32( Self:f_weaponRange * UnitLayer_jcls():f_SENSOR_RANGE_MULTIPLIER )
        Self:f_initSensorRangeAnimation := AdjustedCircleAnimation_jcls():createW_4( l_sensorRange, l_sensorRange, ::getWidth_0(), Self:f_basicColorFactory:f_RED )
        ::getUnitWaypointBehavior_0():initRange_1( Self:f_weaponRange )
        Self:f_fireTimeHelper:f_delay := (JR_I32( l_weaponProperties:getReloadTime_0() ))
    RETURN NIL

    
METHOD processBuiltTick_1(l_allBinaryLayerManager) CLASS UnitLayer
   LOCAL l_currentFrame, l_size
        IF ( ! ::getHealthInterface_0():isAlive_0() )
            IF ::isReadyForExplosion_0()
                l_currentFrame := Self:f_destroyAnimationInterface:getFrame_0()
                l_size := ( Self:f_destroyAnimationInterface:getSize_0() - 1 )
                IF ( l_currentFrame == l_size )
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
                ::setReadyForExplosion_1( .T. )
            ENDIF
        ELSE
            ::AdvancedRTSGameLayer:processBuiltTick_1( l_allBinaryLayerManager )
        ENDIF
        Self:f_captionAnimationHelper:tick_0()
        ::getUnitWaypointBehavior_0():processTick_1( l_allBinaryLayerManager )
    RETURN NIL

    
METHOD teleportTo_1(l_geographicMapCellPosition) CLASS UnitLayer
   LOCAL l_point
        l_point := l_geographicMapCellPosition:getMidPoint_0()
        ::setPosition_3( JR_I32( l_point:getX_0() - ::getHalfWidth_0() ), JR_I32( l_point:getY_0() - ::getHalfHeight_0() ), Self:f_z )
    RETURN NIL

    
METHOD getCurrentGeographicMapCellPosition_0() CLASS UnitLayer
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface, l_geographicMapCellPosition, l_raceTrackGeographicMap
        l_geographicMapCompositeInterface := Self:f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_geographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXY_2( ( Self:f_x + ::getHalfWidth_0() ), ( Self:f_y + ::getHalfHeight_0() ) )
        l_raceTrackGeographicMap := l_geographicMapInterface
        IF ( ! l_raceTrackGeographicMap:isValid_1( l_geographicMapCellPosition ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Position is not really on the map: " + JR_Str( l_geographicMapCellPosition ) ) ) ) )
        ENDIF
        RETURN l_geographicMapCellPosition

    
METHOD fire_2(l_layerManager, l_gameKeyEvent) CLASS UnitLayer
        IF Self:f_fireTimeHelper:isTimeTNT_0()
            ::fireAll_1( l_layerManager )
        ELSE
            ::reload_0()
        ENDIF
    RETURN NIL

    
METHOD left_0() CLASS UnitLayer
        Self:f_initResourceAnimation:previousRotation_0()
        Self:f_decalAnimation:previousRotation_0()
        Self:f_rotationAnimationInterfaceP:previousRotation_0()
    RETURN NIL

    
METHOD right_0() CLASS UnitLayer
        Self:f_initResourceAnimation:nextRotation_0()
        Self:f_decalAnimation:nextRotation_0()
        Self:f_rotationAnimationInterfaceP:nextRotation_0()
    RETURN NIL

    
METHOD down_0() CLASS UnitLayer
   LOCAL l_velocityProperties
        l_velocityProperties := ::getVehicleProperties_0():getVelocityProperties_0()
        IF ( ! l_velocityProperties:isOverXYMaxForwardVelocity_0() )
            ::accelerate_1( Self:f_decelerationBasicDecimal )
        ENDIF
    RETURN NIL

    
METHOD up_0() CLASS UnitLayer
   LOCAL l_velocityProperties
        l_velocityProperties := ::getVehicleProperties_0():getVelocityProperties_0()
        IF ( ! l_velocityProperties:isOverXYMaxForwardVelocity_0() )
            ::accelerate_1( Self:f_accelerationBasicDecimal )
        ENDIF
    RETURN NIL

    
METHOD initInputProcessors_0() CLASS UnitLayer
        Self:f_inputProcessorArray[ Canvas_jcls():f_RIGHT + 1 ] := SpecialRightGameInputProcessor():jinit_SpecialRightGameInputProcessor_1( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_LEFT + 1 ] := SpecialLeftGameInputProcessor():jinit_SpecialLeftGameInputProcessor_1( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_NUM0 + 1 ] := SpecialFireGameInputProcessor():jinit_SpecialFireGameInputProcessor_1( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_POUND + 1 ] := Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_NUM0 + 1 ]
        Self:f_inputProcessorArray[ Canvas_jcls():f_DOWN + 1 ] := SpecialDownGameInputProcessor():jinit_SpecialDownGameInputProcessor_1( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_UP + 1 ] := SpecialUpGameInputProcessor():jinit_SpecialUpGameInputProcessor_1( Self )
        ::AdvancedRTSGameLayer:initInputProcessors_0()
    RETURN NIL

    
METHOD processInput_1(l_layerManager) CLASS UnitLayer
   LOCAL l_list, l_size, l_index, jvforN110811, l_anyType, l_key
        l_list := ::getGameKeyEventList_0()
        l_size := l_list:size_0()
        l_index := 0
        jvforN110811 := .T.
        DO WHILE IIF( jvforN110811, ( jvforN110811 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := l_list:get_1( l_index )
            l_key := GameKeyEventUtil_jcls():getKey_1( l_anyType )
            Self:f_inputProcessorArray[ l_key + 1 ]:processEvent_2( l_layerManager, GameKeyEvent_jcls():f_NONE )
        ENDDO
        l_list:clear_0()
        ::groundFriction_0()
        ::move_0()
    RETURN NIL

    
METHOD accelerate_1(l_accelerate) CLASS UnitLayer
        ::getVehicleProperties_0():getVelocityProperties_0():addVelocityi_3( l_accelerate:getUnscaled_0(), Self:f_rotationAnimationInterfaceP:getAngleInfoP_0():getAngle_0(), 90 )
    RETURN NIL

    
METHOD fireAll_1(l_layerManager) CLASS UnitLayer
   LOCAL l_angleInfo, l_angle, l_salvoInterface
        l_angleInfo := Self:f_rotationAnimationInterfaceP:getAngleInfoP_0()
        l_angle := JR_D2I( (( l_angleInfo:getAngle_0() + Self:f_slightAngle )) )
        Self:f_hashtable:put_2( SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 1 ), SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( JR_D2I( AngleFactory_jcls():getInstance_0():getAt_1( l_angle ):getValue_0() ) ) )
        l_salvoInterface := ::getPartInterfaceArray_0()[ 1 ]
        l_salvoInterface:process_3( l_layerManager, JR_I16( l_angle ), JR_I16( 90 ) )
    RETURN NIL

    
METHOD downgrade_0() CLASS UnitLayer
        IF ( ::getLevel_0() > 1 )
            ::AdvancedRTSGameLayer:downgrade_0()
        ENDIF
    RETURN NIL

    
METHOD upgrade_0() CLASS UnitLayer
        ::AdvancedRTSGameLayer:upgrade_0()
        ::initRangeHack_0()
    RETURN NIL

    
METHOD groundFriction_0() CLASS UnitLayer
   LOCAL l_vehicleFrictionProperties
        l_vehicleFrictionProperties := ::getVehicleProperties_0():getVehicleFrictionProperties_0()
        ::getVehicleProperties_0():getVehicleFrictionProperties_0():friction_2( ::getVehicleProperties_0():getVelocityProperties_0(), l_vehicleFrictionProperties:getTireFrictionNominator_0() )
    RETURN NIL

    
METHOD trackTo_1(l_reason) CLASS UnitLayer
   LOCAL l_waypointBehaviorBase, l_nextUnvisitedPathGeographicMapCellPosition, l_point, l_dx, l_dy
        l_waypointBehaviorBase := Self:f_waypointBehaviorBase
        l_nextUnvisitedPathGeographicMapCellPosition := l_waypointBehaviorBase:getNextUnvisitedPathGeographicMa_af600ac84f()
        l_point := l_nextUnvisitedPathGeographicMapCellPosition:getMidPoint_0()
        l_dx := JR_I32( (JR_I32( ::getXP_0() + ::getHalfWidth_0() )) - l_point:getX_0() )
        l_dy := JR_I32( (JR_I32( ::getYP_0() + ::getHalfHeight_0() )) - l_point:getY_0() )
        Self:f_rtsLogHelper:trackTo_5( Self, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason )
        ::trackToDXY_2( l_dx, l_dy )
    RETURN NIL

    
METHOD trackToDXY_2(l_dx, l_dy) CLASS UnitLayer
   LOCAL l_angleOfTarget
        l_angleOfTarget := 0
        ::trackToDXYTargetAngle_3( l_dx, l_dy, l_angleOfTarget )
    RETURN NIL

    
METHOD turnTo_3(l_dx, l_dy, l_targetAngle) CLASS UnitLayer
   LOCAL l_waypointBehaviorBase, l_nextUnvisitedPathGeographicMapCellPosition, l_evading, l_angleInfo, l_angle, l_gameKeyEventFactory, l_deltaAngle2
        l_waypointBehaviorBase := Self:f_waypointBehaviorBase
        l_nextUnvisitedPathGeographicMapCellPosition := l_waypointBehaviorBase:getNextUnvisitedPathGeographicMa_af600ac84f()
        l_evading := .F.
        IF ( JR_Eq( ::getUnitWaypointBehavior_0():getSensorAction_0(), SensorActionFactory_jcls():getInstance_0():f_EVADE ) )
            Self:f_rtsLogHelper:evade_1( Self )
            l_evading := .T.
            l_targetAngle := JR_I32( l_targetAngle + 180 )
        ENDIF
        l_angleInfo := Self:f_rotationAnimationInterfaceP:getAngleInfoP_0()
        l_angle := FrameUtil_jcls():getInstance_0():adjustAngleToFrameAngle_1( JR_I32( l_angleInfo:getAngle_0() - 270 ) )
        Self:f_rtsLogHelper:turnTo_8( Self, l_dx, l_dy, l_angleInfo, l_angle, Self:f_movementAngle, l_evading, l_targetAngle )
        l_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
        IF ( ( l_dx == 0 ) .AND. ( l_dy == 0 ) )
            Self:f_rtsLogHelper:doneMoving_1( Self )
            RETURN .T.
        ELSEIF ( (JR_D2I( Self:f_movementAngle:getValue_0() )) == l_angle )
            IF ( ( l_dx > 0 ) .AND. ( JR_Eq( Self:f_movementAngle, Self:f_angleFactory:f_LEFT ) ) )
                Self:f_rtsLogHelper:movingLeft_1( Self )
                RETURN .F.
            ENDIF
            IF ( ( l_dx < 0 ) .AND. ( JR_Eq( Self:f_movementAngle, Self:f_angleFactory:f_RIGHT ) ) )
                Self:f_rtsLogHelper:movingRight_1( Self )
                RETURN .F.
            ENDIF
            IF ( ( l_dy > 0 ) .AND. ( JR_Eq( Self:f_movementAngle, Self:f_angleFactory:f_UP ) ) )
                Self:f_rtsLogHelper:movingUp_1( Self )
                RETURN .F.
            ENDIF
            IF ( ( l_dy < 0 ) .AND. ( JR_Eq( Self:f_movementAngle, Self:f_angleFactory:f_DOWN ) ) )
                Self:f_rtsLogHelper:movingDown_1( Self )
                RETURN .F.
            ENDIF
            Self:f_rtsLogHelper:currentMoveEnded_1( Self )
            IF ( ( JR_Eq( Self:f_movementAngle, Self:f_angleFactory:f_LEFT ) ) .OR. ( JR_Eq( Self:f_movementAngle, Self:f_angleFactory:f_RIGHT ) ) )
                ::handleDeltalY_2( l_dx, l_dy )
            ELSEIF ( ( JR_Eq( Self:f_movementAngle, Self:f_angleFactory:f_UP ) ) .OR. ( JR_Eq( Self:f_movementAngle, Self:f_angleFactory:f_DOWN ) ) )
                ::handleDeltalX_2( l_dx, l_dy )
            ENDIF
            RETURN .T.
        ELSE
            IF ( ! JR_Eq( l_nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
                IF ( ! JR_Eq( Self:f_steeringInsideGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition ) )
                    IF ( ( Math_jcls():abs_1( l_dx ) > Math_jcls():abs_1( l_dy ) ) .AND. ( l_dy != 0 ) )
                        ::handleDeltalY_2( l_dx, l_dy )
                    ELSEIF ( l_dx != 0 )
                        ::handleDeltalX_2( l_dx, l_dy )
                    ELSE
                        ::handleDeltalY_2( l_dx, l_dy )
                    ENDIF
                ENDIF
                l_deltaAngle2 := ( Self:f_movementAngle:getValue_0() - l_angle )
                IF ( l_deltaAngle2 > 0 )
                    Self:f_rtsLogHelper:rotateRight_1( Self )
                    ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_RIGHT ) )
                ELSE
                    Self:f_rtsLogHelper:rotateLeft_1( Self )
                    ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_LEFT ) )
                ENDIF
                RETURN .T.
            ELSE
                Self:f_rtsLogHelper:noRotation_1( Self )
            ENDIF
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD handleDeltalX_2(l_dx, l_dy) CLASS UnitLayer
   LOCAL l_waypointBehaviorBase, l_nextUnvisitedPathGeographicMapCellPosition
        l_waypointBehaviorBase := Self:f_waypointBehaviorBase
        l_nextUnvisitedPathGeographicMapCellPosition := l_waypointBehaviorBase:getNextUnvisitedPathGeographicMa_af600ac84f()
        IF ( l_dx > 0 )
            Self:f_movementAngle := Self:f_angleFactory:f_LEFT
            Self:f_steeringInsideGeographicMapCellPosition := l_nextUnvisitedPathGeographicMapCellPosition
        ELSE
            Self:f_movementAngle := Self:f_angleFactory:f_RIGHT
            Self:f_steeringInsideGeographicMapCellPosition := l_nextUnvisitedPathGeographicMapCellPosition
        ENDIF
        Self:f_rtsLogHelper:handle_2( Self, Self:f_movementAngle )
    RETURN NIL

    
METHOD handleDeltalY_2(l_dx, l_dy) CLASS UnitLayer
   LOCAL l_waypointBehaviorBase, l_nextUnvisitedPathGeographicMapCellPosition
        l_waypointBehaviorBase := Self:f_waypointBehaviorBase
        l_nextUnvisitedPathGeographicMapCellPosition := l_waypointBehaviorBase:getNextUnvisitedPathGeographicMa_af600ac84f()
        IF ( l_dy > 0 )
            Self:f_movementAngle := Self:f_angleFactory:f_UP
            Self:f_steeringInsideGeographicMapCellPosition := l_nextUnvisitedPathGeographicMapCellPosition
        ELSE
            Self:f_movementAngle := Self:f_angleFactory:f_DOWN
            Self:f_steeringInsideGeographicMapCellPosition := l_nextUnvisitedPathGeographicMapCellPosition
        ENDIF
        Self:f_rtsLogHelper:handle_2( Self, Self:f_movementAngle )
    RETURN NIL

    
METHOD trackToDXYTargetAngle_3(l_dx, l_dy, l_targetAngle) CLASS UnitLayer
   LOCAL l_list, l_index, jvforN115787, l_steeringVisitor, l_anyType
        l_list := ::getUnitWaypointBehavior_0():getSteeringVisitorList_0()
        IF ( l_list:size_0() > 0 )
            l_index := JR_I32( l_list:size_0() - 1 )
            jvforN115787 := .T.
            DO WHILE IIF( jvforN115787, ( jvforN115787 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_steeringVisitor := l_list:get_1( l_index )
                l_anyType := l_steeringVisitor:visit_1( Self )
                IF ( l_anyType == NIL )
                    l_list:removeAt_1( l_index )
                ENDIF
            ENDDO
            ::fireOrMove_0()
        ELSEIF ( ! ::turnTo_3( l_dx, l_dy, l_targetAngle ) )
            ::fireOrMove_0()
        ENDIF
    RETURN NIL

    
METHOD fireOrMove_0() CLASS UnitLayer
   LOCAL l_gameKeyEventFactory
        l_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
        IF ::getUnitWaypointBehavior_0():needToMove_0()
            Self:f_rtsLayer2LogHelper:steeringUp_1( Self )
            IF ( Self:f_showMoreCaptionStates .AND. ( ! Self:f_captionAnimationHelper:isShowing_0() ) )
                Self:f_captionAnimationHelper:update_2( UnitLayer_jcls():f_MOVE, Self:f_basicColorFactory:f_GREEN )
            ENDIF
            ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_UP ) )
        ELSE
            Self:f_captionAnimationHelper:update_2( CommonPhoneStrings_jcls():getInstance_0():f_FIRE, Self:f_basicColorFactory:f_RED )
            Self:f_rtsLayer2LogHelper:steeringFireOrStop_1( Self )
            ::allStop_0()
            ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_KEY_NUM0 ) )
            TrackingEventHandler_jcls():getInstance_0():fireEvent_1( ::getTrackingEvent_0() )
        ENDIF
    RETURN NIL

    
METHOD move_0() CLASS UnitLayer
   LOCAL l_velocityProperties, l_velocityXScaled, l_velocityYScaled, l_geographicMapCompositeInterface, l_geographicMapInterface, l_cellPosition, l_tiledLayer, l_tiledLayerUtil, l_x, l_y, l_allbinaryLayer, jvcN116793, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_velocityProperties := ::getVehicleProperties_0():getVelocityProperties_0()
            l_velocityXScaled := l_velocityProperties:getVelocityXBasicDecimalP_0():getScaled_0()
            l_velocityYScaled := l_velocityProperties:getVelocityYBasicDecimalP_0():getScaled_0()
            ::getUnitWaypointBehavior_0():move_0()
            IF ( ( l_velocityXScaled != 0 ) .OR. ( l_velocityYScaled != 0 ) )
                ::getUnitWaypointBehavior_0():setMoving_1( .T. )
                l_geographicMapCompositeInterface := Self:f_allBinaryGameLayerManagerP
                l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
                Self:f_layerPartialCellPositionsUtil:getAllDXY_5( l_geographicMapInterface, Self, JR_I32( l_velocityXScaled ), JR_I32( l_velocityYScaled ), UnitLayer_jcls():getPartialpositionlist_0() )
                l_cellPosition := DropCellPositionHistory_jcls():getInstance_0():getCellPositionWithDrop_1( UnitLayer_jcls():getPartialpositionlist_0() )
                IF ( JR_Eq( l_cellPosition, Self:f_cellPositionFactory:f_NONE ) )
                    l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
                    l_tiledLayerUtil := TiledLayerUtil_jcls():getInstance_0()
                    l_x := ( Self:f_x + JR_I32( l_velocityXScaled ) )
                    l_y := ( Self:f_y + JR_I32( l_velocityYScaled ) )
                    l_x := l_tiledLayerUtil:keepOnMapX_3( l_tiledLayer, l_x, ::getWidth_0() )
                    l_y := l_tiledLayerUtil:keepOnMapY_3( l_tiledLayer, l_y, ::getHeight_0() )
                    ::setPosition_3( l_x, l_y, Self:f_z )
                ELSE
                    l_allbinaryLayer := DropCellPositionHistory_jcls():getInstance_0():getLayerInterface_1( l_cellPosition )
                    ::getUnitWaypointBehavior_0():setMovingFromStopped_1( .F. )
                    ::getUnitWaypointBehavior_0():addBuildingChase_2( l_allbinaryLayer, l_cellPosition )
                ENDIF
            ENDIF
            IF ::getUnitWaypointBehavior_0():isMoving_0()
                TrackingEventHandler_jcls():getInstance_0():fireEvent_1( ::getTrackingEvent_0() )
            ELSE
                ::getUnitWaypointBehavior_0():setMovingFromStopped_1( .F. )
            ENDIF
            IF ( ::getUnitWaypointBehavior_0():isMovingFromStopped_0() .AND. ::isVisible_0() )
                SecondaryPlayerQueueFactory_jcls():getInstance_0():add_1( Self:f_moveSoundInterface )
            ENDIF
        RECOVER USING jvcN116793
            IF ValType( jvcN116793 ) != "C"
                jvcN116793 := JR_Caught( jvcN116793 )
                IF JR_InstanceOf( jvcN116793, "Exception" )
                l_e := jvcN116793
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"move", l_e )
                ELSE
                    Break( jvcN116793 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD allStop_0() CLASS UnitLayer
   LOCAL l_velocityProperties
        l_velocityProperties := ::getVehicleProperties_0():getVelocityProperties_0()
        l_velocityProperties:getVelocityXBasicDecimalP_0():setint_1( 0 )
        l_velocityProperties:getVelocityYBasicDecimalP_0():setint_1( 0 )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS UnitLayer
   LOCAL l_viewPosition, l_viewX, l_viewY
        IF ::isVisible_0()
            ::AdvancedRTSGameLayer:paint_1( l_graphics )
            l_viewPosition := ::getViewPosition_0()
            l_viewX := l_viewPosition:getX_0()
            l_viewY := l_viewPosition:getY_0()
            Self:f_decalAnimation:paintXY_3( l_graphics, l_viewX, l_viewY )
            Self:f_rangeAnimation:paintXY_3( l_graphics, l_viewX, l_viewY )
            Self:f_sensorRangeAnimation:paintXY_3( l_graphics, l_viewX, l_viewY )
            Self:f_damageFloatersPaintableInterface:paint_1( l_graphics )
            Self:f_healthBar:paint_1( l_graphics )
            Self:f_captionAnimationHelper:paintXY_3( l_graphics, l_viewX, l_viewY )
            Self:f_pathAnimation:paintXY_3( l_graphics, l_viewX, l_viewY )
            Self:f_resourceAnimation:paintXY_3( l_graphics, l_viewX, l_viewY )
        ENDIF
    RETURN NIL

    
METHOD onBuildingEvent_1(l_event) CLASS UnitLayer
   LOCAL l_buildingLayer
        l_buildingLayer := l_event:getRtsLayer_0()
        ::getUnitWaypointBehavior_0():moveAwayFromBuilding_1( l_buildingLayer )
    RETURN NIL

    
METHOD getVehicleProperties_0() CLASS UnitLayer
        RETURN Self:f_vehicleProperties

    
METHOD damage_2(l_damage, l_damageType) CLASS UnitLayer
        ::AdvancedRTSGameLayer:damage_2( l_damage, l_damageType )
        Self:f_damageFloaters:add_1( l_damage )
        IF ( l_damage > 0 )
            ::getHealthInterface_0():damage_1( l_damage )
        ENDIF
    RETURN NIL

    
METHOD getDamage_1(l_damageType) CLASS UnitLayer
        RETURN 0

    
METHOD setDestroyed_1(l_destroyed) CLASS UnitLayer
   LOCAL l_damage
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"setDestroyed" )
        ::AdvancedRTSGameLayer:setDestroyed_1( l_destroyed )
        IF ::isDestroyed_0()
            WaypointEventHandlerFactory_jcls():getInstance_1( ::getGroupInterface_0()[ 1 ] ):removeListener_1( ::getUnitWaypointBehavior_0() )
            TrackingEventHandler_jcls():getInstance_0():removeListener_1( Self )
            BuildingEventHandler_jcls():getInstance_0():removeListener_1( Self )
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

    
METHOD getLoad_0() CLASS UnitLayer
        RETURN Self:f_resourceLoad

    
METHOD clearResourceAnimation_0() CLASS UnitLayer
        Self:f_resourceAnimation := NullIndexedAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
    RETURN NIL

    
METHOD setLoad_1(l_resource) CLASS UnitLayer
        IF ( l_resource > 0 )
            Self:f_resourceAnimation := Self:f_initResourceAnimation
        ELSE
            ::clearResourceAnimation_0()
        ENDIF
        Self:f_resourceLoad := l_resource
    RETURN NIL

    
METHOD addLoad_1(l_resource) CLASS UnitLayer
        Self:f_resourceLoad := JR_I32( Self:f_resourceLoad + l_resource )
    RETURN NIL

    
METHOD handleCost_1(l_ownerLayer) CLASS UnitLayer
        IF ( ::getLoad_0() > 0 )
            Self:f_CAPITAL_EVENT:setValue_1( ::getLoad_0() )
            CapitalEventHandlerFactory_jcls():getInstance_1( l_ownerLayer:getGroupInterface_0()[ 1 ] ):fireEvent_1( Self:f_CAPITAL_EVENT )
            ::setLoad_1( 0 )
        ENDIF
    RETURN NIL

    
METHOD createHudPaintable_0() CLASS UnitLayer
   LOCAL l_rtsLayerHudPaintable
        l_rtsLayerHudPaintable := RTSLayerHudPaintable_jcls():getInstance_0()
        l_rtsLayerHudPaintable:setBasicColorP_1( Self:f_allBinaryGameLayerManagerP:getForegroundBasicColor_0() )
        l_rtsLayerHudPaintable:setRtsLayer_1( Self )
        RETURN l_rtsLayerHudPaintable

    
METHOD getHudPaintable_0() CLASS UnitLayer
   LOCAL l_rtsLayerHudPaintable
        l_rtsLayerHudPaintable := RTSLayerHudPaintable_jcls():getInstance_0()
        RETURN l_rtsLayerHudPaintable

    
METHOD getType_0() CLASS UnitLayer
        RETURN 1

    
METHOD getStaticType_0() CLASS UnitLayer_jstatics
        RETURN 1

    
METHOD getUnitWaypointBehavior_0() CLASS UnitLayer
        RETURN ::getWaypointBehavior_0()

    
METHOD getTrackingEvent_0() CLASS UnitLayer
        RETURN Self:f_trackingEvent

    
METHOD getCaptionAnimationHelper_0() CLASS UnitLayer
        RETURN Self:f_captionAnimationHelper

    
METHOD isSelfUpgradeable_0() CLASS UnitLayer
        RETURN .F.

    
METHOD getMaxResourceLoad_0() CLASS UnitLayer
        RETURN Self:f_maxResourceLoad

    
METHOD getPartialpositionlist_0() CLASS UnitLayer_jstatics
        RETURN UnitLayer_jcls():f_partialPositionList



