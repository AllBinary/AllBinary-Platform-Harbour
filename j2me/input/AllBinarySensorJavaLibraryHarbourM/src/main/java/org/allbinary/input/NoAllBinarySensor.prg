// Generated Code Do Not Modify
// package org.allbinary.input
#include "hbclass.ch"

CREATE CLASS NoAllBinarySensor INHERIT AllBinarySensor
   METHOD initFields_NoAllBinarySensor()
   METHOD jinit_NoAllBinarySensor_0()
ENDCLASS

CREATE CLASS NoAllBinarySensor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoAllBinarySensor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoAllBinarySensor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoAllBinarySensor_jstatics
    ::f_instance := NoAllBinarySensor():jinit_NoAllBinarySensor_0()
   RETURN Self

METHOD initFields_NoAllBinarySensor() CLASS NoAllBinarySensor
   NoAllBinarySensor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS NoAllBinarySensor_jstatics
        RETURN NoAllBinarySensor_jcls():f_instance

    
METHOD jinit_NoAllBinarySensor_0() CLASS NoAllBinarySensor
   ::AllBinarySensor:jinit_AllBinarySensor_0()
   ::initFields_NoAllBinarySensor()
   RETURN Self



