// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS VehicleFrictionProperties INHERIT FrictionProperties
   VAR f_TIRE_FRICTION_NOMINATOR INIT 0
   VAR f_BRAKE_FRICTION_NOMINATOR INIT 0
   VAR f_AIR_FRICTION_NOMINATOR INIT 0
   VAR f_CRASH_FRICTION_NOMINATOR INIT 0
   METHOD initFields_VehicleFrictionProperties()
   METHOD jinit_VehicleFrictionProperties_4(l_tireFriction, l_brakeFriction, l_airFriction, l_crashFriction)
   METHOD getTireFrictionNominator_0()
   METHOD getBrakeFrictionNominator_0()
   METHOD getAirFrictionNominator_0()
   METHOD getCrashFrictionNominator_0()
ENDCLASS

CREATE CLASS VehicleFrictionProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VehicleFrictionProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VehicleFrictionProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VehicleFrictionProperties_jstatics
   RETURN Self

METHOD initFields_VehicleFrictionProperties() CLASS VehicleFrictionProperties
   VehicleFrictionProperties_jcls()
   RETURN Self

    
METHOD jinit_VehicleFrictionProperties_4(l_tireFriction, l_brakeFriction, l_airFriction, l_crashFriction) CLASS VehicleFrictionProperties
   ::FrictionProperties:jinit_FrictionProperties_0()
   ::initFields_VehicleFrictionProperties()
        Self:f_TIRE_FRICTION_NOMINATOR := JR_I32( FrictionData_jcls():getFrictionDenominator_0() - l_tireFriction )
        Self:f_BRAKE_FRICTION_NOMINATOR := JR_I32( FrictionData_jcls():getFrictionDenominator_0() - l_brakeFriction )
        Self:f_AIR_FRICTION_NOMINATOR := JR_I32( FrictionData_jcls():getFrictionDenominator_0() - l_airFriction )
        Self:f_CRASH_FRICTION_NOMINATOR := JR_I32( FrictionData_jcls():getFrictionDenominator_0() - l_crashFriction )
   RETURN Self

    
METHOD getTireFrictionNominator_0() CLASS VehicleFrictionProperties
        RETURN Self:f_TIRE_FRICTION_NOMINATOR

    
METHOD getBrakeFrictionNominator_0() CLASS VehicleFrictionProperties
        RETURN Self:f_BRAKE_FRICTION_NOMINATOR

    
METHOD getAirFrictionNominator_0() CLASS VehicleFrictionProperties
        RETURN Self:f_AIR_FRICTION_NOMINATOR

    
METHOD getCrashFrictionNominator_0() CLASS VehicleFrictionProperties
        RETURN Self:f_CRASH_FRICTION_NOMINATOR



