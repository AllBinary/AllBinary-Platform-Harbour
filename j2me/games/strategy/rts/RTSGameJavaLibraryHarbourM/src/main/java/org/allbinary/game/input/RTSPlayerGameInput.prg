// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS RTSPlayerGameInput INHERIT PlayerGameInput
   VAR f_inputProcessorArray
   VAR f_removeInputProcessorArray
   VAR f_inputList
   VAR f_isSingleKeyProcessing INIT .F.
   VAR f_gameCanvas
   VAR f_motionGestureInputList
   VAR f_scrollPlayerGameInput
   VAR f_selectedRTSLayerPlayerGameInput
   VAR f_towerInfoPaintable
   VAR f_rtsPlayerLayerInterface
   VAR f_layerPositionFinderInterface
   VAR f_selectedRtsFormInput
   METHOD initFields_RTSPlayerGameInput()
   METHOD jinit_RTSPlayerGameInput_7(l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD onDisplayChangeEvent_1(l_displayChangeEvent)
   METHOD left_0()
   METHOD right_0()
   METHOD initInputProcessors_0()
   METHOD processInput_1(l_layerManager)
   METHOD processMotionInput_1(l_layerManager)
   METHOD select_1(l_motionGestureEvent)
   METHOD setSelectedRTSLayer_2(l_rtsLayer, l_geographicMapCellPosition)
   METHOD paint_1(l_graphics)
   METHOD updatePaintable_0()
   METHOD getSelectedBuildingPlayerGameInput_0()
   METHOD getSelectedRtsFormInput_0()
   METHOD setSelectedRtsFormInput_1(l_selectedRtsFormInput)
   METHOD getRtsPlayerLayerInterface_0()
   METHOD getRTSLayerInfoPaintable_0()
   METHOD getMotionGestureInputList_0()
   METHOD getGameCanvas_0()
   METHOD isIsSingleKeyProcessing_0()
   METHOD getScrollPlayerGameInput_0()
ENDCLASS

CREATE CLASS RTSPlayerGameInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSPlayerGameInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSPlayerGameInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSPlayerGameInput_jstatics
   RETURN Self

METHOD initFields_RTSPlayerGameInput() CLASS RTSPlayerGameInput
   RTSPlayerGameInput_jcls()
    ::f_inputProcessorArray := JR_NewArray( InputFactory_jcls():getInstance_0():f_MAX, NIL )
    ::f_removeInputProcessorArray := JR_NewArray( InputFactory_jcls():getInstance_0():f_MAX, NIL )
    ::f_isSingleKeyProcessing := ( Features_jcls():getInstance_0():isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_SINGLE_KEY_REPEAT_PRESS ) .OR. Features_jcls():getInstance_0():isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_SINGLE_KEY_PRESS ) )
    ::f_motionGestureInputList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_selectedRtsFormInput := NullRTSFormInputFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_RTSPlayerGameInput_7(l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface) CLASS RTSPlayerGameInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        ::PlayerGameInput:jinit_PlayerGameInput_3( l_inputList, BasicArrayListD():jinit_BasicArrayListD_0(), l_playerInputId )
        ::initFields_RTSPlayerGameInput()
        ::initInputProcessors_0()
        Self:f_gameCanvas := l_gameCanvas
        Self:f_inputList := l_inputList
        Self:f_towerInfoPaintable := l_towerInfoPaintable
        Self:f_rtsPlayerLayerInterface := l_rtsPlayerLayerInterface
        Self:f_selectedRTSLayerPlayerGameInput := SelectedRTSLayersPlayerGameInput():jinit_SelectedRTSLayersPlayerGameInput_5( ::getRTSLayerInfoPaintable_0(), ::getRtsPlayerLayerInterface_0(), Self:f_inputList, l_playerInputId, l_selectRTSLayerVisitorFactoryInterface )
        IF ( ! JR_Eq( Self:f_rtsPlayerLayerInterface, NullRTSLayer_jcls():f_NULL_RTS_LAYER ) )
            ::setSelectedRtsFormInput_1( Self:f_rtsPlayerLayerInterface:getRTSFormInput_0() )
        ENDIF
        l_geographicMapCompositeInterface := Self:f_gameCanvas:getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        Self:f_scrollPlayerGameInput := ScrollMapPlayerGameInput():jinit_ScrollMapPlayerGameInput_3( l_geographicMapInterface, Self:f_inputList, l_playerInputId )
        Self:f_layerPositionFinderInterface := l_layerPositionFinderInterface
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS RTSPlayerGameInput
        Self:f_selectedRTSLayerPlayerGameInput:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        IF ( ! JR_Eq( Self:f_selectedRtsFormInput, NullRTSFormInputFactory_jcls():getInstance_0() ) )
            Self:f_selectedRtsFormInput:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        ENDIF
    RETURN NIL

    
