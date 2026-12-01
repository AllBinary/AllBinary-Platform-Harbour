// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayer INHERIT MultiPlayerGameLayer
   VAR f_debug INIT .F.
   VAR f_showMoreCaptionStates INIT .F.
   VAR f_inputProcessorArray
   VAR f_rtsLayer2LogHelper
   VAR f_waypointLogHelperP
   VAR f_waypoint2LogHelperP
   VAR f_waypointRunnableLogHelperP
   VAR f_rtsFormInput
   VAR f_verticleBuildAnimationInterface
   VAR f_rangeAnimation
   VAR f_initRangeAnimation
   VAR f_sensorRangeAnimation
   VAR f_initSensorRangeAnimation
   VAR f_baseAnimationInterface
   VAR f_buildFrameTimeHelper
   VAR f_buildAnimationInterface
   VAR f_animationInterface
   VAR f_initAnimationInterface
   VAR f_indexedButShouldBeRotationAnim_b6bfe62e77
   VAR f_emptyAnimationInterface
   VAR f_destroyAnimationInterface
   VAR f_fireTimeHelper
   VAR f_rootName
   VAR f_hashtable
   VAR f_BUILD_VALUE INIT 0
   VAR f_geographicMapCellPositionAreaBase
   VAR f_healthInterface
   VAR f_level INIT 0
   VAR f_maxLevel INIT 0
   VAR f_hackVerticleBuild INIT 0
   VAR f_slightAngle INIT 0
   VAR f_percentCompleteP INIT 0
   VAR f_destroyed INIT .F.
   VAR f_selected INIT .F.
   VAR f_rtsLayerUtil
   VAR f_layerDistanceUtil
   METHOD initFields_RTSLayer()
   METHOD jifaces()
   METHOD jinit_RTSLayer_16(l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y, l_viewPosition)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD updateWaypointBehavior_1(l_geographicMapInterface)
   METHOD construct_1(l_rtsPlayerLayerInterface)
   METHOD select_0()
   METHOD deselect_0()
   METHOD setSelected_1(l_selected)
   METHOD isSelected_0()
   METHOD getPercentComplete_0()
   METHOD getScrollSelectionForm_0()
   METHOD initInputProcessors_0()
   METHOD processBuiltTick_1(l_allBinaryLayerManager)
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD processInput_1(l_layerManager)
   METHOD reload_0()
   METHOD onMovement_1(l_trackingEvent)
   METHOD onMovementFound_1(l_trackingEvent)
   METHOD paint_1(l_graphics)
   METHOD damage_2(l_damage, l_damageType)
   METHOD getSourceId_0()
   METHOD downgrade_0()
   METHOD upgrade_0()
   METHOD isCompleted_0()
   METHOD build_0()
   METHOD isSelfUpgradeable_0()
   METHOD getCost_0()
   METHOD getDowngradeCost_0()
   METHOD getUpgradeCost_0()
   METHOD isUpgradeable_0()
   METHOD isDowngradeable_0()
   METHOD getLevel_0()
   METHOD setLevel_1(l_level)
   METHOD getVerticleBuildAnimationInterface_0()
   METHOD getAnimationInterface_0()
   METHOD setAnimationInterface_1(l_animationInterface)
   METHOD setTarget_1(l_targetGameLayer)
   METHOD createHudPaintable_0()
   METHOD getHudPaintable_0()
   METHOD getMaxLevel_0()
   METHOD setMaxLevel_1(l_maxLevel)
   METHOD getHealthInterface_0()
   METHOD setHealthInterface_1(l_healthInterface)
   METHOD getRTSFormInput_0()
   METHOD isDestroyed_0()
   METHOD setDestroyed_1(l_destroyed)
   METHOD getEndGeographicMapCellPositionList_0()
   METHOD getGeographicMapCellPositionArea_0()
   METHOD shouldHandleStartSameAsEnd_0()
   METHOD handleCost_1(l_ownerLayer)
   METHOD getWaypointBehavior_0()
   METHOD getParentLayer_0()
   METHOD getRTSLayer2LogHelper_0()
   METHOD getWaypointLogHelper_0()
   METHOD getWaypoint2LogHelper_0()
   METHOD getWaypointRunnableLogHelper_0()
   METHOD shouldAddWaypointFromBuilding_0()
   METHOD getCaptionAnimationHelper_0()
   METHOD isShowMoreCaptionStates_0()
   METHOD init_2(l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList)
   METHOD getCurrentGeographicMapCellPosition_0()
   METHOD getTopLeftGeographicMapCellPosition_0()
   METHOD getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition)
   METHOD setClosestGeographicMapCellHistory_1(l_pathsList)
   METHOD teleportTo_1(l_geographicMapCellPosition)
   METHOD setLoad_1(l_resource)
   METHOD getSurroundingGeographicMapCellP_bc9e72174c()
   METHOD trackTo_1(l_reason)
   METHOD trackToDXY_2(l_dx, l_dy)
   METHOD isWaypointListEmptyOrOnlyTargets_0()
   METHOD getTrackingEvent_0()
   METHOD buildingChase_2(l_allbinaryLayer, l_cellPosition)
   METHOD allStop_0()
   METHOD implmentsTickableInterface_0()
   METHOD implmentsGameInputInterface_0()
   METHOD getRootName_0()
   METHOD getRotationAnimationInterface_0()
   METHOD setFrame_1(l_index)
   METHOD setRotationAnimationInterface_1(l_rotationAnimationInterface)
ENDCLASS

CREATE CLASS RTSLayer_jstatics
   VAR f_id INIT 0
   VAR f_MAIN_INDEX INIT 0
   VAR f_SECONDARY_INDEX INIT 1
   METHOD jclinit()
   METHOD createSimulatedInstance_1(l_remoteInfo)
   METHOD getMinStaticType_0()
   METHOD getMaxStaticType_0()
   METHOD isRTSLayer_1(l_layerInterface)
ENDCLASS

FUNCTION RTSLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayer_jstatics
   RETURN Self

METHOD initFields_RTSLayer() CLASS RTSLayer
   RTSLayer_jcls()
    ::f_debug := .T.
    ::f_showMoreCaptionStates := Self:f_debug
    ::f_inputProcessorArray := JR_NewArray( InputFactory_jcls():getInstance_0():f_MAX, NIL )
    ::f_rtsLayer2LogHelper := RTSLayer2LogHelper_jcls():getInstance_0()
    ::f_waypointLogHelperP := WaypointLogHelper_jcls():getInstance_0()
    ::f_waypoint2LogHelperP := Waypoint2LogHelper_jcls():getInstance_0()
    ::f_waypointRunnableLogHelperP := WaypointRunnableLogHelper_jcls():getInstance_0()
    ::f_buildFrameTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 50 )
    ::f_fireTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 700 )
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
    ::f_BUILD_VALUE := 63
    ::f_healthInterface := Health_jcls():f_NULL_HEALTH
    ::f_level := 1
    ::f_maxLevel := 1
    ::f_hackVerticleBuild := Self:f_BUILD_VALUE
    ::f_slightAngle := 0
    ::f_destroyed := .F.
    ::f_selected := .F.
    ::f_rtsLayerUtil := RTSLayerUtil_jcls():getInstance_0()
    ::f_layerDistanceUtil := LayerDistanceUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS RTSLayer
   RETURN " TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface " + ::MultiPlayerGameLayer:jifaces()

    
METHOD createSimulatedInstance_1(l_remoteInfo) CLASS RTSLayer_jstatics
   LOCAL l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceF_2f47b6ed76
        l_nullAnimationInterfaceFactoryInterface := NullAnimationFactory_jcls():getFactoryInstance_0()
        l_nullIndexedAnimationInterfaceF_2f47b6ed76 := NullIndexedAnimationFactory_jcls():getFactoryInstance_0()
        RETURN RTSLayer():jinit_RTSLayer_16( RemoteInfo_jcls():f_REMOTE_INFO, GroupFactory_jcls():getInstance_0():f_NULL_GROUP_ARRAY, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Health_jcls():f_NULL_HEALTH, NullRTSFormInputFactory_jcls():getInstance_0(), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceF_2f47b6ed76, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceF_2f47b6ed76, NullIndexedAnimationFactory_jcls():getFactoryInstance_0(), RectangleFactory_jcls():f_SINGLETON, 0, 0, TileLayerPositionIntoViewPosition():jinit_TileLayerPositionIntoViewPosition_0() )

    
