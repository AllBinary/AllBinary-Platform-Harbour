// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS SelectedRTSLayersPlayerGameInput INHERIT PlayerGameInput
   VAR f_inputProcessorArray
   VAR f_list
   VAR f_isSingleKeyProcessing INIT .F.
   VAR f_selectedRTSLayersList
   VAR f_preSelectedRTSLayersList
   VAR f_paintSelectedRTSLayersList
   VAR f_rtsPlayerLayerInterface
   VAR f_selectRTSLayerVisitorInterface
   VAR f_upgradeGameNotificationEvent
   VAR f_noMoneyGameNotificationEvent
   VAR f_downgradeGameNotificationEvent
   MESSAGE initFields_SelectedRTSLayersPlayerGameInput METHOD jm1()
   MESSAGE jinit_SelectedRTSLayersPlayerGameInput_5 METHOD jm2(l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_list, l_playerInputId, l_selectRTSLayerVisitorFactoryInterface)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD isSelected_1(l_rtsLayer)
   METHOD upgrade_0()
   METHOD downgrade_0()
   METHOD initInputProcessors_0()
   METHOD processInputKey_1(l_key)
   METHOD processInput_1(l_layerManager)
   METHOD getSelectedBasicArrayList_0()
   METHOD addSelectedRTSLayer_1(l_selectedLayer)
   METHOD setSelectedRTSLayer_1(l_selectedLayer)
   METHOD getLastSelectedRtsLayer_0()
   METHOD selectAllPreselected_0()
   METHOD deselectAllPreselected_0()
   METHOD deselectAll_0()
   METHOD isAnyRTSLayerSelected_0()
   MESSAGE getPaintSelectedRTSLayersList_0 METHOD jm3()
   METHOD getPreSelectedRTSLayersList_0()
ENDCLASS

CREATE CLASS SelectedRTSLayersPlayerGameInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectedRTSLayersPlayerGameInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectedRTSLayersPlayerGameInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectedRTSLayersPlayerGameInput_jstatics
   RETURN Self

METHOD jm1() CLASS SelectedRTSLayersPlayerGameInput
   SelectedRTSLayersPlayerGameInput_jcls()
    ::f_inputProcessorArray := JR_NewArray( InputFactory_jcls():getInstance_0():f_MAX, NIL )
    ::f_isSingleKeyProcessing := ( Features_jcls():getInstance_0():isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_SINGLE_KEY_REPEAT_PRESS ) .OR. Features_jcls():getInstance_0():isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_SINGLE_KEY_PRESS ) )
    ::f_selectedRTSLayersList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_preSelectedRTSLayersList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_paintSelectedRTSLayersList := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
   RETURN Self

    
METHOD jm2(l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_list, l_playerInputId, l_selectRTSLayerVisitorFactoryInterface) CLASS SelectedRTSLayersPlayerGameInput
   LOCAL l_smallIntegerSingletonFactory, l_basicColorFactory
        ::PlayerGameInput:jinit_PlayerGameInput_3( l_list, BasicArrayListD():jinit_BasicArrayListD_0(), l_playerInputId )
        ::initFields_SelectedRTSLayersPlayerGameInput()
        ::initInputProcessors_0()
        Self:f_rtsPlayerLayerInterface := l_rtsPlayerLayerInterface
        Self:f_list := l_list
        Self:f_selectRTSLayerVisitorInterface := l_selectRTSLayerVisitorFactoryInterface:create_1( Self )
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        Self:f_upgradeGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_UPGRADE, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_noMoneyGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_NO_MONEY, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_downgradeGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_DOWNGRADE, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_PINK, BooleanFactory_jcls():getInstance_0():f_FALSE )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS SelectedRTSLayersPlayerGameInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        Self:f_upgradeGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_noMoneyGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_downgradeGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
    RETURN NIL

    