METHOD onDisplayChangeEvent_1(l_displayChangeEvent) CLASS RTSPlayerGameInput
   LOCAL jvcN96382, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"onDisplayChangeEvent" )
            ::getRTSLayerInfoPaintable_0():update_0()
        RECOVER USING jvcN96382
            IF ValType( jvcN96382 ) != "C"
                jvcN96382 := JR_Caught( jvcN96382 )
                IF JR_InstanceOf( jvcN96382, "Exception" )
                l_e := jvcN96382
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onDisplayChangeEvent", l_e )
                ELSE
                    Break( jvcN96382 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD left_0() CLASS RTSPlayerGameInput
        Self:f_rtsPlayerLayerInterface:getCurrentScrollSelectionForm_0():processInputKey_1( Canvas_jcls():f_LEFT )
    RETURN NIL

    
METHOD right_0() CLASS RTSPlayerGameInput
        Self:f_rtsPlayerLayerInterface:getCurrentScrollSelectionForm_0():processInputKey_1( Canvas_jcls():f_RIGHT )
    RETURN NIL

    
METHOD initInputProcessors_0() CLASS RTSPlayerGameInput
        Self:f_inputProcessorArray[ Canvas_jcls():f_LEFT + 1 ] := RTSPlayerLeftGameInputProcessor():jinit_RTSPlayerLeftGameInputProcessor_1( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_NUM0 + 1 ] := Self:f_inputProcessorArray[ Canvas_jcls():f_LEFT + 1 ]
        Self:f_inputProcessorArray[ Canvas_jcls():f_RIGHT + 1 ] := RTSPlayerRightGameInputProcessor():jinit_RTSPlayerRightGameInputProcessor_1( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_POUND + 1 ] := Self:f_inputProcessorArray[ Canvas_jcls():f_RIGHT + 1 ]
        Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM1 + 1 ] := RTSPlayerFireGameInputProcessor():jinit_RTSPlayerFireGameInputProcessor_1( Self )
        Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM3 + 1 ] := Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM1 + 1 ]
        Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM3 + 1 ] := Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM1 + 1 ]
        Self:f_removeInputProcessorArray[ Canvas_jcls():f_LEFT + 1 ] := Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM1 + 1 ]
        Self:f_removeInputProcessorArray[ Canvas_jcls():f_RIGHT + 1 ] := Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM1 + 1 ]
        Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM0 + 1 ] := Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM1 + 1 ]
        Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_POUND + 1 ] := Self:f_removeInputProcessorArray[ Canvas_jcls():f_KEY_NUM1 + 1 ]
        GameInputProcessorUtil_jcls():init_1( Self:f_inputProcessorArray )
        GameInputProcessorUtil_jcls():init_1( Self:f_removeInputProcessorArray )
    RETURN NIL

    
