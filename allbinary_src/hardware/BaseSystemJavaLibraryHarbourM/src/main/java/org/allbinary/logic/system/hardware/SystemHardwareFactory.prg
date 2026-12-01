// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware
#include "hbclass.ch"

CREATE CLASS SystemHardwareFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_hardwareInterface
   METHOD initFields_SystemHardwareFactory()
   METHOD jinit_SystemHardwareFactory_0()
   METHOD getInstance_1(l_operatingSystemInterface)
ENDCLASS

CREATE CLASS SystemHardwareFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD static_toString_0()
ENDCLASS

FUNCTION SystemHardwareFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SystemHardwareFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SystemHardwareFactory_jstatics
    ::f_instance := SystemHardwareFactory():jinit_SystemHardwareFactory_0()
   RETURN Self

METHOD initFields_SystemHardwareFactory() CLASS SystemHardwareFactory
   SystemHardwareFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_hardwareInterface := NoHardware_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS SystemHardwareFactory_jstatics
        RETURN SystemHardwareFactory_jcls():f_instance

    
METHOD jinit_SystemHardwareFactory_0() CLASS SystemHardwareFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SystemHardwareFactory()
   RETURN Self

    
METHOD getInstance_1(l_operatingSystemInterface) CLASS SystemHardwareFactory
   LOCAL jvcN68506, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( Self:f_hardwareInterface, NoHardware_jcls():getInstance_0() ) )
                Self:f_hardwareInterface := HardwareFactory_jcls():getInstance_0():getInstance_1( l_operatingSystemInterface )
            ENDIF
            Self:f_logUtil:putF_3( e"Found Hardware", Self, Self:f_commonStrings:f_CONSTRUCTOR )
        RECOVER USING jvcN68506
            IF ValType( jvcN68506 ) != "C"
                jvcN68506 := JR_Caught( jvcN68506 )
                IF JR_InstanceOf( jvcN68506, "Exception" )
                l_e := jvcN68506
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN68506 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN Self:f_hardwareInterface

    
METHOD static_toString_0() CLASS SystemHardwareFactory_jstatics
   LOCAL l_systemHardwareFactory, l_osBuffer
        l_systemHardwareFactory := SystemHardwareFactory_jcls():getInstance_0()
        l_osBuffer := StringMaker():jinit_StringMaker_0()
        l_osBuffer:append_1( e"Hardware Info: \n" )
        IF ( l_systemHardwareFactory:f_hardwareInterface != NIL )
            l_osBuffer:append_1( l_systemHardwareFactory:f_hardwareInterface:toString_0() )
        ELSE
            l_osBuffer:append_1( StringUtil_jcls():getInstance_0():f_NULL_STRING )
        ENDIF
        RETURN l_osBuffer:toString_0()



