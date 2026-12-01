// Generated Code Do Not Modify
// package org.allbinary.input
#include "hbclass.ch"

CREATE CLASS AllBinarySensor INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_AllBinarySensor()
   METHOD jifaces()
   METHOD jinit_AllBinarySensor_0()
   METHOD init_0()
   METHOD update_0()
   METHOD getId_0()
   METHOD shutdown_0()
   METHOD onSensorChange_0()
ENDCLASS

CREATE CLASS AllBinarySensor_jstatics
   VAR f_NULL_ALLBINARY_SENSOR
   VAR f_max INIT 100
   METHOD jclinit()
   METHOD setMax_1(l_max)
   METHOD getMax_0()
ENDCLASS

FUNCTION AllBinarySensor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinarySensor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinarySensor_jstatics
    ::f_NULL_ALLBINARY_SENSOR := AllBinarySensor():jinit_AllBinarySensor_0()
   RETURN Self

METHOD initFields_AllBinarySensor() CLASS AllBinarySensor
   AllBinarySensor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AllBinarySensor
   RETURN " AllBinarySensorListener " + ::JObject:jifaces()

    
METHOD jinit_AllBinarySensor_0() CLASS AllBinarySensor
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinarySensor()
   RETURN Self

    
METHOD init_0() CLASS AllBinarySensor
    RETURN NIL

    
METHOD update_0() CLASS AllBinarySensor
    RETURN NIL

    
METHOD setMax_1(l_max) CLASS AllBinarySensor_jstatics
        AllBinarySensor_jcls():f_max := l_max
    RETURN NIL

    
METHOD getMax_0() CLASS AllBinarySensor_jstatics
        RETURN AllBinarySensor_jcls():f_max

    
METHOD getId_0() CLASS AllBinarySensor
        RETURN AllBinarySensor_jcls():getMax_0()

    
METHOD shutdown_0() CLASS AllBinarySensor
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"shutdown" )
    RETURN NIL

    
METHOD onSensorChange_0() CLASS AllBinarySensor
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
    RETURN NIL