METHOD processInput_1(l_layerManager) CLASS RTSPlayerGameInput
   LOCAL l_size, l_key, l_index, jvforN97718, l_gameKeyEvent, jvcN97615, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::processMotionInput_1( l_layerManager )
            l_size := Self:f_inputList:size_0()
            l_key := 0
            l_index := 0
            jvforN97718 := .T.
            DO WHILE IIF( jvforN97718, ( jvforN97718 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_gameKeyEvent := Self:f_inputList:get_1( l_index )
                l_key := l_gameKeyEvent:getKey_0()
                ::getScrollPlayerGameInput_0():processInputKey_1( l_key )
                ::getSelectedBuildingPlayerGameInput_0():processInputKey_1( l_key )
                Self:f_inputProcessorArray[ l_key + 1 ]:processEvent_2( l_layerManager, l_gameKeyEvent )
                Self:f_removeInputProcessorArray[ l_key + 1 ]:processEvent_2( l_layerManager, l_gameKeyEvent )
            ENDDO
            IF ::isIsSingleKeyProcessing_0()
                ::clear_0()
            ELSE
                ::update_0()
            ENDIF
        RECOVER USING jvcN97615
            IF ValType( jvcN97615 ) != "C"
                jvcN97615 := JR_Caught( jvcN97615 )
                IF JR_InstanceOf( jvcN97615, "Exception" )
                l_e := jvcN97615
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_PROCESS_INPUT, l_e )
                ELSE
                    Break( jvcN97615 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processMotionInput_1(l_layerManager) CLASS RTSPlayerGameInput
    RETURN NIL

    
METHOD select_1(l_motionGestureEvent) CLASS RTSPlayerGameInput
   LOCAL l_point, l_geographicMapCompositeInterface, l_geographicMapInterface, l_allBinaryTiledLayer, l_x, l_y, l_geographicMapCellPosition, l_layer, l_foundRTSLayer, l_commonLabels
        l_point := l_motionGestureEvent:getCurrentPoint_0()
        l_geographicMapCompositeInterface := Self:f_gameCanvas:getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_x := JR_I32( l_point:getX_0() + l_allBinaryTiledLayer:getXP_0() )
        l_y := JR_I32( l_point:getY_0() + l_allBinaryTiledLayer:getYP_0() )
        l_geographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXYNoThrow_2( l_x, l_y )
        IF ( ! JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            SecondaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
            l_layer := Self:f_layerPositionFinderInterface:getLayerInterface_1( l_geographicMapCellPosition )
            IF ( JR_Eq( l_layer, AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER ) )
                l_layer := CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
            ELSE
                l_geographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXY_2( l_layer:getXP_0(), l_layer:getYP_0() )
            ENDIF
            l_foundRTSLayer := l_layer
            ::setSelectedRTSLayer_2( l_foundRTSLayer, l_geographicMapCellPosition )
        ELSE
            l_commonLabels := CommonLabels_jcls():getInstance_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Off Of Map -" ):append_1( l_commonLabels:f_WIDTH_LABEL ):appendint_1( l_allBinaryTiledLayer:getWidth_0() ):append_1( l_commonLabels:f_HEIGHT_LABEL ):appendint_1( l_allBinaryTiledLayer:getHeight_0() ):toString_0(), Self, e"select" )
        ENDIF
    RETURN NIL

    
METHOD setSelectedRTSLayer_2(l_rtsLayer, l_geographicMapCellPosition) CLASS RTSPlayerGameInput
        ::getSelectedBuildingPlayerGameInput_0():setSelectedRTSLayer_1( l_rtsLayer )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS RTSPlayerGameInput
   LOCAL l_geographicMapCellPosition, l_geographicMapCompositeInterface, l_geographicMapInterface, l_allBinaryTiledLayer, l_list, l_width, l_height, l_index, jvforN100251, l_rtsLayer, l_point
        l_geographicMapCellPosition := ::getSelectedRtsFormInput_0():getSelectedGeographicCellPosition_0()
        l_geographicMapCompositeInterface := Self:f_gameCanvas:getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_graphics:setColor_1( BasicColorFactory_jcls():getInstance_0():f_GREEN:intValue_0() )
        l_list := ::getSelectedBuildingPlayerGameInput_0():getPaintSelectedRTSLayersList_0()
        l_width := 0
        l_height := 0
        IF ( l_list:size_0() > 0 )
            l_index := JR_I32( l_list:size_0() - 1 )
            jvforN100251 := .T.
            DO WHILE IIF( jvforN100251, ( jvforN100251 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_rtsLayer := l_list:get_1( l_index )
                l_width := l_rtsLayer:getWidth_0()
                l_height := l_rtsLayer:getHeight_0()
                l_graphics:drawRect_4( JR_I32( l_rtsLayer:getXP_0() - l_allBinaryTiledLayer:getXP_0() ), JR_I32( l_rtsLayer:getYP_0() - l_allBinaryTiledLayer:getYP_0() ), l_width, l_height )
            ENDDO
        ELSEIF ( ! JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            l_point := l_geographicMapCellPosition:getPoint_0()
            l_width := l_allBinaryTiledLayer:getCellWidth_0()
            l_height := l_allBinaryTiledLayer:getCellHeight_0()
            l_graphics:drawRect_4( JR_I32( l_point:getX_0() - l_allBinaryTiledLayer:getXP_0() ), JR_I32( l_point:getY_0() - l_allBinaryTiledLayer:getYP_0() ), l_width, l_height )
        ENDIF
    RETURN NIL

    
METHOD updatePaintable_0() CLASS RTSPlayerGameInput
    RETURN NIL

    
METHOD getSelectedBuildingPlayerGameInput_0() CLASS RTSPlayerGameInput
        RETURN Self:f_selectedRTSLayerPlayerGameInput

    
METHOD getSelectedRtsFormInput_0() CLASS RTSPlayerGameInput
        RETURN Self:f_selectedRtsFormInput

    
METHOD setSelectedRtsFormInput_1(l_selectedRtsFormInput) CLASS RTSPlayerGameInput
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"RTSFormInput: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_selectedRtsFormInput ) ):toString_0(), Self, e"setSelectedRtsFormInput" )
        Self:f_selectedRtsFormInput := l_selectedRtsFormInput
    RETURN NIL

    
METHOD getRtsPlayerLayerInterface_0() CLASS RTSPlayerGameInput
        RETURN Self:f_rtsPlayerLayerInterface

    
METHOD getRTSLayerInfoPaintable_0() CLASS RTSPlayerGameInput
        RETURN Self:f_towerInfoPaintable

    
METHOD getMotionGestureInputList_0() CLASS RTSPlayerGameInput
        RETURN Self:f_motionGestureInputList

    
METHOD getGameCanvas_0() CLASS RTSPlayerGameInput
        RETURN Self:f_gameCanvas

    
METHOD isIsSingleKeyProcessing_0() CLASS RTSPlayerGameInput
        RETURN Self:f_isSingleKeyProcessing

    
METHOD getScrollPlayerGameInput_0() CLASS RTSPlayerGameInput
        RETURN Self:f_scrollPlayerGameInput