METHOD jinit_RTSLayer_16(l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfac_975c0d4e16, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y, l_viewPosition) CLASS RTSLayer
   LOCAL l_animation
        ::MultiPlayerGameLayer:jinit_MultiPlayerGameLayer_5( l_remoteInfo, l_groupInterface, l_name, l_rectangle, l_viewPosition )
        ::initFields_RTSLayer()
        ::initInputProcessors_0()
        Self:f_rootName := l_rootName
        Self:f_healthInterface := l_healthInterface
        Self:f_rtsFormInput := l_rtsFormInput
        ::setPosition_3( l_x, l_y, Self:f_z )
        Self:f_verticleBuildAnimationInterface := l_verticleBuildAnimationInterfac_975c0d4e16:getInstance_1( 0 )
        Self:f_buildAnimationInterface := l_buildAnimationInterfaceFactoryInterface:getInstance_1( 0 )
        Self:f_baseAnimationInterface := l_baseAnimationInterfaceFactoryInterface:getInstance_1( 0 )
        Self:f_emptyAnimationInterface := l_emptyAnimationInterfaceFactoryInterface:getInstance_1( 0 )
        Self:f_indexedButShouldBeRotationAnim_b6bfe62e77 := l_animationInterfaceFactoryInterface:getInstance_1( 0 )
        Self:f_initAnimationInterface := Self:f_indexedButShouldBeRotationAnim_b6bfe62e77
        Self:f_destroyAnimationInterface := l_proceduralAnimationInterfaceFa_7eaca79ff9:getInstanceAnimation_1( Self:f_indexedButShouldBeRotationAnim_b6bfe62e77 )
        l_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
        Self:f_rangeAnimation := l_animation
        Self:f_initRangeAnimation := l_animation
        Self:f_sensorRangeAnimation := l_animation
        Self:f_initSensorRangeAnimation := l_animation
        Self:f_animationInterface := Self:f_initAnimationInterface
        Self:f_geographicMapCellPositionAreaBase := GeographicMapCellPositionArea():jinit_GeographicMapCellPositionArea_1( Self )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS RTSLayer
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface, l_tiledLayer, l_viewPosition2
        ::MultiPlayerGameLayer:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        l_geographicMapCompositeInterface := Self:f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_viewPosition2 := ::getViewPosition_0()
        l_viewPosition2:setTiledLayer_1( l_tiledLayer )
        ::updateWaypointBehavior_1( l_geographicMapInterface )
    RETURN NIL

    
METHOD updateWaypointBehavior_1(l_geographicMapInterface) CLASS RTSLayer
        Self:f_geographicMapCellPositionAreaBase:update_1( l_geographicMapInterface )
    RETURN NIL

    
METHOD construct_1(l_rtsPlayerLayerInterface) CLASS RTSLayer
        ViewPositionEventHandler_jcls():getInstance_0():addListener_1( Self )
        Self:f_animationInterface := Self:f_buildAnimationInterface
        Self:f_hackVerticleBuild := 0
    RETURN NIL

    
METHOD select_0() CLASS RTSLayer
        Self:f_rangeAnimation := Self:f_initRangeAnimation
        Self:f_sensorRangeAnimation := Self:f_initSensorRangeAnimation
        ::setSelected_1( .T. )
    RETURN NIL

    
METHOD deselect_0() CLASS RTSLayer
   LOCAL l_animation
        l_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
        Self:f_rangeAnimation := l_animation
        Self:f_sensorRangeAnimation := l_animation
        ::setSelected_1( .F. )
    RETURN NIL

    
METHOD setSelected_1(l_selected) CLASS RTSLayer
        Self:f_selected := l_selected
    RETURN NIL

    
METHOD isSelected_0() CLASS RTSLayer
        RETURN Self:f_selected

    
METHOD getPercentComplete_0() CLASS RTSLayer
        RETURN Self:f_percentCompleteP

    
METHOD getScrollSelectionForm_0() CLASS RTSLayer
        RETURN ScrollSelectionForm_jcls():getNullScrollSelectionForm_0()

    
METHOD initInputProcessors_0() CLASS RTSLayer
        GameInputProcessorUtil_jcls():init_1( Self:f_inputProcessorArray )
    RETURN NIL

    
