// Generated Code Do Not Modify
// package org.allbinary.input.accelerometer
#include "hbclass.ch"

CREATE CLASS NoAccelerometerSensor INHERIT AllBinaryOrientationSensor
   METHOD initFields_NoAccelerometerSensor()
   METHOD jinit_NoAccelerometerSensor_0()
   METHOD getOrientation_0()
   METHOD onSensorChange_0()
ENDCLASS

CREATE CLASS NoAccelerometerSensor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoAccelerometerSensor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoAccelerometerSensor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoAccelerometerSensor_jstatics
   RETURN Self

METHOD initFields_NoAccelerometerSensor() CLASS NoAccelerometerSensor
   NoAccelerometerSensor_jcls()
   RETURN Self

    
METHOD jinit_NoAccelerometerSensor_0() CLASS NoAccelerometerSensor
   ::AllBinaryOrientationSensor:jinit_AllBinaryOrientationSensor_0()
   ::initFields_NoAccelerometerSensor()
   RETURN Self

    
METHOD getOrientation_0() CLASS NoAccelerometerSensor
        RETURN Orientation_jcls():f_NONE

    
METHOD onSensorChange_0() CLASS NoAccelerometerSensor
    RETURN NIL



