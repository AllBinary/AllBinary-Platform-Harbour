// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AdvancedPlayerOwnedRTSLayers INHERIT PlayerOwnedRTSLayers
   VAR f_unitsList
   VAR f_waypointsList
   VAR f_buildingList
   VAR f_baseList
   VAR f_garrisonList
   VAR f_houseList
   VAR f_labList
   VAR f_factoryList
   MESSAGE initFields_AdvancedPlayerOwnedRTSLayers METHOD jm1()
   MESSAGE jinit_AdvancedPlayerOwnedRTSLayers_0 METHOD jm2()
   METHOD addUnit_1(l_rtsLayer)
   METHOD addWaypoint_1(l_rtsLayer)
   METHOD addBase_1(l_rtsLayer)
   METHOD addGarrison_1(l_rtsLayer)
   METHOD addHouse_1(l_rtsLayer)
   METHOD addLab_1(l_rtsLayer)
   METHOD addFactory_1(l_rtsLayer)
   METHOD removeUnit_1(l_gameLayer)
   METHOD removeWaypoint_1(l_gameLayer)
   METHOD getUnitsList_0()
   METHOD getWaypointsList_0()
   METHOD getBaseList_0()
   METHOD getGarrisonList_0()
   METHOD getHouseList_0()
   METHOD getLabList_0()
   METHOD getFactoryList_0()
   METHOD getTotalBuildings_0()
   METHOD removeBuilding_1(l_layerInterface)
   METHOD toString_0()
   METHOD getBuildingList_0()
ENDCLASS

CREATE CLASS AdvancedPlayerOwnedRTSLayers_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvancedPlayerOwnedRTSLayers_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvancedPlayerOwnedRTSLayers_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvancedPlayerOwnedRTSLayers_jstatics
   RETURN Self

METHOD jm1() CLASS AdvancedPlayerOwnedRTSLayers
   AdvancedPlayerOwnedRTSLayers_jcls()
    ::f_unitsList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_waypointsList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_buildingList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_baseList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_garrisonList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_houseList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_labList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_factoryList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jm2() CLASS AdvancedPlayerOwnedRTSLayers
   ::PlayerOwnedRTSLayers:jinit_PlayerOwnedRTSLayers_0()
   ::initFields_AdvancedPlayerOwnedRTSLayers()
   RETURN Self

    
METHOD addUnit_1(l_rtsLayer) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_unitsList:add_1( l_rtsLayer )
        Self:f_rtsLayerList:add_1( l_rtsLayer )
    RETURN NIL

    
METHOD addWaypoint_1(l_rtsLayer) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_waypointsList:add_1( l_rtsLayer )
        Self:f_rtsLayerList:add_1( l_rtsLayer )
    RETURN NIL

    
METHOD addBase_1(l_rtsLayer) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_baseList:add_1( l_rtsLayer )
        Self:f_buildingList:add_1( l_rtsLayer )
        Self:f_rtsLayerList:add_1( l_rtsLayer )
    RETURN NIL

    
METHOD addGarrison_1(l_rtsLayer) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_garrisonList:add_1( l_rtsLayer )
        Self:f_buildingList:add_1( l_rtsLayer )
        Self:f_rtsLayerList:add_1( l_rtsLayer )
    RETURN NIL

    
METHOD addHouse_1(l_rtsLayer) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_houseList:add_1( l_rtsLayer )
        Self:f_buildingList:add_1( l_rtsLayer )
        Self:f_rtsLayerList:add_1( l_rtsLayer )
    RETURN NIL

    
METHOD addLab_1(l_rtsLayer) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_labList:add_1( l_rtsLayer )
        Self:f_buildingList:add_1( l_rtsLayer )
        Self:f_rtsLayerList:add_1( l_rtsLayer )
    RETURN NIL

    
METHOD addFactory_1(l_rtsLayer) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_factoryList:add_1( l_rtsLayer )
        Self:f_buildingList:add_1( l_rtsLayer )
        Self:f_rtsLayerList:add_1( l_rtsLayer )
    RETURN NIL

    
