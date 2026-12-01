// Generated Code Do Not Modify
// package org.allbinary.input.accelerometer
#include "hbclass.ch"

CREATE CLASS AccelerometerSensorFactory INHERIT JObject
   MESSAGE initFields_AccelerometerSensorFactory METHOD jm1()
   METHOD jinit_AccelerometerSensorFactory_0()
ENDCLASS

CREATE CLASS AccelerometerSensorFactory_jstatics
   VAR f_allBinaryAccelerometerSensor
   METHOD jclinit()
   METHOD init_0()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AccelerometerSensorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AccelerometerSensorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AccelerometerSensorFactory_jstatics
    ::f_allBinaryAccelerometerSensor := AllBinaryOrientationSensor_jcls():f_NULL_ALLBINARY_ORIENTATION_SENSOR
   RETURN Self

METHOD jm1() CLASS AccelerometerSensorFactory
   AccelerometerSensorFactory_jcls()
   RETURN Self

METHOD jinit_AccelerometerSensorFactory_0() CLASS AccelerometerSensorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AccelerometerSensorFactory()
   RETURN Self

    
METHOD init_0() CLASS AccelerometerSensorFactory_jstatics
   LOCAL l_features, l_sensorFeatureFactory
        l_features := Features_jcls():getInstance_0()
        l_sensorFeatureFactory := SensorFeatureFactory_jcls():getInstance_0()
        IF l_features:isFeature_1( l_sensorFeatureFactory:f_ORIENTATION_SENSORS )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Orientation Sensors" ) ) )
        ELSEIF l_features:isFeature_1( l_sensorFeatureFactory:f_SIMULATED_ORIENTATION_SENSORS )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Simulation Sensors" ) ) )
        ELSEIF l_features:isFeature_1( l_sensorFeatureFactory:f_NO_ORIENTATION )
            AccelerometerSensorFactory_jcls():f_allBinaryAccelerometerSensor := NoAccelerometerSensor():jinit_NoAccelerometerSensor_0()
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Such SensorFeature" ) ) )
        ENDIF
    RETURN NIL

    
METHOD getInstance_0() CLASS AccelerometerSensorFactory_jstatics
        RETURN AccelerometerSensorFactory_jcls():f_allBinaryAccelerometerSensor



