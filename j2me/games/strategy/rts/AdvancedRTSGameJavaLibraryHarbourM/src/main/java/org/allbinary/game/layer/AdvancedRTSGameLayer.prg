// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AdvancedRTSGameLayer INHERIT RTSLayer
   VAR f_shakeListener
   VAR f_vibration
   VAR f_duration INIT 0
   VAR f_parentLayer
   VAR f_waypointBehaviorBase
   METHOD initFields_AdvancedRTSGameLayer()
   METHOD jifaces()
   METHOD jinit_AdvancedRTSGameLayer_18(l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y, l_viewPosition)
   METHOD updateWaypointBehavior_1(l_geographicMapInterface)
   METHOD initVisibility_1(l_rtsPlayerLayerInterface)
   METHOD construct_1(l_rtsPlayerLayerInterface)
   METHOD setDestroyed_1(l_destroyed)
   METHOD getParentLayer_0()
   METHOD setParentLayer_1(l_parentLayer)
   METHOD getWaypointBehavior_0()
   METHOD setWaypointBehavior_1(l_unitWaypointHelper)
   METHOD getWaypointLogHelper_0()
   METHOD getWaypoint2LogHelper_0()
   METHOD getWaypointRunnableLogHelper_0()
   METHOD shouldAddWaypointFromBuilding_0()
   METHOD isWaypointListEmptyOrOnlyTargets_0()
   METHOD buildingChase_2(l_allbinaryLayer, l_cellPosition)
   MESSAGE getSurroundingGeographicMapCellP_bc9e72174c METHOD jm1()
   METHOD setSelected_1(l_selected)
   METHOD onDestroyed_1(l_destroyedEvent)
ENDCLASS

CREATE CLASS AdvancedRTSGameLayer_jstatics
   METHOD jclinit()
   METHOD createSimulated_0()
ENDCLASS

FUNCTION AdvancedRTSGameLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvancedRTSGameLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvancedRTSGameLayer_jstatics
   RETURN Self

METHOD initFields_AdvancedRTSGameLayer() CLASS AdvancedRTSGameLayer
   AdvancedRTSGameLayer_jcls()
    ::f_parentLayer := NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER
    ::f_waypointBehaviorBase := NullTickable_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AdvancedRTSGameLayer
   RETURN " DestroyedEventListenerInterface " + ::RTSLayer:jifaces()

    
METHOD createSimulated_0() CLASS AdvancedRTSGameLayer_jstatics
   LOCAL l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceF_2f47b6ed76
        l_nullAnimationInterfaceFactoryInterface := NullAnimationFactory_jcls():getFactoryInstance_0()
        l_nullIndexedAnimationInterfaceF_2f47b6ed76 := NullIndexedAnimationFactory_jcls():getFactoryInstance_0()
        RETURN AdvancedRTSGameLayer():jinit_AdvancedRTSGameLayer_18( RemoteInfo_jcls():f_REMOTE_INFO, NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER, AdvancedRTSProperties_jcls():createPropertiesSimulated_0(), GroupFactory_jcls():getInstance_0():f_NULL_GROUP_ARRAY, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Health_jcls():f_NULL_HEALTH, NullRTSFormInputFactory_jcls():getInstance_0(), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceF_2f47b6ed76, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceF_2f47b6ed76, NullIndexedAnimationFactory_jcls():getFactoryInstance_0(), RectangleFactory_jcls():f_SINGLETON, 0, 0, TileLayerPositionIntoViewPosition():jinit_TileLayerPositionIntoViewPosition_0() )

    
METHOD jinit_AdvancedRTSGameLayer_18(l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y, l_viewPosition) CLASS AdvancedRTSGameLayer
        ::RTSLayer:jinit_RTSLayer_16( l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y, l_viewPosition )
        ::initFields_AdvancedRTSGameLayer()
        ::setVisible_1( .F. )
        ::setWaypointBehavior_1( WaypointBehaviorBase():jinit_WaypointBehaviorBase_0() )
        Self:f_shakeListener := l_advancedRTSProperties:f_shakeListener
        Self:f_vibration := l_advancedRTSProperties:f_vibration
        Self:f_duration := l_advancedRTSProperties:f_duration
        ::setParentLayer_1( l_parentLayer )
   RETURN Self

    
METHOD updateWaypointBehavior_1(l_geographicMapInterface) CLASS AdvancedRTSGameLayer
        ::RTSLayer:updateWaypointBehavior_1( l_geographicMapInterface )
        ::getWaypointBehavior_0():getWaypoint_0():setAllBinaryGameLayerManager_1( Self:f_allBinaryGameLayerManagerP )
    RETURN NIL

    
