// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS AllBinaryOrientationSensor INHERIT AllBinarySensor
   VAR f_sensorDataFloatArray
   VAR f_listener
   MESSAGE initFields_AllBinaryOrientationSensor METHOD jm1()
   MESSAGE setCompleteMotionGestureInputEventListener_1 METHOD jm2(l_completeMotionGestureInputEven_f2829dab93)
   METHOD jinit_AllBinaryOrientationSensor_0()
   METHOD getOrientation_0()
ENDCLASS

CREATE CLASS AllBinaryOrientationSensor_jstatics
   VAR f_NULL_ALLBINARY_ORIENTATION_SENSOR
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryOrientationSensor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryOrientationSensor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryOrientationSensor_jstatics
    ::f_NULL_ALLBINARY_ORIENTATION_SENSOR := AllBinaryOrientationSensor():jinit_AllBinaryOrientationSensor_0()
   RETURN Self

METHOD jm1() CLASS AllBinaryOrientationSensor
   AllBinaryOrientationSensor_jcls()
    ::f_sensorDataFloatArray := PrimitiveFloatUtil_jcls():getArrayInstance_0()
    ::f_listener := NoCompleteMotionGestureInputEventListener_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_completeMotionGestureInputEven_f2829dab93) CLASS AllBinaryOrientationSensor
        Self:f_listener := l_completeMotionGestureInputEven_f2829dab93
    RETURN NIL

    
METHOD jinit_AllBinaryOrientationSensor_0() CLASS AllBinaryOrientationSensor
   ::AllBinarySensor:jinit_AllBinarySensor_0()
   ::initFields_AllBinaryOrientationSensor()
   RETURN Self

    
METHOD getOrientation_0() CLASS AllBinaryOrientationSensor
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )



