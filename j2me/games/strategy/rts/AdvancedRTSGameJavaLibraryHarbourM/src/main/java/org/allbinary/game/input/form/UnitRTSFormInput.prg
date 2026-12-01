// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS UnitRTSFormInput INHERIT RTSFormInput
   VAR f_noMoneyGameNotificationEvent
   VAR f_newUnitGameNotificationEvent
   METHOD initFields_UnitRTSFormInput()
   METHOD jinit_UnitRTSFormInput_1(l_groupInterface)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex)
   METHOD attemptBuild_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex)
ENDCLASS

CREATE CLASS UnitRTSFormInput_jstatics
   VAR f_DECAL_ID
   METHOD jclinit()
ENDCLASS

FUNCTION UnitRTSFormInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitRTSFormInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitRTSFormInput_jstatics
    ::f_DECAL_ID := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 23 )
   RETURN Self

METHOD initFields_UnitRTSFormInput() CLASS UnitRTSFormInput
   UnitRTSFormInput_jcls()
   RETURN Self

    
METHOD jinit_UnitRTSFormInput_1(l_groupInterface) CLASS UnitRTSFormInput
   LOCAL l_smallIntegerSingletonFactory, l_basicColorFactory
        ::RTSFormInput:jinit_RTSFormInput_1( l_groupInterface )
        ::initFields_UnitRTSFormInput()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        Self:f_noMoneyGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_NO_MONEY, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
        Self:f_newUnitGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_NEW_UNIT, l_smallIntegerSingletonFactory:getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
        ::getHashtable_0():put_2( WorkWaypoint_jcls():f_ID, l_smallIntegerSingletonFactory:getAt_1( 50 ) )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS UnitRTSFormInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        ::RTSFormInput:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        Self:f_noMoneyGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
        Self:f_newUnitGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
    RETURN NIL

    
METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex) CLASS UnitRTSFormInput
   LOCAL l_associatedRtsLayer2, l_geographicMapCellPositionArea, l_geographicMapCellPosition, l_selectedCellPoint, l_positionedLayer, l_geographicMapCompositeInterface, l_geographicMapInterface, l_cellPoint, l_rtsLayer
        ::RTSFormInput:process_1( l_layerManager )
        l_associatedRtsLayer2 := l_associatedRtsLayer
        l_geographicMapCellPositionArea := l_associatedRtsLayer2:f_geographicMapCellPositionAreaBase
        l_geographicMapCellPosition := l_geographicMapCellPositionArea:getNextSurroundingGeographicMapC_063f1d48e1()
        ::getHashtable_0():put_2( Layer_jcls():f_ID, l_associatedRtsLayer )
        ::getHashtable_0():put_2( UnitRTSFormInput_jcls():f_DECAL_ID, (l_rtsPlayerLayerInterface):getDecalBasicColor_0() )
        IF ( JR_Eq( Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ], CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ] := ::getInstance_3( l_layerManager, l_item, l_geographicMapCellPosition )
        ELSE
            l_selectedCellPoint := l_geographicMapCellPosition:getPoint_0()
            l_positionedLayer := Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ]
            l_positionedLayer:setPosition_3( l_selectedCellPoint:getX_0(), l_selectedCellPoint:getY_0(), l_positionedLayer:getZP_0() )
            l_geographicMapCompositeInterface := l_positionedLayer:f_allBinaryGameLayerManagerP
            l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
            l_positionedLayer:f_geographicMapCellPositionAreaBase:update_1( l_geographicMapInterface )
        ENDIF
        l_cellPoint := l_geographicMapCellPosition:getMidPoint_0()
        l_rtsLayer := Self:f_newUnconstructedRTSLayerInterfaceArray[ l_itemIndex + 1 ]
        l_rtsLayer:setPosition_3( JR_I32( l_cellPoint:getX_0() - l_rtsLayer:getHalfWidth_0() ), JR_I32( l_cellPoint:getY_0() - l_rtsLayer:getHalfHeight_0() ), l_rtsLayer:getZP_0() )
        ::attemptBuild_5( l_associatedRtsLayer2, l_rtsPlayerLayerInterface, l_layerManager, l_rtsLayer, l_itemIndex )
    RETURN NIL

    
METHOD attemptBuild_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex) CLASS UnitRTSFormInput
   LOCAL l_cost, l_capital, l_stringBuffer, l_advancedRTSPlayerLayerInterface, l_advancedPlayerOwnedRTSLayers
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
            l_rtsPlayerLayerInterface:add_1( BuildingSound_jcls():getInstance_0() )
            l_capital:removeMoney_1( l_cost )
            AssignWaypointsUtil_jcls():getInstance_0():set_2( l_layerInterface, l_associatedRtsLayer )
            l_layerManager:appendAt_2( l_layerInterface, PlayersSingletonFactory_jcls():f_total )
            l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
            l_advancedPlayerOwnedRTSLayers := l_advancedRTSPlayerLayerInterface:getAdvancedPlayerOwnedRTSLayers_0()
            l_advancedPlayerOwnedRTSLayers:addUnit_1( l_layerInterface )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_newUnitGameNotificationEvent )
            ENDIF
        ELSE
            l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
            IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_noMoneyGameNotificationEvent )
            ENDIF
        ENDIF
    RETURN NIL



