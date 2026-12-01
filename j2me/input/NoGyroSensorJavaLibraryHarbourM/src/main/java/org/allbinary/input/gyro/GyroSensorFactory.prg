// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS GyroSensorFactory INHERIT JObject
   METHOD initFields_GyroSensorFactory()
   METHOD jinit_GyroSensorFactory_0()
ENDCLASS

CREATE CLASS GyroSensorFactory_jstatics
   VAR f_allBinaryGyroSensor
   METHOD jclinit()
   METHOD init_0()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GyroSensorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GyroSensorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GyroSensorFactory_jstatics
    ::f_allBinaryGyroSensor := AllBinaryOrientationSensor_jcls():f_NULL_ALLBINARY_ORIENTATION_SENSOR
   RETURN Self

METHOD initFields_GyroSensorFactory() CLASS GyroSensorFactory
   GyroSensorFactory_jcls()
   RETURN Self

METHOD jinit_GyroSensorFactory_0() CLASS GyroSensorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GyroSensorFactory()
   RETURN Self

    
METHOD init_0() CLASS GyroSensorFactory_jstatics
        GyroSensorFactory_jcls():f_allBinaryGyroSensor := NoGyroSensor():jinit_NoGyroSensor_0()
    RETURN NIL

    
METHOD getInstance_0() CLASS GyroSensorFactory_jstatics
        RETURN GyroSensorFactory_jcls():f_allBinaryGyroSensor



