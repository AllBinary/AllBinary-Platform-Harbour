// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS NoGyroSensor INHERIT AllBinaryOrientationSensor
   METHOD initFields_NoGyroSensor()
   METHOD jifaces()
   METHOD jinit_NoGyroSensor_0()
   METHOD getOrientation_0()
   METHOD onSensorChange_0()
ENDCLASS

CREATE CLASS NoGyroSensor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoGyroSensor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoGyroSensor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoGyroSensor_jstatics
   RETURN Self

METHOD initFields_NoGyroSensor() CLASS NoGyroSensor
   NoGyroSensor_jcls()
   RETURN Self

METHOD jifaces() CLASS NoGyroSensor
   RETURN " AllBinarySensorListener " + ::AllBinaryOrientationSensor:jifaces()

    
METHOD jinit_NoGyroSensor_0() CLASS NoGyroSensor
   ::AllBinaryOrientationSensor:jinit_AllBinaryOrientationSensor_0()
   ::initFields_NoGyroSensor()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD getOrientation_0() CLASS NoGyroSensor
        RETURN Orientation_jcls():f_NONE

    
METHOD onSensorChange_0() CLASS NoGyroSensor
    RETURN NIL