METHOD initVisibility_1(l_rtsPlayerLayerInterface) CLASS AdvancedRTSGameLayer
   LOCAL l_advancedRTSPlayerLayerInterface
        l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
        IF ( l_advancedRTSPlayerLayerInterface:isLocalPlayer_0() .OR. ( JR_Eq( l_advancedRTSPlayerLayerInterface:getGameType_0(), GameTypeFactory_jcls():getInstance_0():f_BOT ) ) )
            ::setVisible_1( .T. )
        ELSE
            ::setVisible_1( .F. )
        ENDIF
    RETURN NIL

    
METHOD construct_1(l_rtsPlayerLayerInterface) CLASS AdvancedRTSGameLayer
        ::RTSLayer:construct_1( l_rtsPlayerLayerInterface )
        ::initVisibility_1( l_rtsPlayerLayerInterface )
        BuildingEventHandler_jcls():getInstance_0():addListenerInterface_1( ::getWaypointBehavior_0():getWaypoint_0() )
    RETURN NIL

    
METHOD setDestroyed_1(l_destroyed) CLASS AdvancedRTSGameLayer
        ::RTSLayer:setDestroyed_1( l_destroyed )
        IF ::isDestroyed_0()
            BuildingEventHandler_jcls():getInstance_0():removeListener_1( ::getWaypointBehavior_0():getWaypoint_0() )
            BuildingEventHandler_jcls():getInstance_0():removeListener_1( Self )
            DestroyedEventHandler_jcls():getInstance_0():addListener_1( Self )
            RTSLayerUtil_jcls():getInstance_0():destroyAndClear_1( ::getWaypointBehavior_0():getOwnedWaypointList_0() )
        ENDIF
    RETURN NIL

    
METHOD getParentLayer_0() CLASS AdvancedRTSGameLayer
        RETURN Self:f_parentLayer

    
METHOD setParentLayer_1(l_parentLayer) CLASS AdvancedRTSGameLayer
        Self:f_parentLayer := l_parentLayer
    RETURN NIL

    
METHOD getWaypointBehavior_0() CLASS AdvancedRTSGameLayer
        RETURN Self:f_waypointBehaviorBase

    
METHOD setWaypointBehavior_1(l_unitWaypointHelper) CLASS AdvancedRTSGameLayer
        Self:f_waypointBehaviorBase := l_unitWaypointHelper
    RETURN NIL

    
METHOD getWaypointLogHelper_0() CLASS AdvancedRTSGameLayer
        RETURN Self:f_waypointLogHelperP

    
METHOD getWaypoint2LogHelper_0() CLASS AdvancedRTSGameLayer
        RETURN Self:f_waypoint2LogHelperP

    
METHOD getWaypointRunnableLogHelper_0() CLASS AdvancedRTSGameLayer
        RETURN Self:f_waypointRunnableLogHelperP

    
