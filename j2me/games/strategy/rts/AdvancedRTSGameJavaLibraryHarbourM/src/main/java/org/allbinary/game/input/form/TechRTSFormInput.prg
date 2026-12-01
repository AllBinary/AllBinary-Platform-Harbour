// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS TechRTSFormInput INHERIT RTSFormInput
   VAR f_EVENT
   VAR f_noMoneyGameNotificationEvent
   METHOD initFields_TechRTSFormInput()
   METHOD jinit_TechRTSFormInput_1(l_groupInterface)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex)
ENDCLASS

CREATE CLASS TechRTSFormInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TechRTSFormInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TechRTSFormInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TechRTSFormInput_jstatics
   RETURN Self

METHOD initFields_TechRTSFormInput() CLASS TechRTSFormInput
   TechRTSFormInput_jcls()
    ::f_EVENT := AllBinaryEventObject():jinit_AllBinaryEventObject_1( Self )
   RETURN Self

    
METHOD jinit_TechRTSFormInput_1(l_groupInterface) CLASS TechRTSFormInput
   LOCAL l_basicColorFactory
        ::RTSFormInput:jinit_RTSFormInput_1( l_groupInterface )
        ::initFields_TechRTSFormInput()
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        Self:f_noMoneyGameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, RTSGameStrings_jcls():getInstance_0():f_NO_MONEY, SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 2 ), l_basicColorFactory:f_WHITE, BooleanFactory_jcls():getInstance_0():f_FALSE )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS TechRTSFormInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        ::RTSFormInput:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        Self:f_noMoneyGameNotificationEvent:setBasicColorP_1( l_geographicMapInterface:getForegroundBasicColor_0() )
    RETURN NIL

    
METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex) CLASS TechRTSFormInput
   LOCAL l_commonStrings, l_stringMaker, l_technologyRTSInterfaceImageItem, l_rtsInterface, l_cost, l_capital
        ::RTSFormInput:process_1( l_layerManager )
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_technologyRTSInterfaceImageItem := l_item
        l_rtsInterface := l_technologyRTSInterfaceImageItem:getRtsInterface_0()
        Self:f_logUtil:putF_3( l_stringMaker:append_1( e"isUpgradeable: " ):appendboolean_1( l_rtsInterface:isUpgradeable_0() ):toString_0(), Self, l_commonStrings:f_PROCESS )
        IF l_rtsInterface:isUpgradeable_0()
            l_cost := l_rtsInterface:getUpgradeCost_0()
            l_capital := l_rtsPlayerLayerInterface:getCapital_0()
            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
            Self:f_logUtil:putF_3( l_stringMaker:appendint_1( l_cost ):append_1( e"<=" ):appendint_1( l_capital:getTotalMoney_0() ):toString_0(), Self, l_commonStrings:f_PROCESS )
            IF ( l_cost <= l_capital:getTotalMoney_0() )
                l_rtsPlayerLayerInterface:add_1( BuildingSound_jcls():getInstance_0() )
                l_capital:removeMoney_1( l_cost )
                l_rtsInterface:upgrade_0()
                l_technologyRTSInterfaceImageItem:update_0()
                TechEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_EVENT )
            ELSE
                l_rtsPlayerLayerInterface:add_1( ErrorSound_jcls():getInstance_0() )
                IF ( ! l_rtsPlayerLayerInterface:implmentsArtificialIntelligenceC_16872615ec() )
                    GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_noMoneyGameNotificationEvent )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL



