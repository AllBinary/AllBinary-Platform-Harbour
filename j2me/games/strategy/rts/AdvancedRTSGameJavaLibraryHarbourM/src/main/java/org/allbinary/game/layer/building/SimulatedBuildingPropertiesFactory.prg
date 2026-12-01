// Generated Code Do Not Modify
// package org.allbinary.game.layer.building
#include "hbclass.ch"

CREATE CLASS SimulatedBuildingPropertiesFactory INHERIT BuildingPropertiesFactory
   MESSAGE initFields_SimulatedBuildingProp_25b7bf0d94 METHOD jm1()
   MESSAGE jinit_SimulatedBuildingPropertiesFactory_0 METHOD jm2()
   METHOD getEfficiencyPerLevel_1(l_buildingLayer)
   METHOD getDamageFloaters_1(l_buildingLayer)
   METHOD getHealthBar_1(l_buildingLayer)
   METHOD getHashtable_0()
   METHOD getTrackingEvent_1(l_buildingLayer)
ENDCLASS

CREATE CLASS SimulatedBuildingPropertiesFactory_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SimulatedBuildingPropertiesFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimulatedBuildingPropertiesFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimulatedBuildingPropertiesFactory_jstatics
    ::f_instanceC := SimulatedBuildingPropertiesFactory():jinit_SimulatedBuildingPropertiesFactory_0()
   RETURN Self

METHOD jm1() CLASS SimulatedBuildingPropertiesFactory
   SimulatedBuildingPropertiesFactory_jcls()
   RETURN Self

METHOD jm2() CLASS SimulatedBuildingPropertiesFactory
   ::BuildingPropertiesFactory:jinit_BuildingPropertiesFactory_0()
   ::initFields_SimulatedBuildingProp_25b7bf0d94()
   RETURN Self

    
METHOD getInstance_0() CLASS SimulatedBuildingPropertiesFactory_jstatics
        RETURN SimulatedBuildingPropertiesFactory_jcls():f_instanceC

    
METHOD getEfficiencyPerLevel_1(l_buildingLayer) CLASS SimulatedBuildingPropertiesFactory
        RETURN 0

    
METHOD getDamageFloaters_1(l_buildingLayer) CLASS SimulatedBuildingPropertiesFactory
   LOCAL l_damageFloaters
        l_damageFloaters := DamageFloaters_jcls():getInstance_0()
        Self:f_damageFloatersPaintableInterface := l_damageFloaters
        RETURN l_damageFloaters

    
METHOD getHealthBar_1(l_buildingLayer) CLASS SimulatedBuildingPropertiesFactory
        RETURN NullPaintable_jcls():getInstance_0()

    
METHOD getHashtable_0() CLASS SimulatedBuildingPropertiesFactory
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE

    
METHOD getTrackingEvent_1(l_buildingLayer) CLASS SimulatedBuildingPropertiesFactory
        RETURN TrackingEvent():jinit_TrackingEvent_1( TrackingEventHandler_jcls():getInstance_0() )



