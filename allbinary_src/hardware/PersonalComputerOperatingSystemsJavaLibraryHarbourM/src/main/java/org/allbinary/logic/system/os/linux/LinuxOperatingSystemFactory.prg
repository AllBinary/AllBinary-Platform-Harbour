// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.linux
#include "hbclass.ch"

CREATE CLASS LinuxOperatingSystemFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_LinuxOperatingSystemFactory METHOD jm1()
   METHOD jinit_LinuxOperatingSystemFactory_0()
   METHOD getOperatingSystemInstance_0()
ENDCLASS

CREATE CLASS LinuxOperatingSystemFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LinuxOperatingSystemFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LinuxOperatingSystemFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LinuxOperatingSystemFactory_jstatics
    ::f_instance := LinuxOperatingSystemFactory():jinit_LinuxOperatingSystemFactory_0()
   RETURN Self

METHOD jm1() CLASS LinuxOperatingSystemFactory
   LinuxOperatingSystemFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS LinuxOperatingSystemFactory_jstatics
        RETURN LinuxOperatingSystemFactory_jcls():f_instance

    
METHOD jinit_LinuxOperatingSystemFactory_0() CLASS LinuxOperatingSystemFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LinuxOperatingSystemFactory()
   RETURN Self

    
METHOD getOperatingSystemInstance_0() CLASS LinuxOperatingSystemFactory
   LOCAL l_operatingSystems, l_osName, l_operatingSystemInterface, jvrv, jvx := "", jvcN69069, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_operatingSystems := OperatingSystems_jcls():getInstance_0()
            l_osName := SystemProperties_jcls():getInstance_0():getName_0()
            l_operatingSystemInterface := NIL
            IF ( l_osName:compareTo_1( l_operatingSystems:f_LINUX ) == 0 )
                l_operatingSystemInterface := LinuxOS():jinit_LinuxOS_0()
            ELSE
                IF l_operatingSystems:isUnknownSpecificOSAllowed_0()
                    l_operatingSystemInterface := LinuxOS():jinit_LinuxOS_0()
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Specific Linux OS Not Supported: " + l_osName ) ) ) )
                ENDIF
            ENDIF
            jvrv := l_operatingSystemInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69069
            IF ValType( jvcN69069 ) != "C"
                jvcN69069 := JR_Caught( jvcN69069 )
                IF JR_InstanceOf( jvcN69069, "Exception" )
                l_e := jvcN69069
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NoOperatingSystem_jcls():f_NO_OPERATING_SYSTEM
                ELSE
                    Break( jvcN69069 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



