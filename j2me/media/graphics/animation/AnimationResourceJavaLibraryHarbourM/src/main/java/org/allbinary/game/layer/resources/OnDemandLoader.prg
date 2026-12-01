// Generated Code Do Not Modify
// package org.allbinary.game.layer.resources
#include "hbclass.ch"

CREATE CLASS OnDemandLoader INHERIT JObject
   VAR f_onDemandResourcesFactory
   VAR f_gameLayerPlacementInterfaceBas_2330afbadd
   VAR f_resourceAnimationInterfaceFact_e14e2500da
   METHOD initFields_OnDemandLoader()
   METHOD jinit_OnDemandLoader_3(l_onDemandResourcesFactory, l_gameLayerPlacementInterfaceBas_e3adcceb97, l_resourceAnimationInterfaceFact_cee367b360)
   METHOD init_3(l_imageCache, l_level, l_loadingString)
   METHOD initAll_2(l_imageCache, l_loadingString)
   METHOD initLevel_4(l_layerPlacementInterfaceBasicAr_d17c6072c5, l_imageCache, l_level, l_loadingString)
ENDCLASS

CREATE CLASS OnDemandLoader_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OnDemandLoader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OnDemandLoader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OnDemandLoader_jstatics
   RETURN Self

METHOD initFields_OnDemandLoader() CLASS OnDemandLoader
   OnDemandLoader_jcls()
   RETURN Self

    
METHOD jinit_OnDemandLoader_3(l_onDemandResourcesFactory, l_gameLayerPlacementInterfaceBas_e3adcceb97, l_resourceAnimationInterfaceFact_cee367b360) CLASS OnDemandLoader
   ::JObject:jinit_JObject_0()
   ::initFields_OnDemandLoader()
        Self:f_onDemandResourcesFactory := l_onDemandResourcesFactory
        Self:f_gameLayerPlacementInterfaceBas_2330afbadd := l_gameLayerPlacementInterfaceBas_e3adcceb97
        Self:f_resourceAnimationInterfaceFact_e14e2500da := l_resourceAnimationInterfaceFact_cee367b360
   RETURN Self

    
METHOD init_3(l_imageCache, l_level, l_loadingString) CLASS OnDemandLoader
   LOCAL l_resourceLoadingLevelFactory, l_layerPlacementInterfaceBasicAr_d17c6072c5
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
        IF Features_jcls():getInstance_0():isFeature_1( MainFeatureFactory_jcls():getInstance_0():f_LOAD_ALL )
            IF Self:f_resourceAnimationInterfaceFact_e14e2500da:isInitialized_0()
                RETURN NIL
            ENDIF
            ::initAll_2( l_imageCache, l_loadingString )
        ELSEIF ( l_level != l_resourceLoadingLevelFactory:f_LOAD_ALL:getLevel_0() )
            l_layerPlacementInterfaceBasicAr_d17c6072c5 := Self:f_gameLayerPlacementInterfaceBas_2330afbadd:getInstance_1( l_level )
            ::initLevel_4( l_layerPlacementInterfaceBasicAr_d17c6072c5, l_imageCache, l_level, l_loadingString )
        ENDIF
    RETURN NIL

    
METHOD initAll_2(l_imageCache, l_loadingString) CLASS OnDemandLoader
   LOCAL l_index, l_portion, l_onDemandResources, l_onDemandIndex
        l_index := 0
        l_portion := 120
        l_onDemandResources := NIL
        l_onDemandIndex := Self:f_onDemandResourcesFactory:size_0()
        DO WHILE ( ( ( --l_onDemandIndex ) >= 0 ) )
            l_onDemandResources := Self:f_onDemandResourcesFactory:remove_1( l_onDemandIndex )
            IF ( ! JR_Eq( l_onDemandResources, OnDemandResources_jcls():f_NULL_ON_DEMAND_RESOURCES ) )
                l_index := l_onDemandResources:initAt_5( l_imageCache, Self:f_resourceAnimationInterfaceFact_e14e2500da, l_portion, l_loadingString, l_index )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD initLevel_4(l_layerPlacementInterfaceBasicAr_d17c6072c5, l_imageCache, l_level, l_loadingString) CLASS OnDemandLoader
   LOCAL l_commonStrings, l_portion, l_index, l_onDemandArray, l_onDemandResources, l_onDemandIndex
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_portion := 120
        l_index := 0
        l_onDemandArray := l_layerPlacementInterfaceBasicAr_d17c6072c5:getOnDemandResources_0()
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( l_commonStrings:f_START ):appendint_1( Len( l_onDemandArray ) ):toString_0(), Self, e"initLevel" )
        l_onDemandResources := NIL
        l_onDemandIndex := Len( l_onDemandArray )
        DO WHILE ( ( ( --l_onDemandIndex ) >= 0 ) )
            l_onDemandResources := Self:f_onDemandResourcesFactory:remove_1( l_onDemandArray[ l_onDemandIndex + 1 ] )
            IF ( ! JR_Eq( l_onDemandResources, OnDemandResources_jcls():f_NULL_ON_DEMAND_RESOURCES ) )
                l_index := l_onDemandResources:initAt_5( l_imageCache, Self:f_resourceAnimationInterfaceFact_e14e2500da, l_portion, l_loadingString, l_index )
            ENDIF
        ENDDO
    RETURN NIL



