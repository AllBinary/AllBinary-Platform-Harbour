// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS OrientationData INHERIT JObject
   VAR f_ORIENTATION_SENSOR_INPUT
   VAR f_ORIENTATION_TYPE
   METHOD initFields_OrientationData()
   METHOD jinit_OrientationData_0()
ENDCLASS

CREATE CLASS OrientationData_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OrientationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrientationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrientationData_jstatics
    ::f_SINGLETON := OrientationData():jinit_OrientationData_0()
   RETURN Self

METHOD initFields_OrientationData() CLASS OrientationData
   OrientationData_jcls()
    ::f_ORIENTATION_SENSOR_INPUT := e"Orientation Sensor Input"
    ::f_ORIENTATION_TYPE := e"Orientation Type"
   RETURN Self

    
METHOD jinit_OrientationData_0() CLASS OrientationData
   ::JObject:jinit_JObject_0()
   ::initFields_OrientationData()
   RETURN Self

    
METHOD getInstance_0() CLASS OrientationData_jstatics
        RETURN OrientationData_jcls():f_SINGLETON



