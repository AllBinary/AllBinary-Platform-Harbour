// Generated Code Do Not Modify
// package org.allbinary.input.magnetic.field
#include "hbclass.ch"

CREATE CLASS AllBinaryMagneticFieldSensor INHERIT AllBinarySensor
   MESSAGE initFields_AllBinaryMagneticFieldSensor METHOD jm1()
   MESSAGE jinit_AllBinaryMagneticFieldSensor_0 METHOD jm2()
ENDCLASS

CREATE CLASS AllBinaryMagneticFieldSensor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryMagneticFieldSensor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryMagneticFieldSensor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryMagneticFieldSensor_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryMagneticFieldSensor
   AllBinaryMagneticFieldSensor_jcls()
   RETURN Self

    
METHOD jm2() CLASS AllBinaryMagneticFieldSensor
   ::AllBinarySensor:jinit_AllBinarySensor_0()
   ::initFields_AllBinaryMagneticFieldSensor()
   RETURN Self



