// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS HumanRTSPlayerGameInput INHERIT RTSPlayerGameInput
   VAR f_isDragging INIT .F.
   VAR f_gameStateFactory
   VAR f_rectangleCollisionUtil
   VAR f_touchMotionGestureFactory
   VAR f_PRESSED
   VAR f_RELEASED
   VAR f_touchButtonsBuilderFactory
   VAR f_notYoursGameNotificationEvent
   VAR f_selectedRtsLayer
   VAR f_startPoint
   VAR f_endPoint
   VAR f_POSSIBLE
   VAR f_AT
   VAR f_METHOD
   VAR f_ADDING
   VAR f_SPACE
   VAR f_multiSelectPaintable
   METHOD initFields_HumanRTSPlayerGameInput()
   METHOD jifaces()
   METHOD jinit_HumanRTSPlayerGameInput_8(l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface, l_touchButtonsBuilderFactory)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD processDraggingMotionInput_1(l_layerManager)
   METHOD makeSelection_0()
   METHOD processSelectionBoxMotionInput_1(l_layerManager)
   METHOD processMotionInput_1(l_layerManager)
   METHOD setSelectedRtsFormInput_1(l_selectedRtsFormInput)
   METHOD updateFormForLayer_1(l_rtsLayer)
   METHOD updateForm_2(l_scrollSelectionForm, l_rtfFormInput)
   METHOD setSelectedRTSLayer_2(l_rtSLayer, l_geographicMapCellPosition)
   METHOD updatePaintable_0()
   METHOD paint_1(l_graphics)
   METHOD onMotionGestureEvent_1(l_motionGestureEvent)
   METHOD onScrolledMotionGestureEvent_1(l_motionGestureEvent)
   METHOD getSelectedRtsLayer_0()
   METHOD setSelectedRtsLayer_1(l_selectedRtsLayer)
ENDCLASS

CREATE CLASS HumanRTSPlayerGameInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HumanRTSPlayerGameInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HumanRTSPlayerGameInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HumanRTSPlayerGameInput_jstatics
   RETURN Self

METHOD initFields_HumanRTSPlayerGameInput() CLASS HumanRTSPlayerGameInput
   HumanRTSPlayerGameInput_jcls()
    ::f_isDragging := .F.
    ::f_gameStateFactory := GameStateFactory_jcls():getInstance_0()
    ::f_rectangleCollisionUtil := RectangleCollisionUtil_jcls():getInstance_0()
    ::f_touchMotionGestureFactory := TouchMotionGestureFactory_jcls():getInstance_0()
    ::f_PRESSED := Self:f_touchMotionGestureFactory:f_PRESSED
    ::f_RELEASED := Self:f_touchMotionGestureFactory:f_RELEASED
    ::f_selectedRtsLayer := CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
    ::f_startPoint := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
    ::f_endPoint := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
    ::f_POSSIBLE := e"Possible: "
    ::f_AT := e"At: "
    ::f_METHOD := e"makeSelection"
    ::f_ADDING := e"Adding: "
    ::f_SPACE := CommonSeps_jcls():getInstance_0():f_SPACE
    ::f_multiSelectPaintable := MultiSelectPaintable():jinit_MultiSelectPaintable_0()
   RETURN Self

METHOD jifaces() CLASS HumanRTSPlayerGameInput
   RETURN " BaseMotionGestureEventListener " + ::RTSPlayerGameInput:jifaces()

    
METHOD jinit_HumanRTSPlayerGameInput_8(l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface, l_touchButtonsBuilderFactory) CLASS HumanRTSPlayerGameInput
   LOCAL l_basicColorFactory
        ::RTSPlayerGameInput:jinit_RTSPlayerGameInput_7( l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface )
        ::initFields_HumanRTSPlayerGameInput()
        Self:f_touchButtonsBuilderFactory := l_touchButtonsBuilderFactory
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        Self:f_notYoursGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_NOT_YOURS, SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        BasicMotionGesturesHandler_jcls():getInstance_0():addListenerInterface_1( Self )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS HumanRTSPlayerGameInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        Self:f_notYoursGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
    RETURN NIL

    
