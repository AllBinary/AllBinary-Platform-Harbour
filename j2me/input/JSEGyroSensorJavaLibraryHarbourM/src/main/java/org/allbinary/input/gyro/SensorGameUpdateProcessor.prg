// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS SensorGameUpdateProcessor INHERIT JObject
   VAR f_inputSensor
   METHOD initFields_SensorGameUpdateProcessor()
   METHOD jinit_SensorGameUpdateProcessor_0()
   METHOD setInputSensor_1(l_inputSensor)
   METHOD getInputSensor_0()
   METHOD process_1(l_anyType)
   METHOD sendNotifications_1(l_anyType)
   METHOD isAnySensor_0()
   METHOD setNoSensors_0()
ENDCLASS

CREATE CLASS SensorGameUpdateProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SensorGameUpdateProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SensorGameUpdateProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SensorGameUpdateProcessor_jstatics
   RETURN Self

METHOD initFields_SensorGameUpdateProcessor() CLASS SensorGameUpdateProcessor
   SensorGameUpdateProcessor_jcls()
   RETURN Self

METHOD jinit_SensorGameUpdateProcessor_0() CLASS SensorGameUpdateProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_SensorGameUpdateProcessor()
   RETURN Self

    
METHOD setInputSensor_1(l_inputSensor) CLASS SensorGameUpdateProcessor
        Self:f_inputSensor := l_inputSensor
    RETURN NIL

    
METHOD getInputSensor_0() CLASS SensorGameUpdateProcessor
        RETURN Self:f_inputSensor

    
METHOD process_1(l_anyType) CLASS SensorGameUpdateProcessor
    RETURN NIL

    
METHOD sendNotifications_1(l_anyType) CLASS SensorGameUpdateProcessor
    RETURN NIL

    
METHOD isAnySensor_0() CLASS SensorGameUpdateProcessor
        IF ( JR_Eq( Self:f_inputSensor, NoAllBinarySensor_jcls():getInstance_0() ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD setNoSensors_0() CLASS SensorGameUpdateProcessor
        GyroSensorFactory_jcls():getInstance_0():setCompleteMotionGestureInputEventListener_1( NoCompleteMotionGestureInputEventListener_jcls():getInstance_0() )
        AccelerometerSensorFactory_jcls():getInstance_0():setCompleteMotionGestureInputEventListener_1( NoCompleteMotionGestureInputEventListener_jcls():getInstance_0() )
        ::setInputSensor_1( NoAllBinarySensor_jcls():getInstance_0() )
    RETURN NIL



