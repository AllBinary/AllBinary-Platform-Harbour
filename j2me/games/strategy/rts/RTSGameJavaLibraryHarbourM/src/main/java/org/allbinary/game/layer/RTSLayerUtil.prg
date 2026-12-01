// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayerUtil INHERIT JObject
   VAR f_logUtil
   VAR f_groupCommonFactory
   VAR f_MAX_RELOAD_TIME INIT 0
   METHOD initFields_RTSLayerUtil()
   METHOD jinit_RTSLayerUtil_0()
   METHOD createWeaponProperties_3(l_weaponProperties, l_currentLevel, l_lastLevel)
   METHOD downgrade_1(l_rtsLayer)
   METHOD upgrade_1(l_rtsLayer)
   METHOD getCostExponential_1(l_cost)
   METHOD getWeaponPropertiesCost_1(l_weaponProperties)
   METHOD getCost_1(l_rtsLayer)
   METHOD getDowngradeCost_1(l_rtsLayer)
   METHOD getUpgradeCost_1(l_rtsLayer)
   METHOD destroyAndClear_1(l_list)
   METHOD createFakeRTSLayerHashtable_1(l_baseRaceTrackGeographicMap)
ENDCLASS

CREATE CLASS RTSLayerUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RTSLayerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerUtil_jstatics
    ::f_instance := RTSLayerUtil():jinit_RTSLayerUtil_0()
   RETURN Self

METHOD initFields_RTSLayerUtil() CLASS RTSLayerUtil
   RTSLayerUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_groupCommonFactory := GroupCommonFactory_jcls():getInstance_0()
    ::f_MAX_RELOAD_TIME := JR_LDiv( Integer_jcls():f_MAX_VALUE, 100000 )
   RETURN Self

METHOD jinit_RTSLayerUtil_0() CLASS RTSLayerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_RTSLayerUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS RTSLayerUtil_jstatics
        RETURN RTSLayerUtil_jcls():f_instance

    
METHOD createWeaponProperties_3(l_weaponProperties, l_currentLevel, l_lastLevel) CLASS RTSLayerUtil
   LOCAL l_reloadTime, l_newWeaponProperties
        l_reloadTime := l_weaponProperties:getReloadTime_0()
        IF ( l_lastLevel > l_currentLevel )
            l_reloadTime := JR_I64( l_reloadTime + 50 )
        ELSEIF ( l_lastLevel < l_currentLevel )
            l_reloadTime := JR_I64( l_reloadTime - 50 )
        ENDIF
        l_newWeaponProperties := WeaponProperties():jinit_WeaponProperties_5( l_reloadTime, l_weaponProperties:getTargetingTime_0(), l_weaponProperties:getSpeed_0():getUnscaled_0(), JR_I32( JR_IDiv( l_weaponProperties:getDamage_0(), l_lastLevel ) * l_currentLevel ), l_weaponProperties:getDissipation_0() )
        RETURN l_newWeaponProperties

    
METHOD downgrade_1(l_rtsLayer) CLASS RTSLayerUtil
   LOCAL l_partInterfaceArray, l_size, l_partInterface, l_index
        l_rtsLayer:setLevel_1( JR_I32( l_rtsLayer:getLevel_0() - 1 ) )
        l_partInterfaceArray := l_rtsLayer:getPartInterfaceArray_0()
        l_size := Len( l_partInterfaceArray )
        l_partInterface := NIL
        l_index := l_size
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_partInterface := l_partInterfaceArray[ l_index + 1 ]
            l_partInterface:setWeaponProperties_1( ::createWeaponProperties_3( l_partInterface:getWeaponProperties_0(), l_rtsLayer:getLevel_0(), JR_I32( l_rtsLayer:getLevel_0() + 1 ) ) )
        ENDDO
        l_rtsLayer:select_0()
    RETURN NIL

    
METHOD upgrade_1(l_rtsLayer) CLASS RTSLayerUtil
   LOCAL l_partInterfaceArray, l_size, l_partInterface, l_index
        l_rtsLayer:setLevel_1( JR_I32( l_rtsLayer:getLevel_0() + 1 ) )
        l_partInterfaceArray := l_rtsLayer:getPartInterfaceArray_0()
        l_size := Len( l_partInterfaceArray )
        l_partInterface := NIL
        l_index := l_size
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_partInterface := l_partInterfaceArray[ l_index + 1 ]
            l_partInterface:setWeaponProperties_1( ::createWeaponProperties_3( l_partInterface:getWeaponProperties_0(), l_rtsLayer:getLevel_0(), JR_I32( l_rtsLayer:getLevel_0() - 1 ) ) )
        ENDDO
        l_rtsLayer:select_0()
    RETURN NIL

    
METHOD getCostExponential_1(l_cost) CLASS RTSLayerUtil
        RETURN (JR_LDiv( (JR_I64( JR_I64( l_cost * l_cost ) * l_cost )), (JR_I64( l_cost * 1000 )) ))

    
METHOD getWeaponPropertiesCost_1(l_weaponProperties) CLASS RTSLayerUtil
   LOCAL l_cost
        l_cost := (JR_I64( JR_I32( l_weaponProperties:getDamage_0() + l_weaponProperties:getRange_0() ) + (hb_bitShift( (JR_LDiv( Self:f_MAX_RELOAD_TIME, l_weaponProperties:getReloadTime_0() )), - hb_bitAnd( 1, 63 ) )) ))
        l_cost := ::getCostExponential_1( l_cost )
        RETURN JR_I32( l_cost )

    