METHOD shouldAddWaypointFromBuilding_0() CLASS AdvancedRTSGameLayer
   LOCAL l_parentAdvancedRTSGameLayer
        IF ( ! JR_Eq( Self:f_parentLayer, NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER ) )
            l_parentAdvancedRTSGameLayer := Self:f_parentLayer
            IF ( ! JR_Eq( l_parentAdvancedRTSGameLayer:getType_0(), 1 ) )
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD isWaypointListEmptyOrOnlyTargets_0() CLASS AdvancedRTSGameLayer
        IF ( ::getType_0() != 1 )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD buildingChase_2(l_allbinaryLayer, l_cellPosition) CLASS AdvancedRTSGameLayer
   LOCAL l_geographicMapCellPosition, l_buildingDirection, l_angleInfo, l_angle, l_gameKeyEventFactory
        l_geographicMapCellPosition := ::getCurrentGeographicMapCellPosition_0()
        l_buildingDirection := GeographicMapDirectionUtil_jcls():getInstance_0():getDirectionFromCellPositionToAd_ccbf9125be( l_geographicMapCellPosition, l_cellPosition )
        l_angleInfo := ::getRotationAnimationInterface_0():getAngleInfoP_0()
        l_angle := FrameUtil_jcls():getInstance_0():adjustAngleToFrameAngle_1( JR_I32( l_angleInfo:getAngle_0() + 90 ) )
        l_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
        IF ( JR_Eq( l_buildingDirection, DirectionFactory_jcls():getInstance_0():f_UP ) )
            Self:f_rtsLayer2LogHelper:buildingAbove_1( Self )
            IF ( ( l_angle > 180 ) .AND. ( l_angle < 360 ) )
                Self:f_rtsLayer2LogHelper:buildingChaseLeft_2( Self, l_angle )
                ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_LEFT ) )
                IF ( l_angle <= 190 )
                    RETURN .T.
                ENDIF
            ELSE
                Self:f_rtsLayer2LogHelper:buildingChaseRight_2( Self, l_angle )
                ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_RIGHT ) )
                IF ( l_angle >= 170 )
                    RETURN .T.
                ENDIF
            ENDIF
        ELSEIF ( JR_Eq( l_buildingDirection, DirectionFactory_jcls():getInstance_0():f_DOWN ) )
            Self:f_rtsLayer2LogHelper:buildingDown_1( Self )
            IF ( ( l_angle > 180 ) .AND. ( l_angle < 360 ) )
                Self:f_rtsLayer2LogHelper:buildingChaseLeft_2( Self, l_angle )
                ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_RIGHT ) )
                IF ( l_angle > 315 )
                    RETURN .T.
                ENDIF
            ELSE
                Self:f_rtsLayer2LogHelper:buildingChaseRight_2( Self, l_angle )
                ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_LEFT ) )
                IF ( l_angle < 45 )
                    RETURN .T.
                ENDIF
            ENDIF
        ELSEIF ( JR_Eq( l_buildingDirection, DirectionFactory_jcls():getInstance_0():f_LEFT ) )
            Self:f_rtsLayer2LogHelper:buildingLeft_0()
            IF ( ( l_angle > 90 ) .AND. ( l_angle < 270 ) )
                Self:f_rtsLayer2LogHelper:buildingChaseDown_2( Self, l_angle )
                ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_LEFT ) )
                IF ( l_angle < 135 )
                    RETURN .T.
                ENDIF
            ELSE
                Self:f_rtsLayer2LogHelper:buildingChaseUp_2( Self, l_angle )
                ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_RIGHT ) )
                IF ( l_angle > 45 )
                    RETURN .T.
                ENDIF
            ENDIF
        ELSEIF ( JR_Eq( l_buildingDirection, DirectionFactory_jcls():getInstance_0():f_RIGHT ) )
            Self:f_rtsLayer2LogHelper:buildingRight_0()
            IF ( ( l_angle > 90 ) .AND. ( l_angle < 270 ) )
                Self:f_rtsLayer2LogHelper:buildingChaseDown_2( Self, l_angle )
                ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_RIGHT ) )
                IF ( l_angle > 225 )
                    RETURN .T.
                ENDIF
            ELSE
                Self:f_rtsLayer2LogHelper:buildingChaseUp_2( Self, l_angle )
                ::getGameKeyEventList_0():add_1( l_gameKeyEventFactory:getInstanceForKey_2( Self, Canvas_jcls():f_LEFT ) )
                IF ( ( l_angle < 315 ) .AND. ( l_angle > 180 ) )
                    RETURN .T.
                ENDIF
            ENDIF
        ELSE
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD jm1() CLASS AdvancedRTSGameLayer
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        l_geographicMapCompositeInterface := Self:f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        Self:f_geographicMapCellPositionAreaBase:update_1( l_geographicMapInterface )
        RETURN Self:f_geographicMapCellPositionAreaBase:getSurroundingGeographicMapCellP_bc9e72174c()

    
METHOD setSelected_1(l_selected) CLASS AdvancedRTSGameLayer
        ::RTSLayer:setSelected_1( l_selected )
        IF Self:f_debug
            IF l_selected
                Self:f_waypointLogHelperP := WaypointSelectedLogHelper_jcls():getInstance_0()
                Self:f_waypoint2LogHelperP := Waypoint2SelectedLogHelper_jcls():getInstance_0()
                Self:f_waypointRunnableLogHelperP := WaypointRunnableSelectedLogHelper_jcls():getInstance_0()
            ELSE
                Self:f_waypointLogHelperP := WaypointLogHelper_jcls():getInstance_0()
                Self:f_waypoint2LogHelperP := Waypoint2LogHelper_jcls():getInstance_0()
                Self:f_waypointRunnableLogHelperP := WaypointRunnableLogHelper_jcls():getInstance_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD onDestroyed_1(l_destroyedEvent) CLASS AdvancedRTSGameLayer
   LOCAL l_layerInterface, l_waypoint, jvcN97750, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_layerInterface := l_destroyedEvent:getLayerInterface_0()
            IF ( JR_Eq( l_layerInterface, Self ) )
                DestroyedEventHandler_jcls():getInstance_0():removeListener_1( Self )
                l_waypoint := ::getWaypointBehavior_0():getWaypoint_0()
                l_waypoint:reset_0()
            ENDIF
        RECOVER USING jvcN97750
            IF ValType( jvcN97750 ) != "C"
                jvcN97750 := JR_Caught( jvcN97750 )
                IF JR_InstanceOf( jvcN97750, "Exception" )
                l_e := jvcN97750
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onDestroyed", l_e )
                ELSE
                    Break( jvcN97750 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



