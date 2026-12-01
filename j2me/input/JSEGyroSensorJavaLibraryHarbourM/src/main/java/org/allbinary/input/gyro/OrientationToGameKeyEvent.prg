// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS OrientationToGameKeyEvent INHERIT JObject
   VAR f_allBinaryGyroSensor
   VAR f_MIN INIT 0
   METHOD initFields_OrientationToGameKeyEvent()
   METHOD jinit_OrientationToGameKeyEvent_0()
   METHOD setAllBinaryGyroSensor_1(l_allBinaryGyroSensor)
   METHOD getAllBinaryGyroSensor_0()
   METHOD process_0()
   METHOD updateGameKeyEvents_4(l_orientation, l_yaw, l_pitch, l_roll)
ENDCLASS

CREATE CLASS OrientationToGameKeyEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrientationToGameKeyEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrientationToGameKeyEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrientationToGameKeyEvent_jstatics
   RETURN Self

METHOD initFields_OrientationToGameKeyEvent() CLASS OrientationToGameKeyEvent
   OrientationToGameKeyEvent_jcls()
    ::f_MIN := 15
   RETURN Self

    
METHOD jinit_OrientationToGameKeyEvent_0() CLASS OrientationToGameKeyEvent
   ::JObject:jinit_JObject_0()
   ::initFields_OrientationToGameKeyEvent()
        IF Features_jcls():getInstance_0():isFeature_1( SensorFeatureFactory_jcls():getInstance_0():f_NO_ORIENTATION )
            Self:f_allBinaryGyroSensor := NoGyroSensor():jinit_NoGyroSensor_0()
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Such Feature" ) ) )
        ENDIF
   RETURN Self

    
METHOD setAllBinaryGyroSensor_1(l_allBinaryGyroSensor) CLASS OrientationToGameKeyEvent
        Self:f_allBinaryGyroSensor := l_allBinaryGyroSensor
    RETURN NIL

    
METHOD getAllBinaryGyroSensor_0() CLASS OrientationToGameKeyEvent
        RETURN Self:f_allBinaryGyroSensor

    
METHOD process_0() CLASS OrientationToGameKeyEvent
    RETURN NIL

    
METHOD updateGameKeyEvents_4(l_orientation, l_yaw, l_pitch, l_roll) CLASS OrientationToGameKeyEvent
    RETURN NIL