METHOD getCost_1(l_rtsLayer) CLASS RTSLayerUtil
   LOCAL l_total, l_partInterfaceArray, l_size, l_partInterface, l_weaponProperties, l_index, jvforN82112
        l_total := 0
        l_partInterfaceArray := l_rtsLayer:getPartInterfaceArray_0()
        l_size := Len( l_partInterfaceArray )
        l_partInterface := NIL
        l_weaponProperties := NIL
        l_index := JR_I32( l_size - 1 )
        jvforN82112 := .T.
        DO WHILE IIF( jvforN82112, ( jvforN82112 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_partInterface := l_partInterfaceArray[ l_index + 1 ]
            l_weaponProperties := l_partInterface:getWeaponProperties_0()
            l_total := JR_I32( l_total + ::getWeaponPropertiesCost_1( l_weaponProperties ) )
        ENDDO
        RETURN l_total

    
METHOD getDowngradeCost_1(l_rtsLayer) CLASS RTSLayerUtil
   LOCAL l_partInterfaceArray, l_size, l_downgradeCost, l_partInterface, l_weaponProperties, l_downgradeWeaponCost, l_currentWeaponCost, l_index, jvforN82603
        l_partInterfaceArray := l_rtsLayer:getPartInterfaceArray_0()
        l_size := Len( l_partInterfaceArray )
        l_downgradeCost := 0
        l_partInterface := NIL
        l_weaponProperties := NIL
        l_downgradeWeaponCost := 0
        l_currentWeaponCost := 0
        l_index := JR_I32( l_size - 1 )
        jvforN82603 := .T.
        DO WHILE IIF( jvforN82603, ( jvforN82603 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_partInterface := l_partInterfaceArray[ l_index + 1 ]
            l_weaponProperties := l_partInterface:getWeaponProperties_0()
            l_downgradeWeaponCost := ::getWeaponPropertiesCost_1( ::createWeaponProperties_3( l_weaponProperties, JR_I32( l_rtsLayer:getLevel_0() - 1 ), l_rtsLayer:getLevel_0() ) )
            l_currentWeaponCost := ::getWeaponPropertiesCost_1( l_weaponProperties )
            l_downgradeCost := JR_I32( l_downgradeCost + (JR_I32( l_currentWeaponCost - l_downgradeWeaponCost )) )
        ENDDO
        l_downgradeCost := JR_IDiv( JR_I32( l_downgradeCost * 9 ), 10 )
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Total Cost: " ):appendint_1( l_downgradeCost ):toString_0(), Self, e"getDowngradeCost" )
        RETURN l_downgradeCost

    
METHOD getUpgradeCost_1(l_rtsLayer) CLASS RTSLayerUtil
   LOCAL l_upgradeCost, l_partInterfaceArray, l_size, l_partInterface, l_weaponProperties, l_upgradedWeaponCost, l_currentWeaponCost, l_index, jvforN83367
        l_upgradeCost := 0
        l_partInterfaceArray := l_rtsLayer:getPartInterfaceArray_0()
        l_size := Len( l_partInterfaceArray )
        l_partInterface := NIL
        l_weaponProperties := NIL
        l_upgradedWeaponCost := 0
        l_currentWeaponCost := 0
        l_index := JR_I32( l_size - 1 )
        jvforN83367 := .T.
        DO WHILE IIF( jvforN83367, ( jvforN83367 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_partInterface := l_partInterfaceArray[ l_index + 1 ]
            l_weaponProperties := l_partInterface:getWeaponProperties_0()
            l_upgradedWeaponCost := ::getWeaponPropertiesCost_1( ::createWeaponProperties_3( l_weaponProperties, JR_I32( l_rtsLayer:getLevel_0() + 1 ), l_rtsLayer:getLevel_0() ) )
            l_currentWeaponCost := ::getWeaponPropertiesCost_1( l_weaponProperties )
            l_upgradeCost := JR_I32( l_upgradeCost + (JR_I32( l_upgradedWeaponCost - l_currentWeaponCost )) )
        ENDDO
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Total Cost: " ):appendint_1( l_upgradeCost ):toString_0(), Self, e"getUpgradeCost" )
        RETURN l_upgradeCost

    
METHOD destroyAndClear_1(l_list) CLASS RTSLayerUtil
   LOCAL l_rtsLayer, l_index, jvforN83887
        l_rtsLayer := NIL
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN83887 := .T.
        DO WHILE IIF( jvforN83887, ( jvforN83887 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rtsLayer := l_list:get_1( l_index )
            l_rtsLayer:setDestroyed_1( .T. )
        ENDDO
        l_list:clear_0()
    RETURN NIL

    
METHOD createFakeRTSLayerHashtable_1(l_baseRaceTrackGeographicMap) CLASS RTSLayerUtil
   LOCAL l_hashtable, l_layerManager
        l_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
        l_layerManager := FakeLayerManager():jinit_FakeLayerManager_1( GameInfo_jcls():f_NONE )
        l_layerManager:setGeographicMapInterface_1( { l_baseRaceTrackGeographicMap } )
        l_hashtable:put_2( AllBinaryGameLayerManager_jcls():f_ID, l_layerManager )
        l_hashtable:put_2( DirectionFactory_jcls():getInstance_0():f_NAME, DirectionFactory_jcls():getInstance_0():f_LEFT )
        l_hashtable:put_2( Self:f_groupCommonFactory:f_ID, BasicGroupFactory_jcls():getInstance_0():f_NONE_ARRAY )
        RETURN l_hashtable