METHOD processBuiltTick_1(l_allBinaryLayerManager) CLASS RTSLayer
        Self:f_animationInterface := Self:f_indexedButShouldBeRotationAnim_b6bfe62e77
    RETURN NIL

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS RTSLayer
   LOCAL jvcN89352, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isCompleted_0()
                ::processBuiltTick_1( l_allBinaryLayerManager )
            ELSE
                ::build_0()
            ENDIF
        RECOVER USING jvcN89352
            IF ValType( jvcN89352 ) != "C"
                jvcN89352 := JR_Caught( jvcN89352 )
                IF JR_InstanceOf( jvcN89352, "Exception" )
                l_e := jvcN89352
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"processTick", l_e )
                ELSE
                    Break( jvcN89352 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processInput_1(l_layerManager) CLASS RTSLayer
    RETURN NIL

    
METHOD reload_0() CLASS RTSLayer
    RETURN NIL

    
METHOD onMovement_1(l_trackingEvent) CLASS RTSLayer
    RETURN NIL

    
METHOD onMovementFound_1(l_trackingEvent) CLASS RTSLayer
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS RTSLayer
   LOCAL l_viewPosition, l_viewX, l_viewY
        ::MultiPlayerGameLayer:paintFirst_1( l_graphics )
        l_viewPosition := ::getViewPosition_0()
        l_viewX := l_viewPosition:getX_0()
        l_viewY := l_viewPosition:getY_0()
        ::getAnimationInterface_0():paintXY_3( l_graphics, l_viewX, l_viewY )
    RETURN NIL

    
METHOD damage_2(l_damage, l_damageType) CLASS RTSLayer
    RETURN NIL

    
METHOD getSourceId_0() CLASS RTSLayer
        RETURN RTSLayer_jcls():f_id

    
METHOD downgrade_0() CLASS RTSLayer
        Self:f_rtsLayerUtil:downgrade_1( Self )
    RETURN NIL

    
METHOD upgrade_0() CLASS RTSLayer
        Self:f_rtsLayerUtil:upgrade_1( Self )
    RETURN NIL

    
METHOD isCompleted_0() CLASS RTSLayer
        IF ( Self:f_hackVerticleBuild < Self:f_BUILD_VALUE )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD build_0() CLASS RTSLayer
        IF Self:f_buildFrameTimeHelper:isTimeTNT_0()
            Self:f_animationInterface := Self:f_buildAnimationInterface
            Self:f_verticleBuildAnimationInterface:nextFrame_0()
            Self:f_hackVerticleBuild++
        ENDIF
        Self:f_percentCompleteP := JR_IDiv( JR_I32( 100 * Self:f_hackVerticleBuild ), Self:f_BUILD_VALUE )
        ::getHudPaintable_0():updateInfo_0()
    RETURN NIL

    
METHOD isSelfUpgradeable_0() CLASS RTSLayer
        RETURN .T.

    
METHOD getCost_0() CLASS RTSLayer
        RETURN Self:f_rtsLayerUtil:getCost_1( Self )

    
METHOD getDowngradeCost_0() CLASS RTSLayer
        RETURN Self:f_rtsLayerUtil:getDowngradeCost_1( Self )

    
METHOD getUpgradeCost_0() CLASS RTSLayer
        RETURN Self:f_rtsLayerUtil:getUpgradeCost_1( Self )

    
METHOD isUpgradeable_0() CLASS RTSLayer
        IF ( ::getLevel_0() < ::getMaxLevel_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isDowngradeable_0() CLASS RTSLayer
        IF ( ::getLevel_0() > 1 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getLevel_0() CLASS RTSLayer
        RETURN Self:f_level

    
METHOD setLevel_1(l_level) CLASS RTSLayer
        Self:f_level := l_level
    RETURN NIL

    
METHOD getVerticleBuildAnimationInterface_0() CLASS RTSLayer
        RETURN Self:f_verticleBuildAnimationInterface

    
METHOD getAnimationInterface_0() CLASS RTSLayer
        RETURN Self:f_animationInterface

    
METHOD setAnimationInterface_1(l_animationInterface) CLASS RTSLayer
        Self:f_animationInterface := l_animationInterface
    RETURN NIL

    
METHOD setTarget_1(l_targetGameLayer) CLASS RTSLayer
   LOCAL l_anotherTargetDistance, l_waypointBehaviorBase
        l_anotherTargetDistance := Self:f_layerDistanceUtil:getDistance_2( Self, l_targetGameLayer )
        l_waypointBehaviorBase := ::getWaypointBehavior_0()
        l_waypointBehaviorBase:setTargetWithDistance_2( l_targetGameLayer, l_anotherTargetDistance )
    RETURN NIL

    
METHOD createHudPaintable_0() CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getHudPaintable_0() CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getMaxLevel_0() CLASS RTSLayer
        RETURN Self:f_maxLevel

    
METHOD setMaxLevel_1(l_maxLevel) CLASS RTSLayer
        Self:f_maxLevel := l_maxLevel
    RETURN NIL

    
METHOD getHealthInterface_0() CLASS RTSLayer
        RETURN Self:f_healthInterface

    
METHOD setHealthInterface_1(l_healthInterface) CLASS RTSLayer
        Self:f_healthInterface := l_healthInterface
    RETURN NIL

    
METHOD getRTSFormInput_0() CLASS RTSLayer
        RETURN Self:f_rtsFormInput

    
METHOD isDestroyed_0() CLASS RTSLayer
        RETURN Self:f_destroyed

    
METHOD setDestroyed_1(l_destroyed) CLASS RTSLayer
        Self:f_destroyed := l_destroyed
        IF ::isDestroyed_0()
            DestroyedLayerProcessor_jcls():getInstance_0():add_1( Self )
            ViewPositionEventHandler_jcls():getInstance_0():removeListener_1( Self )
        ENDIF
    RETURN NIL

    
METHOD getEndGeographicMapCellPositionList_0() CLASS RTSLayer
        RETURN Self:f_geographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList_0()

    
METHOD getGeographicMapCellPositionArea_0() CLASS RTSLayer
        RETURN Self:f_geographicMapCellPositionAreaBase

    
METHOD shouldHandleStartSameAsEnd_0() CLASS RTSLayer
        RETURN .T.

    
METHOD handleCost_1(l_ownerLayer) CLASS RTSLayer
    RETURN NIL

    
METHOD getWaypointBehavior_0() CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getParentLayer_0() CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getRTSLayer2LogHelper_0() CLASS RTSLayer
        RETURN Self:f_rtsLayer2LogHelper

    
METHOD getWaypointLogHelper_0() CLASS RTSLayer
        RETURN Self:f_waypointLogHelperP

    
METHOD getWaypoint2LogHelper_0() CLASS RTSLayer
        RETURN Self:f_waypoint2LogHelperP

    
METHOD getWaypointRunnableLogHelper_0() CLASS RTSLayer
        RETURN Self:f_waypointRunnableLogHelperP

    
METHOD shouldAddWaypointFromBuilding_0() CLASS RTSLayer
        RETURN .F.

    
METHOD getCaptionAnimationHelper_0() CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isShowMoreCaptionStates_0() CLASS RTSLayer
        RETURN Self:f_showMoreCaptionStates

    
METHOD init_2(l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList) CLASS RTSLayer
    RETURN NIL

    
METHOD getCurrentGeographicMapCellPosition_0() CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getTopLeftGeographicMapCellPosition_0() CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition) CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setClosestGeographicMapCellHistory_1(l_pathsList) CLASS RTSLayer
    RETURN NIL

    
METHOD teleportTo_1(l_geographicMapCellPosition) CLASS RTSLayer
    RETURN NIL

    
METHOD setLoad_1(l_resource) CLASS RTSLayer
    RETURN NIL

    
METHOD getSurroundingGeographicMapCellP_bc9e72174c() CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD trackTo_1(l_reason) CLASS RTSLayer
    RETURN NIL

    
METHOD trackToDXY_2(l_dx, l_dy) CLASS RTSLayer
    RETURN NIL

    
METHOD isWaypointListEmptyOrOnlyTargets_0() CLASS RTSLayer
        RETURN .F.

    
METHOD getTrackingEvent_0() CLASS RTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD buildingChase_2(l_allbinaryLayer, l_cellPosition) CLASS RTSLayer
        RETURN .F.

    
METHOD allStop_0() CLASS RTSLayer
    RETURN NIL

    
METHOD getMinStaticType_0() CLASS RTSLayer_jstatics
        RETURN 1

    
METHOD getMaxStaticType_0() CLASS RTSLayer_jstatics
        RETURN 4

    
METHOD isRTSLayer_1(l_layerInterface) CLASS RTSLayer_jstatics
        IF ( ( l_layerInterface:getType_0() >= RTSLayer_jcls():getMinStaticType_0() ) .AND. ( l_layerInterface:getType_0() <= RTSLayer_jcls():getMaxStaticType_0() ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD implmentsTickableInterface_0() CLASS RTSLayer
        RETURN .T.

    
METHOD implmentsGameInputInterface_0() CLASS RTSLayer
        RETURN .T.

    
METHOD getRootName_0() CLASS RTSLayer
        RETURN Self:f_rootName

    
METHOD getRotationAnimationInterface_0() CLASS RTSLayer
        RETURN Self:f_indexedButShouldBeRotationAnim_b6bfe62e77

    
METHOD setFrame_1(l_index) CLASS RTSLayer
        ::getRotationAnimationInterface_0():setFrame_1( l_index )
    RETURN NIL

    
METHOD setRotationAnimationInterface_1(l_rotationAnimationInterface) CLASS RTSLayer
        Self:f_indexedButShouldBeRotationAnim_b6bfe62e77 := l_rotationAnimationInterface
    RETURN NIL



