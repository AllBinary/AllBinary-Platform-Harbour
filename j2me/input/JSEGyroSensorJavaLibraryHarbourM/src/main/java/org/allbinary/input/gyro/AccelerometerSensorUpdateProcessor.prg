// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS AccelerometerSensorUpdateProcessor INHERIT Processor
   MESSAGE initFields_AccelerometerSensorUp_250d48d611 METHOD jm1()
   MESSAGE jinit_AccelerometerSensorUpdateProcessor_0 METHOD jm2()
   METHOD process_0()
ENDCLASS

CREATE CLASS AccelerometerSensorUpdateProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AccelerometerSensorUpdateProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AccelerometerSensorUpdateProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AccelerometerSensorUpdateProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS AccelerometerSensorUpdateProcessor
   AccelerometerSensorUpdateProcessor_jcls()
   RETURN Self

METHOD jm2() CLASS AccelerometerSensorUpdateProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_AccelerometerSensorUp_250d48d611()
   RETURN Self

    
METHOD process_0() CLASS AccelerometerSensorUpdateProcessor
   LOCAL l_sensorFeatureFactory
        l_sensorFeatureFactory := SensorFeatureFactory_jcls():getInstance_0()
        IF Features_jcls():getInstance_0():isFeature_1( l_sensorFeatureFactory:f_ORIENTATION_SENSORS )
            AccelerometerSensorFactory_jcls():getInstance_0():setCompleteMotionGestureInputEventListener_1( SingleKeyPressGameKeyFromMotionG_09e1f754e1():jinit_SingleKeyPressGameKeyFromM_fc27c9520d() )
        ELSEIF Features_jcls():getInstance_0():isFeature_1( l_sensorFeatureFactory:f_SIMULATED_ORIENTATION_SENSORS )
            AccelerometerSensorFactory_jcls():getInstance_0():setCompleteMotionGestureInputEventListener_1( SingleKeyPressGameKeyFromMotionG_09e1f754e1():jinit_SingleKeyPressGameKeyFromM_fc27c9520d() )
        ELSEIF Features_jcls():getInstance_0():isFeature_1( l_sensorFeatureFactory:f_NO_ORIENTATION )
            AccelerometerSensorFactory_jcls():getInstance_0():setCompleteMotionGestureInputEventListener_1( NoCompleteMotionGestureInputEventListener_jcls():getInstance_0() )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Sensor Feature Not Set" ) ) )
        ENDIF
    RETURN NIL



