// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.windows
#include "hbclass.ch"

CREATE CLASS WindowsOperatingSystemFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_WindowsOperatingSystemFactory METHOD jm1()
   MESSAGE jinit_WindowsOperatingSystemFactory_0 METHOD jm2()
   METHOD getOperatingSystemInstance_0()
ENDCLASS

CREATE CLASS WindowsOperatingSystemFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WindowsOperatingSystemFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WindowsOperatingSystemFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WindowsOperatingSystemFactory_jstatics
    ::f_instance := WindowsOperatingSystemFactory():jinit_WindowsOperatingSystemFactory_0()
   RETURN Self

METHOD jm1() CLASS WindowsOperatingSystemFactory
   WindowsOperatingSystemFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS WindowsOperatingSystemFactory_jstatics
        RETURN WindowsOperatingSystemFactory_jcls():f_instance

    
METHOD jm2() CLASS WindowsOperatingSystemFactory
   ::JObject:jinit_JObject_0()
   ::initFields_WindowsOperatingSystemFactory()
   RETURN Self

    
METHOD getOperatingSystemInstance_0() CLASS WindowsOperatingSystemFactory
   LOCAL l_operatingSystems, l_osName, l_operatingSystemInterface, jvrv, jvx := "", jvcN69069, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_operatingSystems := OperatingSystems_jcls():getInstance_0()
            l_osName := SystemProperties_jcls():getInstance_0():getName_0()
            l_operatingSystemInterface := NIL
            IF ( l_osName:compareTo_1( l_operatingSystems:f_WINDOWS_NT ) == 0 )
                l_operatingSystemInterface := WindowsOS():jinit_WindowsOS_0()
            ELSEIF ( l_osName:compareTo_1( l_operatingSystems:f_WINDOWS_10 ) == 0 )
                l_operatingSystemInterface := WindowsOS():jinit_WindowsOS_0()
            ELSEIF ( l_osName:compareTo_1( l_operatingSystems:f_WINDOWS_11 ) == 0 )
                l_operatingSystemInterface := WindowsOS():jinit_WindowsOS_0()
            ELSEIF ( l_osName:compareTo_1( l_operatingSystems:f_WINDOWS2000 ) == 0 )
                l_operatingSystemInterface := WindowsOS():jinit_WindowsOS_0()
            ELSEIF ( l_osName:compareTo_1( l_operatingSystems:f_WINDOWS_XP ) == 0 )
                l_operatingSystemInterface := WindowsOS():jinit_WindowsOS_0()
            ELSEIF ( l_osName:compareTo_1( l_operatingSystems:f_WINDOWS_VISTA ) == 0 )
                l_operatingSystemInterface := WindowsOS():jinit_WindowsOS_0()
            ELSE
                IF l_operatingSystems:isUnknownSpecificOSAllowed_0()
                    l_operatingSystemInterface := WindowsOS():jinit_WindowsOS_0()
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Specific Windows OS Not Supported: " + l_osName ) ) ) )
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