METHOD removeUnit_1(l_gameLayer) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_unitsList:remove_1( l_gameLayer )
        Self:f_rtsLayerList:remove_1( l_gameLayer )
    RETURN NIL

    
METHOD removeWaypoint_1(l_gameLayer) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_waypointsList:remove_1( l_gameLayer )
        Self:f_rtsLayerList:remove_1( l_gameLayer )
    RETURN NIL

    
METHOD getUnitsList_0() CLASS AdvancedPlayerOwnedRTSLayers
        RETURN Self:f_unitsList

    
METHOD getWaypointsList_0() CLASS AdvancedPlayerOwnedRTSLayers
        RETURN Self:f_waypointsList

    
METHOD getBaseList_0() CLASS AdvancedPlayerOwnedRTSLayers
        RETURN Self:f_baseList

    
METHOD getGarrisonList_0() CLASS AdvancedPlayerOwnedRTSLayers
        RETURN Self:f_garrisonList

    
METHOD getHouseList_0() CLASS AdvancedPlayerOwnedRTSLayers
        RETURN Self:f_houseList

    
METHOD getLabList_0() CLASS AdvancedPlayerOwnedRTSLayers
        RETURN Self:f_labList

    
METHOD getFactoryList_0() CLASS AdvancedPlayerOwnedRTSLayers
        RETURN Self:f_factoryList

    
METHOD getTotalBuildings_0() CLASS AdvancedPlayerOwnedRTSLayers
        RETURN JR_I32( JR_I32( JR_I32( JR_I32( Self:f_baseList:size_0() + Self:f_garrisonList:size_0() ) + Self:f_houseList:size_0() ) + Self:f_labList:size_0() ) + Self:f_factoryList:size_0() )

    
METHOD removeBuilding_1(l_layerInterface) CLASS AdvancedPlayerOwnedRTSLayers
        Self:f_buildingList:add_1( l_layerInterface )
        IF ::getBaseList_0():remove_1( l_layerInterface )
            Self:f_rtsLayerList:remove_1( l_layerInterface )
        ELSEIF ::getFactoryList_0():remove_1( l_layerInterface )
            Self:f_rtsLayerList:remove_1( l_layerInterface )
        ELSEIF ::getGarrisonList_0():remove_1( l_layerInterface )
            Self:f_rtsLayerList:remove_1( l_layerInterface )
        ELSEIF ::getLabList_0():remove_1( l_layerInterface )
            Self:f_rtsLayerList:remove_1( l_layerInterface )
        ELSEIF ::getHouseList_0():remove_1( l_layerInterface )
            Self:f_rtsLayerList:remove_1( l_layerInterface )
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS AdvancedPlayerOwnedRTSLayers
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::PlayerOwnedRTSLayers:toString_0() )
        l_stringBuffer:append_1( e" Bases: " )
        l_stringBuffer:appendint_1( ::getBaseList_0():size_0() )
        l_stringBuffer:append_1( e" Factory: " )
        l_stringBuffer:appendint_1( ::getFactoryList_0():size_0() )
        l_stringBuffer:append_1( e" Garrison: " )
        l_stringBuffer:appendint_1( ::getGarrisonList_0():size_0() )
        l_stringBuffer:append_1( e" Labs: " )
        l_stringBuffer:appendint_1( ::getLabList_0():size_0() )
        l_stringBuffer:append_1( e" Houses: " )
        l_stringBuffer:appendint_1( ::getHouseList_0():size_0() )
        l_stringBuffer:append_1( e" Waypoints: " )
        l_stringBuffer:appendint_1( ::getWaypointsList_0():size_0() )
        l_stringBuffer:append_1( e" Units: " )
        l_stringBuffer:appendint_1( ::getUnitsList_0():size_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD getBuildingList_0() CLASS AdvancedPlayerOwnedRTSLayers
        RETURN Self:f_buildingList



