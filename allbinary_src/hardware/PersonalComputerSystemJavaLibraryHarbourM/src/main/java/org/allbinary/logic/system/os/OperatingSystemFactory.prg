// Generated Code Do Not Modify
// package org.allbinary.logic.system.os
#include "hbclass.ch"

CREATE CLASS OperatingSystemFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_genericOperatingSystem
   VAR f_hasDetected INIT .F.
   METHOD initFields_OperatingSystemFactory()
   METHOD jinit_OperatingSystemFactory_0()
   METHOD getOperatingSystemInstance_0()
ENDCLASS

CREATE CLASS OperatingSystemFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OperatingSystemFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OperatingSystemFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OperatingSystemFactory_jstatics
    ::f_instance := OperatingSystemFactory():jinit_OperatingSystemFactory_0()
   RETURN Self

METHOD initFields_OperatingSystemFactory() CLASS OperatingSystemFactory
   OperatingSystemFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_genericOperatingSystem := NoOperatingSystem_jcls():f_NO_OPERATING_SYSTEM
    ::f_hasDetected := .F.
   RETURN Self

    
METHOD getInstance_0() CLASS OperatingSystemFactory_jstatics
        RETURN OperatingSystemFactory_jcls():f_instance

    
METHOD jinit_OperatingSystemFactory_0() CLASS OperatingSystemFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OperatingSystemFactory()
   RETURN Self

    
METHOD getOperatingSystemInstance_0() CLASS OperatingSystemFactory
   LOCAL l_operatingSystems, l_systemProperties, l_osName, l_osArch, l_osVersion, l_log, jvrv, jvx := "", jvcN69968, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_operatingSystems := OperatingSystems_jcls():getInstance_0()
            l_systemProperties := SystemProperties_jcls():getInstance_0()
            l_osName := l_systemProperties:getName_0()
            l_osArch := l_systemProperties:getArch_0()
            l_osVersion := l_systemProperties:getVersion_0()
            IF ( ! Self:f_hasDetected )
                Self:f_logUtil:putF_3( ( e"osName: " + l_osName ), Self, Self:f_commonStrings:f_GET_INSTANCE )
                Self:f_hasDetected := .T.
                IF ( l_osName:indexOf_1( l_operatingSystems:f_LINUX ) >= 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                        Self:f_logUtil:putF_3( e"Found a Linux OS", Self, Self:f_commonStrings:f_GET_INSTANCE )
                    ENDIF
                    Self:f_genericOperatingSystem := LinuxOperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
                ELSEIF ( l_osName:indexOf_1( l_operatingSystems:f_WINDOWS ) >= 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                        Self:f_logUtil:putF_3( e"Found a Windows OS", Self, Self:f_commonStrings:f_GET_INSTANCE )
                    ENDIF
                    Self:f_genericOperatingSystem := WindowsOperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
                ELSEIF ( l_osName:indexOf_1( l_operatingSystems:f_SOLARIS ) >= 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                        Self:f_logUtil:putF_3( e"Found a Solaris OS", Self, Self:f_commonStrings:f_GET_INSTANCE )
                    ENDIF
                    Self:f_genericOperatingSystem := SolarisOperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"OS Not Supported: " ):append_1( l_osName ):toString_0() ) ) )
                ENDIF
                l_log := LogFactory_jcls():getInstanceF_3( StringMaker():jinit_StringMaker_0():append_1( e"OperatingSystem Info: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( Self:f_genericOperatingSystem ) ):toString_0(), Self, Self:f_commonStrings:f_GET_INSTANCE )
                System_jcls():f_out:println_1( l_log:toString_0() )
                Self:f_logUtil:putL_1( l_log )
            ENDIF
            jvrv := Self:f_genericOperatingSystem
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69968
            IF ValType( jvcN69968 ) != "C"
                jvcN69968 := JR_Caught( jvcN69968 )
                IF JR_InstanceOf( jvcN69968, "Exception" )
                l_e := jvcN69968
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NoOperatingSystem_jcls():f_NO_OPERATING_SYSTEM
                ELSE
                    Break( jvcN69968 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



