// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS VehicleProperties INHERIT JObject
   VAR f_velocityProperties
   VAR f_vehicleFrictionProperties
   METHOD initFields_VehicleProperties()
   METHOD jinit_VehicleProperties_2(l_velocityProperties, l_vehicleFrictionProperties)
   METHOD getVehicleFrictionProperties_0()
   METHOD setVehicleFrictionProperties_1(l_vehicleFrictionProperties)
   METHOD getVelocityProperties_0()
ENDCLASS

CREATE CLASS VehicleProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VehicleProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VehicleProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VehicleProperties_jstatics
   RETURN Self

METHOD initFields_VehicleProperties() CLASS VehicleProperties
   VehicleProperties_jcls()
   RETURN Self

    
METHOD jinit_VehicleProperties_2(l_velocityProperties, l_vehicleFrictionProperties) CLASS VehicleProperties
   ::JObject:jinit_JObject_0()
   ::initFields_VehicleProperties()
        Self:f_velocityProperties := l_velocityProperties
        Self:f_vehicleFrictionProperties := l_vehicleFrictionProperties
   RETURN Self

    
METHOD getVehicleFrictionProperties_0() CLASS VehicleProperties
        RETURN Self:f_vehicleFrictionProperties

    
METHOD setVehicleFrictionProperties_1(l_vehicleFrictionProperties) CLASS VehicleProperties
        Self:f_vehicleFrictionProperties := l_vehicleFrictionProperties
    RETURN NIL

    
METHOD getVelocityProperties_0() CLASS VehicleProperties
        RETURN Self:f_velocityProperties



