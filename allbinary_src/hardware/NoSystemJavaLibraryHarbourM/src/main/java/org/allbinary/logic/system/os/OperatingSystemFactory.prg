// Generated Code Do Not Modify
// package org.allbinary.logic.system.os
#include "hbclass.ch"

CREATE CLASS OperatingSystemFactory INHERIT JObject
   VAR f_logUtil
   VAR f_genericOperatingSystem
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
   RETURN Self

    
METHOD getInstance_0() CLASS OperatingSystemFactory_jstatics
        RETURN OperatingSystemFactory_jcls():f_instance

    
METHOD jinit_OperatingSystemFactory_0() CLASS OperatingSystemFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OperatingSystemFactory()
   RETURN Self

    
METHOD getOperatingSystemInstance_0() CLASS OperatingSystemFactory
   LOCAL l_commonStrings, l_osString, jvcN68089, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_osString := StringMaker():jinit_StringMaker_0():append_1( e"OperatingSystem Info: " ):append_1( Self:f_genericOperatingSystem:toString_0() ):toString_0()
            System_jcls():f_out:println_1( l_osString )
            Self:f_logUtil:putF_3( l_osString, Self, l_commonStrings:f_GET_INSTANCE )
        RECOVER USING jvcN68089
            IF ValType( jvcN68089 ) != "C"
                jvcN68089 := JR_Caught( jvcN68089 )
                IF JR_InstanceOf( jvcN68089, "Exception" )
                l_e := jvcN68089
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
                ELSE
                    Break( jvcN68089 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN Self:f_genericOperatingSystem



