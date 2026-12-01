// Generated Code Do Not Modify
// package org.allbinary.input
#include "hbclass.ch"

CREATE CLASS AllBinarySensorManager INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_ORIENTATION_SENSOR_INPUT
   VAR f_ORIENTATION_TYPE
   VAR f_list
   METHOD initFields_AllBinarySensorManager()
   METHOD jinit_AllBinarySensorManager_0()
   METHOD init_0()
   METHOD getSensorNamesList_0()
   METHOD shutdown_0()
ENDCLASS

CREATE CLASS AllBinarySensorManager_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AllBinarySensorManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinarySensorManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinarySensorManager_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_AllBinarySensorManager() CLASS AllBinarySensorManager
   AllBinarySensorManager_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_ORIENTATION_SENSOR_INPUT := e"Orientation Sensor Input"
    ::f_ORIENTATION_TYPE := e"Orientation Type"
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AllBinarySensorManager_jstatics
        IF ( JR_Eq( AllBinarySensorManager_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            AllBinarySensorManager_jcls():f_instance := AllBinarySensorManager():jinit_AllBinarySensorManager_0()
        ENDIF
        RETURN AllBinarySensorManager_jcls():f_instance

    
METHOD jinit_AllBinarySensorManager_0() CLASS AllBinarySensorManager
   LOCAL jvcN68876, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinarySensorManager()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            GyroSensorFactory_jcls():init_0()
            AccelerometerSensorFactory_jcls():init_0()
        RECOVER USING jvcN68876
            IF ValType( jvcN68876 ) != "C"
                jvcN68876 := JR_Caught( jvcN68876 )
                IF JR_InstanceOf( jvcN68876, "Exception" )
                l_e := jvcN68876
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN68876 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD init_0() CLASS AllBinarySensorManager
    RETURN NIL

    
METHOD getSensorNamesList_0() CLASS AllBinarySensorManager
        RETURN Self:f_list

    
METHOD shutdown_0() CLASS AllBinarySensorManager
    RETURN NIL



