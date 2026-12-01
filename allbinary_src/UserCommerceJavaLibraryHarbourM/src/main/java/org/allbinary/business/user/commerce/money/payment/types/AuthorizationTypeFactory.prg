// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS AuthorizationTypeFactory INHERIT JObject
   VAR f_NONE
   VAR f_VOICE
   VAR f_RETINAL
   VAR f_IMAGE
   VAR f_DNA
   VAR f_PRINT
   VAR f_CHIP
   METHOD initFields_AuthorizationTypeFactory()
   METHOD jinit_AuthorizationTypeFactory_0()
ENDCLASS

CREATE CLASS AuthorizationTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AuthorizationTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthorizationTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthorizationTypeFactory_jstatics
    ::f_instance := AuthorizationTypeFactory():jinit_AuthorizationTypeFactory_0()
   RETURN Self

METHOD initFields_AuthorizationTypeFactory() CLASS AuthorizationTypeFactory
   AuthorizationTypeFactory_jcls()
    ::f_NONE := AuthorizationType():jinit_AuthorizationType_1( e"None" )
    ::f_VOICE := AuthorizationType():jinit_AuthorizationType_1( e"Voice" )
    ::f_RETINAL := AuthorizationType():jinit_AuthorizationType_1( e"Retinal" )
    ::f_IMAGE := AuthorizationType():jinit_AuthorizationType_1( e"Image" )
    ::f_DNA := AuthorizationType():jinit_AuthorizationType_1( e"DNA" )
    ::f_PRINT := AuthorizationType():jinit_AuthorizationType_1( e"Print" )
    ::f_CHIP := AuthorizationType():jinit_AuthorizationType_1( e"Chip" )
   RETURN Self

METHOD jinit_AuthorizationTypeFactory_0() CLASS AuthorizationTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AuthorizationTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AuthorizationTypeFactory_jstatics
        RETURN AuthorizationTypeFactory_jcls():f_instance



