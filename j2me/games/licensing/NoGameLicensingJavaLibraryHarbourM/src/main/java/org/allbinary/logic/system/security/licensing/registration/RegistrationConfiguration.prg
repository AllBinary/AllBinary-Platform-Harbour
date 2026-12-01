// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing.registration
#include "hbclass.ch"

CREATE CLASS RegistrationConfiguration INHERIT JObject
   VAR f_registrationCode
   VAR f_NAME
   METHOD initFields_RegistrationConfiguration()
   METHOD jinit_RegistrationConfiguration_0()
   METHOD read_0()
   METHOD write_0()
   METHOD toString_0()
   METHOD setRegistrationCode_1(l_registrationCode)
   METHOD getRegistrationCode_0()
ENDCLASS

CREATE CLASS RegistrationConfiguration_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RegistrationConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RegistrationConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RegistrationConfiguration_jstatics
    ::f_SINGLETON := RegistrationConfiguration():jinit_RegistrationConfiguration_0()
   RETURN Self

METHOD initFields_RegistrationConfiguration() CLASS RegistrationConfiguration
   RegistrationConfiguration_jcls()
    ::f_registrationCode := e"No Registration Code"
    ::f_NAME := e"registrationid"
   RETURN Self

    
METHOD jinit_RegistrationConfiguration_0() CLASS RegistrationConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_RegistrationConfiguration()
   RETURN Self

    
METHOD getInstance_0() CLASS RegistrationConfiguration_jstatics
        RETURN RegistrationConfiguration_jcls():f_SINGLETON

    
METHOD read_0() CLASS RegistrationConfiguration
    RETURN NIL

    
METHOD write_0() CLASS RegistrationConfiguration
    RETURN NIL

    
METHOD toString_0() CLASS RegistrationConfiguration
        RETURN StringMaker():jinit_StringMaker_0():append_1( e"Registration Code: " ):append_1( ::getRegistrationCode_0() ):toString_0()

    
METHOD setRegistrationCode_1(l_registrationCode) CLASS RegistrationConfiguration
        Self:f_registrationCode := l_registrationCode
    RETURN NIL

    
METHOD getRegistrationCode_0() CLASS RegistrationConfiguration
        RETURN Self:f_registrationCode



