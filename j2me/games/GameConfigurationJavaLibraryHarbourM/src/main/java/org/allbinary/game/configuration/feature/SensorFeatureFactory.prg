// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS SensorFeatureFactory INHERIT JObject
   VAR f_NO_ORIENTATION
   VAR f_ORIENTATION_SENSORS
   VAR f_SIMULATED_ORIENTATION_SENSORS
   VAR f_YAW
   VAR f_YAW_MINUS_RIGHT_PLUS_LEFT
   VAR f_YAW_MINUS_LEFT_PLUS_RIGHT
   VAR f_PITCH
   VAR f_ROLL
   METHOD initFields_SensorFeatureFactory()
   METHOD jinit_SensorFeatureFactory_0()
ENDCLASS

CREATE CLASS SensorFeatureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SensorFeatureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SensorFeatureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SensorFeatureFactory_jstatics
    ::f_instance := SensorFeatureFactory():jinit_SensorFeatureFactory_0()
   RETURN Self

METHOD initFields_SensorFeatureFactory() CLASS SensorFeatureFactory
   SensorFeatureFactory_jcls()
    ::f_NO_ORIENTATION := SensorFeature():jinit_SensorFeature_1( e"No Orientation" )
    ::f_ORIENTATION_SENSORS := SensorFeature():jinit_SensorFeature_1( e"Orientation Sensors" )
    ::f_SIMULATED_ORIENTATION_SENSORS := SensorFeature():jinit_SensorFeature_1( e"Simulated Orientation Sensors" )
    ::f_YAW := SensorFeature():jinit_SensorFeature_1( e"Yaw" )
    ::f_YAW_MINUS_RIGHT_PLUS_LEFT := SensorFeature():jinit_SensorFeature_1( e"Yaw -Right +Left" )
    ::f_YAW_MINUS_LEFT_PLUS_RIGHT := SensorFeature():jinit_SensorFeature_1( e"Yaw -Left +Right " )
    ::f_PITCH := SensorFeature():jinit_SensorFeature_1( e"Pitch" )
    ::f_ROLL := SensorFeature():jinit_SensorFeature_1( e"Roll" )
   RETURN Self

    
METHOD getInstance_0() CLASS SensorFeatureFactory_jstatics
        RETURN SensorFeatureFactory_jcls():f_instance

    
METHOD jinit_SensorFeatureFactory_0() CLASS SensorFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SensorFeatureFactory()
   RETURN Self