METHOD isSelected_1(l_rtsLayer) CLASS SelectedRTSLayersPlayerGameInput
        IF Self:f_selectedRTSLayersList:contains_1( l_rtsLayer )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD upgrade_0() CLASS SelectedRTSLayersPlayerGameInput
   LOCAL l_anyChanged, l_index, jvforN90788, l_rtsLayer, l_capital, l_upgradeCost, l_rtsPlayerGameInput
        l_anyChanged := .F.
        l_index := JR_I32( Self:f_selectedRTSLayersList:size_0() - 1 )
        jvforN90788 := .T.
        DO WHILE IIF( jvforN90788, ( jvforN90788 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rtsLayer := Self:f_selectedRTSLayersList:get_1( l_index )
            IF l_rtsLayer:isUpgradeable_0()
                l_capital := Self:f_rtsPlayerLayerInterface:getCapital_0()
                l_upgradeCost := l_rtsLayer:getUpgradeCost_0()
                IF ( l_upgradeCost <= l_capital:getTotalMoney_0() )
                    l_anyChanged := .T.
                    Self:f_rtsPlayerLayerInterface:add_1( UpgradeSound_jcls():getInstance_0() )
                    l_rtsLayer:upgrade_0()
                    l_capital:removeMoney_1( l_upgradeCost )
                    IF ( ! Self:f_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                        GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_upgradeGameNotificationEvent )
                    ENDIF
                ELSE
                    Self:f_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
                    IF ( ! Self:f_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                        GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_noMoneyGameNotificationEvent )
                    ENDIF
                ENDIF
            ENDIF
        ENDDO
        IF l_anyChanged
            l_rtsPlayerGameInput := (Self:f_rtsPlayerLayerInterface:getPlayerGameInput_0())
            l_rtsPlayerGameInput:updatePaintable_0()
        ENDIF
    RETURN NIL

    
METHOD downgrade_0() CLASS SelectedRTSLayersPlayerGameInput
   LOCAL l_anyChanged, l_index, l_rtsLayer, l_downgradeCost, l_capital, l_rtsPlayerGameInput
        l_anyChanged := .F.
        l_index := Self:f_selectedRTSLayersList:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_rtsLayer := Self:f_selectedRTSLayersList:get_1( l_index )
            IF l_rtsLayer:isDowngradeable_0()
                l_anyChanged := .T.
                Self:f_rtsPlayerLayerInterface:add_1( DowngradeSound_jcls():getInstance_0() )
                l_downgradeCost := l_rtsLayer:getDowngradeCost_0()
                l_rtsLayer:downgrade_0()
                l_capital := Self:f_rtsPlayerLayerInterface:getCapital_0()
                l_capital:addMoney_1( l_downgradeCost )
                IF ( ! Self:f_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                    GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_downgradeGameNotificationEvent )
                ENDIF
            ENDIF
        ENDDO
        IF l_anyChanged
            l_rtsPlayerGameInput := (Self:f_rtsPlayerLayerInterface:getPlayerGameInput_0())
            l_rtsPlayerGameInput:updatePaintable_0()
        ENDIF
    RETURN NIL

    
METHOD initInputProcessors_0() CLASS SelectedRTSLayersPlayerGameInput
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_NUM1 + 1 ] := SelectedRTSLayersPlayerUpgradeGa_c98ccc3802():jinit_SelectedRTSLayersPlayerUpg_4d236bf759( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_NUM3 + 1 ] := SelectedRTSLayersPlayerDowngrade_abfe44671b():jinit_SelectedRTSLayersPlayerDow_d61ada4ef2( Self )
        GameInputProcessorUtil_jcls():init_1( Self:f_inputProcessorArray )
    RETURN NIL

    
METHOD processInputKey_1(l_key) CLASS SelectedRTSLayersPlayerGameInput
        IF ( Self:f_selectedRTSLayersList != NIL )
            Self:f_inputProcessorArray[ l_key + 1 ]:processEvent_2( AllBinaryGameLayerManager_jcls():getNullInstance_0(), GameKeyEvent_jcls():f_NONE )
        ENDIF
    RETURN NIL

    
METHOD processInput_1(l_layerManager) CLASS SelectedRTSLayersPlayerGameInput
   LOCAL l_size, l_key, l_index, jvforN92609, l_gameKeyEvent, jvcN92532, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_size := Self:f_list:size_0()
            l_key := 0
            l_index := 0
            jvforN92609 := .T.
            DO WHILE IIF( jvforN92609, ( jvforN92609 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_gameKeyEvent := Self:f_list:get_1( l_index )
                l_key := l_gameKeyEvent:getKey_0()
                ::processInputKey_1( l_key )
            ENDDO
            IF Self:f_isSingleKeyProcessing
                ::clear_0()
            ELSE
                ::update_0()
            ENDIF
        RECOVER USING jvcN92532
            IF ValType( jvcN92532 ) != "C"
                jvcN92532 := JR_Caught( jvcN92532 )
                IF JR_InstanceOf( jvcN92532, "Exception" )
                l_e := jvcN92532
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_PROCESS_INPUT, l_e )
                ELSE
                    Break( jvcN92532 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getSelectedBasicArrayList_0() CLASS SelectedRTSLayersPlayerGameInput
        RETURN Self:f_selectedRTSLayersList

    
METHOD addSelectedRTSLayer_1(l_selectedLayer) CLASS SelectedRTSLayersPlayerGameInput
        Self:f_paintSelectedRTSLayersList := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
        IF ( JR_Eq( l_selectedLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            ::deselectAll_0()
            Self:f_selectedRTSLayersList:clear_0()
        ELSE
            IF ( ! Self:f_selectedRTSLayersList:contains_1( l_selectedLayer ) )
                Self:f_selectedRTSLayersList:add_1( l_selectedLayer )
            ENDIF
        ENDIF
        Self:f_paintSelectedRTSLayersList := Self:f_selectedRTSLayersList
    RETURN NIL

    
METHOD setSelectedRTSLayer_1(l_selectedLayer) CLASS SelectedRTSLayersPlayerGameInput
   LOCAL l_stringBuffer, l_tempList
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Selected Layer: " )
        IF ( l_selectedLayer != NIL )
            l_stringBuffer:append_1( l_selectedLayer:getName_0() )
        ENDIF
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"setSelectedRTSLayer" )
        Self:f_paintSelectedRTSLayersList := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
        Self:f_selectRTSLayerVisitorInterface:visit_1( l_selectedLayer )
        ::deselectAll_0()
        IF ( Self:f_selectedRTSLayersList:size_0() > 0 )
            ::getPreSelectedRTSLayersList_0():clear_0()
            l_tempList := ::getPreSelectedRTSLayersList_0()
            Self:f_preSelectedRTSLayersList := Self:f_selectedRTSLayersList
            Self:f_selectedRTSLayersList := l_tempList
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Preselected: " ):append_1( Self:f_preSelectedRTSLayersList:toString_0() ):toString_0(), Self, e"setSelectedRTSLayer" )
        ENDIF
        IF ( ! JR_Eq( l_selectedLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            Self:f_selectedRTSLayersList:add_1( l_selectedLayer )
        ENDIF
        Self:f_paintSelectedRTSLayersList := Self:f_selectedRTSLayersList
    RETURN NIL

    
METHOD getLastSelectedRtsLayer_0() CLASS SelectedRTSLayersPlayerGameInput
        IF ::isAnyRTSLayerSelected_0()
            RETURN Self:f_selectedRTSLayersList:get_1( JR_I32( Self:f_selectedRTSLayersList:size_0() - 1 ) )
        ELSE
            RETURN CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
        ENDIF
    RETURN NIL

    
METHOD selectAllPreselected_0() CLASS SelectedRTSLayersPlayerGameInput
   LOCAL l_stringBuffer, l_index, jvforN94390, l_rtsLayer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Select all Preselected: " )
        l_stringBuffer:append_1( Self:f_preSelectedRTSLayersList:toString_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selectAllPreselected" )
        l_index := JR_I32( Self:f_preSelectedRTSLayersList:size_0() - 1 )
        jvforN94390 := .T.
        DO WHILE IIF( jvforN94390, ( jvforN94390 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rtsLayer := Self:f_preSelectedRTSLayersList:get_1( l_index )
            l_rtsLayer:select_0()
        ENDDO
    RETURN NIL

    
METHOD deselectAllPreselected_0() CLASS SelectedRTSLayersPlayerGameInput
   LOCAL l_stringBuffer, l_index, jvforN94763, l_rtsLayer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Deselect all Preselected: " )
        l_stringBuffer:append_1( Self:f_preSelectedRTSLayersList:toString_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"deselectAllPreselected" )
        l_index := JR_I32( Self:f_preSelectedRTSLayersList:size_0() - 1 )
        jvforN94763 := .T.
        DO WHILE IIF( jvforN94763, ( jvforN94763 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rtsLayer := Self:f_preSelectedRTSLayersList:get_1( l_index )
            l_rtsLayer:deselect_0()
        ENDDO
        Self:f_preSelectedRTSLayersList:clear_0()
    RETURN NIL

    
METHOD deselectAll_0() CLASS SelectedRTSLayersPlayerGameInput
   LOCAL l_index, jvforN94995, l_rtsLayer
        l_index := JR_I32( Self:f_selectedRTSLayersList:size_0() - 1 )
        jvforN94995 := .T.
        DO WHILE IIF( jvforN94995, ( jvforN94995 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rtsLayer := Self:f_selectedRTSLayersList:get_1( l_index )
            l_rtsLayer:deselect_0()
        ENDDO
    RETURN NIL

    
METHOD isAnyRTSLayerSelected_0() CLASS SelectedRTSLayersPlayerGameInput
        IF ( Self:f_selectedRTSLayersList:size_0() == 0 )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD jm3() CLASS SelectedRTSLayersPlayerGameInput
        RETURN Self:f_paintSelectedRTSLayersList

    
METHOD getPreSelectedRTSLayersList_0() CLASS SelectedRTSLayersPlayerGameInput
        RETURN Self:f_preSelectedRTSLayersList



