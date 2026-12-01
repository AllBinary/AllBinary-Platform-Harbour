// Generated Code Do Not Modify
// package org.allbinary.input.magnetic.field
#include "hbclass.ch"

CREATE CLASS NoMagneticFieldSensor INHERIT AllBinaryMagneticFieldSensor
   METHOD initFields_NoMagneticFieldSensor()
   METHOD jifaces()
   METHOD jinit_NoMagneticFieldSensor_0()
   METHOD getOrientation_0()
   METHOD onSensorChange_0()
ENDCLASS

CREATE CLASS NoMagneticFieldSensor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoMagneticFieldSensor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoMagneticFieldSensor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoMagneticFieldSensor_jstatics
   RETURN Self

METHOD initFields_NoMagneticFieldSensor() CLASS NoMagneticFieldSensor
   NoMagneticFieldSensor_jcls()
   RETURN Self

METHOD jifaces() CLASS NoMagneticFieldSensor
   RETURN " AllBinarySensorListener " + ::AllBinaryMagneticFieldSensor:jifaces()

METHOD jinit_NoMagneticFieldSensor_0() CLASS NoMagneticFieldSensor
   ::AllBinaryMagneticFieldSensor:jinit_AllBinaryMagneticFieldSensor_0()
   ::initFields_NoMagneticFieldSensor()
   RETURN Self

    
METHOD getOrientation_0() CLASS NoMagneticFieldSensor
        RETURN Orientation_jcls():f_NONE

    
METHOD onSensorChange_0() CLASS NoMagneticFieldSensor
    RETURN NIL



