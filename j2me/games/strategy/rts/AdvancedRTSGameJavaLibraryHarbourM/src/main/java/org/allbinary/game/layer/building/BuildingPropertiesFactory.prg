// Generated Code Do Not Modify
// package org.allbinary.game.layer.building
#include "hbclass.ch"

CREATE CLASS BuildingPropertiesFactory INHERIT JObject
   VAR f_damageFloatersPaintableInterface
   METHOD initFields_BuildingPropertiesFactory()
   METHOD jinit_BuildingPropertiesFactory_0()
   METHOD getEfficiencyPerLevel_1(l_buildingLayer)
   METHOD getDamageFloaters_1(l_buildingLayer)
   METHOD getHealthBar_1(l_buildingLayer)
   METHOD getHashtable_0()
   METHOD getTrackingEvent_1(l_buildingLayer)
ENDCLASS

CREATE CLASS BuildingPropertiesFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BuildingPropertiesFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingPropertiesFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingPropertiesFactory_jstatics
    ::f_instance := BuildingPropertiesFactory():jinit_BuildingPropertiesFactory_0()
   RETURN Self

METHOD initFields_BuildingPropertiesFactory() CLASS BuildingPropertiesFactory
   BuildingPropertiesFactory_jcls()
    ::f_damageFloatersPaintableInterface := NullPaintable_jcls():getInstance_0()
   RETURN Self

METHOD jinit_BuildingPropertiesFactory_0() CLASS BuildingPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BuildingPropertiesFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BuildingPropertiesFactory_jstatics
        RETURN BuildingPropertiesFactory_jcls():f_instance

    
METHOD getEfficiencyPerLevel_1(l_buildingLayer) CLASS BuildingPropertiesFactory
        RETURN JR_I32( JR_IDiv( 10000, l_buildingLayer:getMaxLevel_0() ) + JR_IRem( 10000, l_buildingLayer:getMaxLevel_0() ) )

    
METHOD getDamageFloaters_1(l_buildingLayer) CLASS BuildingPropertiesFactory
   LOCAL l_damageFloaters
        l_damageFloaters := DamageFloaters_jcls():getInstance_0()
        IF Features_jcls():getInstance_0():isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_DAMAGE_FLOATERS )
            l_damageFloaters := PtsDamageFloaters():jinit_PtsDamageFloaters_1( l_buildingLayer )
            Self:f_damageFloatersPaintableInterface := l_damageFloaters
        ELSE
            l_damageFloaters := DamageFloaters():jinit_DamageFloaters_0()
        ENDIF
        RETURN l_damageFloaters

    
METHOD getHealthBar_1(l_buildingLayer) CLASS BuildingPropertiesFactory
   LOCAL l_healthBar
        l_healthBar := NullPaintable_jcls():getInstance_0()
        IF Features_jcls():getInstance_0():isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_HEALTH_BARS )
            l_healthBar := HealthBar():jinit_HealthBar_4( l_buildingLayer, l_buildingLayer:getHealthInterface_0(), HealthBarTwodAnimation():jinit_HealthBarTwodAnimation_2( l_buildingLayer, BasicHudFactory_jcls():getInstance_0():f_BOTTOMLEFT ), JR_I32( - ( 1 ) ) )
        ENDIF
        RETURN l_healthBar

    
METHOD getHashtable_0() CLASS BuildingPropertiesFactory
        RETURN StdUtil_jcls():getInstance_0():createHashtable_0()

    
METHOD getTrackingEvent_1(l_buildingLayer) CLASS BuildingPropertiesFactory
        RETURN TrackingEvent():jinit_TrackingEvent_1( l_buildingLayer )



