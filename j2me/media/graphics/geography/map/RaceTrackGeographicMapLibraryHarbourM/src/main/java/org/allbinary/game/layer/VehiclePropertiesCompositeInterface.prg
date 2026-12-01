// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS VehiclePropertiesCompositeInterface INHERIT JObject
   MESSAGE jinit_VehiclePropertiesCompositeInterface_0 METHOD jm1()
   METHOD getVehicleProperties_0()
ENDCLASS

CREATE CLASS VehiclePropertiesCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VehiclePropertiesCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VehiclePropertiesCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VehiclePropertiesCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS VehiclePropertiesCompositeInterface
   RETURN Self

    
METHOD getVehicleProperties_0() CLASS VehiclePropertiesCompositeInterface
   Break( JR_AbstractMethod( "getVehicleProperties" ) )
   RETURN NIL



