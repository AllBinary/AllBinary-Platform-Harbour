// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.android
#include "hbclass.ch"

CREATE CLASS AndroidOperatingSystemFactory INHERIT JObject
   VAR f_logUtil
   VAR f_tsUtil
   MESSAGE initFields_AndroidOperatingSystemFactory METHOD jm1()
   MESSAGE jinit_AndroidOperatingSystemFactory_0 METHOD jm2()
   METHOD getOperatingSystemInstance_0()
ENDCLASS

CREATE CLASS AndroidOperatingSystemFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AndroidOperatingSystemFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidOperatingSystemFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidOperatingSystemFactory_jstatics
    ::f_instance := AndroidOperatingSystemFactory():jinit_AndroidOperatingSystemFactory_0()
   RETURN Self

METHOD jm1() CLASS AndroidOperatingSystemFactory
   AndroidOperatingSystemFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AndroidOperatingSystemFactory_jstatics
        RETURN AndroidOperatingSystemFactory_jcls():f_instance

    
METHOD jm2() CLASS AndroidOperatingSystemFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidOperatingSystemFactory()
   RETURN Self

    
METHOD getOperatingSystemInstance_0() CLASS AndroidOperatingSystemFactory
   LOCAL l_GenericOperatingSystem, l_systemProperties, l_osName, jvrv, jvx := "", jvcN68453, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_GenericOperatingSystem := NIL
            l_systemProperties := SystemProperties_jcls():getInstance_0()
            l_osName := l_systemProperties:getName_0()
            IF ( Self:f_tsUtil:compareTo_2( l_osName, OperatingSystems_jcls():getInstance_0():f_ANDROID ) == 0 )
                l_GenericOperatingSystem := AndroidOS():jinit_AndroidOS_0()
            ELSE
                IF OperatingSystems_jcls():getInstance_0():isUnknownSpecificOSAllowed_0()
                    l_GenericOperatingSystem := AndroidOS():jinit_AndroidOS_0()
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Specific Android OS Not Supported: " + l_osName ) ) ) )
                ENDIF
            ENDIF
            jvrv := l_GenericOperatingSystem
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68453
            IF ValType( jvcN68453 ) != "C"
                jvcN68453 := JR_Caught( jvcN68453 )
                IF JR_InstanceOf( jvcN68453, "Exception" )
                l_e := jvcN68453
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( e"Failed to get OperatingSystem returning NoOperatingSystem", Self, l_commonStrings:f_GET_INSTANCE, l_e )
            RETURN NoOperatingSystem_jcls():f_NO_OPERATING_SYSTEM
                ELSE
                    Break( jvcN68453 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