METHOD processDraggingMotionInput_1(l_layerManager) CLASS HumanRTSPlayerGameInput
   LOCAL l_motionGestureEvent, l_motionGestureInput, l_rtsFormInput, l_point, l_previousRtsFormInput
        l_motionGestureEvent := ::getMotionGestureInputList_0():get_1( JR_I32( ::getMotionGestureInputList_0():size_0() - 1 ) )
        l_motionGestureInput := l_motionGestureEvent:getMotionGesture_0()
        l_rtsFormInput := ::getSelectedRtsFormInput_0()
        IF ( JR_Eq( l_motionGestureInput, Self:f_PRESSED ) )
            l_point := l_motionGestureEvent:getCurrentPoint_0()
            IF ::getRtsPlayerLayerInterface_0():getCurrentScrollSelectionForm_0():isInForm_1( l_point )
                Self:f_isDragging := l_rtsFormInput:processSticky_4( ::getSelectedRtsLayer_0(), ::getRtsPlayerLayerInterface_0(), l_layerManager, l_point )
            ENDIF
        ELSEIF ( JR_Eq( l_motionGestureInput, Self:f_RELEASED ) )
            l_point := l_motionGestureEvent:getCurrentPoint_0()
            IF ::getRtsPlayerLayerInterface_0():getCurrentScrollSelectionForm_0():isInForm_1( l_point )
                l_rtsFormInput:processAtPoint_4( ::getSelectedRtsLayer_0(), ::getRtsPlayerLayerInterface_0(), l_layerManager, l_point )
            ELSEIF l_rtsFormInput:isStickyItemSelected_0()
                l_previousRtsFormInput := l_rtsFormInput
                ::select_1( l_motionGestureEvent )
                ::getSelectedBuildingPlayerGameInput_0():selectAllPreselected_0()
                l_previousRtsFormInput:processAtPoint_4( ::getSelectedRtsLayer_0(), ::getRtsPlayerLayerInterface_0(), l_layerManager, l_point )
                ::getSelectedBuildingPlayerGameInput_0():deselectAllPreselected_0()
            ELSE
                ::select_1( l_motionGestureEvent )
            ENDIF
            l_rtsFormInput:setStickyItemSelected_1( .F. )
            l_rtsFormInput:setSelectedStickyItem_1( ABCustomItem_jcls():getNullInstance_0() )
            l_rtsFormInput:setSelectedStickyItemIndex_1( JR_I32( - ( 1 ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD makeSelection_0() CLASS HumanRTSPlayerGameInput
   LOCAL l_rtsLayerList, l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_stringBuffer, l_rtsLayer, l_index, jvforN100896, l_viewPosition, l_gameLayer, l_lastRTSLayer
        l_rtsLayerList := ::getRtsPlayerLayerInterface_0():getPlayerOwnedRTSLayers_0():f_rtsLayerList
        l_rectX1 := Self:f_startPoint:getX_0()
        l_rectY1 := Self:f_startPoint:getY_0()
        l_rectX2 := Self:f_endPoint:getX_0()
        l_rectY2 := Self:f_endPoint:getY_0()
        IF ( l_rectX1 > l_rectX2 )
            l_rectX2 := l_rectX1
            l_rectX1 := Self:f_endPoint:getX_0()
        ENDIF
        IF ( l_rectY1 > l_rectY2 )
            l_rectY2 := l_rectY1
            l_rectY1 := Self:f_endPoint:getY_0()
        ENDIF
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_AT )
        l_stringBuffer:appendint_1( l_rectX1 )
        l_stringBuffer:append_1( Self:f_SPACE )
        l_stringBuffer:appendint_1( l_rectY1 )
        l_stringBuffer:append_1( Self:f_SPACE )
        l_stringBuffer:appendint_1( l_rectX2 )
        l_stringBuffer:append_1( Self:f_SPACE )
        l_stringBuffer:appendint_1( l_rectY2 )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD )
        l_rtsLayer := NIL
        l_index := JR_I32( l_rtsLayerList:size_0() - 1 )
        jvforN100896 := .T.
        DO WHILE IIF( jvforN100896, ( jvforN100896 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rtsLayer := l_rtsLayerList:get_1( l_index )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_viewPosition := l_rtsLayer:getViewPosition_0()
            l_stringBuffer:append_1( Self:f_POSSIBLE )
            l_stringBuffer:append_1( l_rtsLayer:getName_0() )
            l_stringBuffer:append_1( Self:f_SPACE )
            l_stringBuffer:append_1( Self:f_AT )
            l_stringBuffer:appendint_1( (JR_I32( l_viewPosition:getX_0() + l_rtsLayer:getHalfWidth_0() )) )
            l_stringBuffer:append_1( Self:f_SPACE )
            l_stringBuffer:appendint_1( (JR_I32( l_viewPosition:getY_0() + l_rtsLayer:getHalfHeight_0() )) )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD )
            IF Self:f_rectangleCollisionUtil:isInside_6( l_rectX1, l_rectY1, l_rectX2, l_rectY2, JR_I32( l_viewPosition:getX_0() + l_rtsLayer:getHalfWidth_0() ), JR_I32( l_viewPosition:getY_0() + l_rtsLayer:getHalfHeight_0() ) )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_ADDING ):append_1( l_rtsLayer:getName_0() ):toString_0(), Self, Self:f_METHOD )
                l_rtsLayer:select_0()
                ::getSelectedBuildingPlayerGameInput_0():addSelectedRTSLayer_1( l_rtsLayer )
            ENDIF
        ENDDO
        l_gameLayer := ::getSelectedBuildingPlayerGameInput_0():getLastSelectedRtsLayer_0()
        IF ( ! JR_Eq( l_gameLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            l_lastRTSLayer := l_gameLayer
            IF ( ! JR_Eq( l_lastRTSLayer:getScrollSelectionForm_0(), ScrollSelectionForm_jcls():getNullScrollSelectionForm_0() ) )
                ::updateForm_2( l_lastRTSLayer:getScrollSelectionForm_0(), l_lastRTSLayer:getRTSFormInput_0() )
                ::setSelectedRtsLayer_1( l_lastRTSLayer )
            ENDIF
        ENDIF
        ::updatePaintable_0()
    RETURN NIL

    
METHOD processSelectionBoxMotionInput_1(l_layerManager) CLASS HumanRTSPlayerGameInput
   LOCAL l_index, jvforN102113, l_motionGestureEvent, l_motionGestureInput, l_point
        l_index := JR_I32( ::getMotionGestureInputList_0():size_0() - 1 )
        jvforN102113 := .T.
        DO WHILE IIF( jvforN102113, ( jvforN102113 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_motionGestureEvent := ::getMotionGestureInputList_0():get_1( l_index )
            l_motionGestureInput := l_motionGestureEvent:getMotionGesture_0()
            l_point := l_motionGestureEvent:getCurrentPoint_0()
            IF ( JR_Eq( l_motionGestureInput, Self:f_touchMotionGestureFactory:f_PRESSED ) )
                Self:f_startPoint := l_point
                Self:f_endPoint := l_point
            ELSEIF ( JR_Eq( l_motionGestureInput, Self:f_touchMotionGestureFactory:f_RELEASED ) )
                Self:f_endPoint := l_point
                ::makeSelection_0()
                Self:f_startPoint := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
                Self:f_endPoint := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
            ELSE
                Self:f_endPoint := l_point
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD processMotionInput_1(l_layerManager) CLASS HumanRTSPlayerGameInput
   LOCAL l_endDrag
        IF ( ::getMotionGestureInputList_0():size_0() > 0 )
            l_endDrag := ::processDraggingMotionInput_1( l_layerManager )
            IF ( ! Self:f_isDragging )
                ::processSelectionBoxMotionInput_1( l_layerManager )
            ENDIF
            IF l_endDrag
                Self:f_isDragging := .F.
            ENDIF
        ENDIF
        ::getMotionGestureInputList_0():clear_0()
    RETURN NIL

    
METHOD setSelectedRtsFormInput_1(l_selectedRtsFormInput) CLASS HumanRTSPlayerGameInput
   LOCAL l_logUtil
        l_logUtil := LogUtil_jcls():getInstance_0()
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_selectedRtsFormInput ) ):toString_0(), Self, e"setSelectedRtsFormInput" )
        ::RTSPlayerGameInput:setSelectedRtsFormInput_1( l_selectedRtsFormInput )
        ::setSelectedRtsLayer_1( CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() )
    RETURN NIL

    
METHOD updateFormForLayer_1(l_rtsLayer) CLASS HumanRTSPlayerGameInput
   LOCAL l_scrollSelectionForm
        l_scrollSelectionForm := l_rtsLayer:getScrollSelectionForm_0()
        IF ( ( ! JR_Eq( l_scrollSelectionForm, ScrollSelectionForm_jcls():getNullScrollSelectionForm_0() ) ) .AND. ( JR_Eq( ::getRtsPlayerLayerInterface_0():getGroupInterface_0()[ 1 ], l_rtsLayer:getGroupInterface_0()[ 1 ] ) ) )
            ::updateForm_2( l_scrollSelectionForm, l_rtsLayer:getRTSFormInput_0() )
            ::getSelectedBuildingPlayerGameInput_0():setSelectedRTSLayer_1( CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() )
            ::setSelectedRtsLayer_1( l_rtsLayer )
        ELSE
            ::getRtsPlayerLayerInterface_0():setCurrentScrollSelectionForm_1( ::getRtsPlayerLayerInterface_0():getBuildingScrollSelectionForm_0() )
            ::setSelectedRtsFormInput_1( ::getRtsPlayerLayerInterface_0():getRTSFormInput_0() )
            ::getSelectedBuildingPlayerGameInput_0():setSelectedRTSLayer_1( CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD updateForm_2(l_scrollSelectionForm, l_rtfFormInput) CLASS HumanRTSPlayerGameInput
        ::getRtsPlayerLayerInterface_0():setCurrentScrollSelectionForm_1( l_scrollSelectionForm )
        ::setSelectedRtsFormInput_1( l_rtfFormInput )
    RETURN NIL

    
METHOD setSelectedRTSLayer_2(l_rtSLayer, l_geographicMapCellPosition) CLASS HumanRTSPlayerGameInput
   LOCAL l_gameCanvas, l_endLevelTouchButtonsBuilder, l_endLevelNoBuildingSelectedTouc_31a59b6f88
        IF ( ( ! JR_Eq( l_rtSLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) .AND. ( ! JR_Eq( ::getRtsPlayerLayerInterface_0():getGroupInterface_0()[ 1 ], l_rtSLayer:getGroupInterface_0()[ 1 ] ) ) )
            ::getRtsPlayerLayerInterface_0():add_1( ErrorSound_jcls():getInstance_0() )
            GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_notYoursGameNotificationEvent )
            RETURN NIL
        ENDIF
        l_gameCanvas := ::getGameCanvas_0()
        IF ( ! JR_Eq( l_rtSLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            ::getRtsPlayerLayerInterface_0():add_1( SelectBuildingSound_jcls():getInstance_0() )
            l_rtsLayer := l_rtSLayer
            l_rtsLayer:select_0()
            ::updateFormForLayer_1( l_rtsLayer )
            IF ( JR_Eq( l_gameCanvas:getGameState_0(), Self:f_gameStateFactory:f_PLAYING_GAME_STATE ) )
                IF l_rtsLayer:isSelfUpgradeable_0()
                    l_gameCanvas:updateCurrentTouchInputFactory_1( RTSTouchButtonsBuilder():jinit_RTSTouchButtonsBuilder_0() )
                ELSE
                    l_gameCanvas:updateCurrentTouchInputFactory_1( NoBuildingSelectedTouchButtonsBuilder():jinit_NoBuildingSelectedTouchBut_72838a4d50() )
                ENDIF
            ELSE
                l_endLevelTouchButtonsBuilder := EndLevelTouchButtonsBuilder():jinit_EndLevelTouchButtonsBuilder_0()
                IF ( Self:f_touchButtonsBuilderFactory != NIL )
                    l_endLevelTouchButtonsBuilder:add_1( Self:f_touchButtonsBuilderFactory:getInstance_0() )
                ENDIF
                l_gameCanvas:updateCurrentTouchInputFactory_1( l_endLevelTouchButtonsBuilder )
            ENDIF
        ELSE
            Self:f_logUtil:putF_3( e"Set Player Default Form", Self, e"setSelectedRTSLayer" )
            ::getRtsPlayerLayerInterface_0():setCurrentScrollSelectionForm_1( ::getRtsPlayerLayerInterface_0():getBuildingScrollSelectionForm_0() )
            ::setSelectedRtsFormInput_1( ::getRtsPlayerLayerInterface_0():getRTSFormInput_0() )
            ::getSelectedBuildingPlayerGameInput_0():setSelectedRTSLayer_1( CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() )
            IF ( JR_Eq( l_gameCanvas:getGameState_0(), Self:f_gameStateFactory:f_PLAYING_GAME_STATE ) )
                l_gameCanvas:updateCurrentTouchInputFactory_1( NoBuildingSelectedTouchButtonsBuilder():jinit_NoBuildingSelectedTouchBut_72838a4d50() )
            ELSE
                l_endLevelNoBuildingSelectedTouc_31a59b6f88 := EndLevelNoBuildingSelectedTouchB_79776090bb():jinit_EndLevelNoBuildingSelected_e22204a7a7()
                IF ( Self:f_touchButtonsBuilderFactory != NIL )
                    l_endLevelNoBuildingSelectedTouc_31a59b6f88:add_1( Self:f_touchButtonsBuilderFactory:getInstance_0() )
                ENDIF
                l_gameCanvas:updateCurrentTouchInputFactory_1( l_endLevelNoBuildingSelectedTouc_31a59b6f88 )
            ENDIF
        ENDIF
        ::getSelectedRtsFormInput_0():setSelectedGeographicCellPosition_1( l_geographicMapCellPosition )
        ::getSelectedBuildingPlayerGameInput_0():setSelectedRTSLayer_1( l_rtSLayer )
        ::updatePaintable_0()
    RETURN NIL

    
METHOD updatePaintable_0() CLASS HumanRTSPlayerGameInput
   LOCAL l_list, l_geographicMapCompositeInterface, l_geographicMapInterface, l_rtsLayer
        l_list := ::getSelectedBuildingPlayerGameInput_0():getSelectedBasicArrayList_0()
        IF ( l_list:size_0() > 1 )
            l_geographicMapCompositeInterface := ::getGameCanvas_0()
            l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
            Self:f_multiSelectPaintable:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
            Self:f_multiSelectPaintable:update_1( l_list )
            ::getRTSLayerInfoPaintable_0():updateRTSLayerInfoSelection_1( Self:f_multiSelectPaintable )
        ELSEIF ( l_list:size_0() == 1 )
            l_rtsLayer := l_list:get_1( 0 )
            ::getRTSLayerInfoPaintable_0():updateRTSLayerInfoSelection_1( l_rtsLayer:createHudPaintable_0() )
        ELSE
            ::getRTSLayerInfoPaintable_0():updateRTSLayerInfoInit_1( NullInitUpdatePaintable_jcls():getInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HumanRTSPlayerGameInput
   LOCAL l_rectX1, l_rectY1, l_rectX2, l_rectY2
        ::RTSPlayerGameInput:paint_1( l_graphics )
        IF ( ( ! JR_Eq( Self:f_startPoint, PointFactory_jcls():getInstance_0():f_ZERO_ZERO ) ) .AND. ( ! JR_Eq( Self:f_endPoint, PointFactory_jcls():getInstance_0():f_ZERO_ZERO ) ) )
            l_graphics:setColor_1( BasicColorFactory_jcls():getInstance_0():f_RED:intValue_0() )
            l_rectX1 := Self:f_startPoint:getX_0()
            l_rectY1 := Self:f_startPoint:getY_0()
            l_rectX2 := Self:f_endPoint:getX_0()
            l_rectY2 := Self:f_endPoint:getY_0()
            IF ( l_rectX1 > l_rectX2 )
                l_rectX2 := l_rectX1
                l_rectX1 := Self:f_endPoint:getX_0()
            ENDIF
            IF ( l_rectY1 > l_rectY2 )
                l_rectY2 := l_rectY1
                l_rectY1 := Self:f_endPoint:getY_0()
            ENDIF
            l_graphics:drawRect_4( l_rectX1, l_rectY1, JR_I32( l_rectX2 - l_rectX1 ), JR_I32( l_rectY2 - l_rectY1 ) )
        ENDIF
    RETURN NIL

    
METHOD onMotionGestureEvent_1(l_motionGestureEvent) CLASS HumanRTSPlayerGameInput
        ::getMotionGestureInputList_0():add_1( l_motionGestureEvent )
    RETURN NIL

    
METHOD onScrolledMotionGestureEvent_1(l_motionGestureEvent) CLASS HumanRTSPlayerGameInput
    RETURN NIL

    
METHOD getSelectedRtsLayer_0() CLASS HumanRTSPlayerGameInput
        RETURN Self:f_selectedRtsLayer

    
METHOD setSelectedRtsLayer_1(l_selectedRtsLayer) CLASS HumanRTSPlayerGameInput
        Self:f_selectedRtsLayer := l_selectedRtsLayer
    RETURN NIL



