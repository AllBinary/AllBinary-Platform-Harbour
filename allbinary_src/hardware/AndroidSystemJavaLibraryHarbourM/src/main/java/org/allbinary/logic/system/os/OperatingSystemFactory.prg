// Generated Code Do Not Modify
// package org.allbinary.logic.system.os
#include "hbclass.ch"

CREATE CLASS OperatingSystemFactory INHERIT JObject
   VAR f_logUtil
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
   LOCAL l_commonStrings, l_systemProperties, l_osName, jvcN68410, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_systemProperties := SystemProperties_jcls():getInstance_0()
            l_osName := l_systemProperties:getName_0()
            IF ( ! Self:f_hasDetected )
                Self:f_hasDetected := .T.
                IF ( l_osName:indexOf_1( OperatingSystems_jcls():getInstance_0():f_ANDROID ) >= 0 )
                    Self:f_logUtil:putF_3( e"Found a Android OS", Self, l_commonStrings:f_GET_INSTANCE )
                    Self:f_genericOperatingSystem := AndroidOperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
                    Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Operating System Info: " ):append_1( Self:f_genericOperatingSystem:toString_0() ):toString_0(), Self, l_commonStrings:f_GET_INSTANCE )
                ELSEIF ( l_osName:indexOf_1( OperatingSystems_jcls():getInstance_0():f_HARMONY ) >= 0 )
                    Self:f_logUtil:putF_3( e"Found a Harmony OS", Self, l_commonStrings:f_GET_INSTANCE )
                    Self:f_genericOperatingSystem := AndroidOperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
                    Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Operating System Info: " ):append_1( Self:f_genericOperatingSystem:toString_0() ):toString_0(), Self, l_commonStrings:f_GET_INSTANCE )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"OS Not Supported: " ):append_1( l_osName ):toString_0() ) ) )
                ENDIF
            ENDIF
        RECOVER USING jvcN68410
            IF ValType( jvcN68410 ) != "C"
                jvcN68410 := JR_Caught( jvcN68410 )
                IF JR_InstanceOf( jvcN68410, "Exception" )
                l_e := jvcN68410
            Self:f_genericOperatingSystem := NoOperatingSystem_jcls():f_NO_OPERATING_SYSTEM
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
                ELSE
                    Break( jvcN68410 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN Self:f_genericOperatingSystem



