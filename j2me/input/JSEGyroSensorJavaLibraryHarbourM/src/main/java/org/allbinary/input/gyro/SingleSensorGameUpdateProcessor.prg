// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS SingleSensorGameUpdateProcessor INHERIT SensorGameUpdateProcessor
   VAR f_accelerometerSensorUpdateProcessor
   VAR f_gyroSensorUpdateProcessor
   MESSAGE initFields_SingleSensorGameUpdateProcessor METHOD jm1()
   MESSAGE jinit_SingleSensorGameUpdateProcessor_0 METHOD jm2()
   METHOD process_1(l_anyType)
   METHOD sendNotifications_1(l_anyType)
ENDCLASS

CREATE CLASS SingleSensorGameUpdateProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SingleSensorGameUpdateProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SingleSensorGameUpdateProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SingleSensorGameUpdateProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SingleSensorGameUpdateProcessor
   SingleSensorGameUpdateProcessor_jcls()
    ::f_accelerometerSensorUpdateProcessor := AccelerometerSensorUpdateProcessor():jinit_AccelerometerSensorUpdateProcessor_0()
    ::f_gyroSensorUpdateProcessor := GyroSensorUpdateProcessor():jinit_GyroSensorUpdateProcessor_0()
   RETURN Self

METHOD jm2() CLASS SingleSensorGameUpdateProcessor
   ::SensorGameUpdateProcessor:jinit_SensorGameUpdateProcessor_0()
   ::initFields_SingleSensorGameUpdateProcessor()
   RETURN Self

    
METHOD process_1(l_anyType) CLASS SingleSensorGameUpdateProcessor
        ::setNoSensors_0()
    RETURN NIL

    
METHOD sendNotifications_1(l_anyType) CLASS SingleSensorGameUpdateProcessor
    RETURN NIL



