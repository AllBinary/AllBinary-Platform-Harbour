// Generated Code Do Not Modify
// package org.allbinary.bundle.logic.system.loader
#include "hbclass.ch"

CREATE CLASS CryptServiceFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_cryptService
   METHOD initFields_CryptServiceFactory()
   METHOD jifaces()
   METHOD jinit_CryptServiceFactory_0()
   METHOD getService_2(l_bundle, l_registration)
   METHOD ungetService_3(l_bundle, l_registration, l_service)
ENDCLASS

CREATE CLASS CryptServiceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CryptServiceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CryptServiceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CryptServiceFactory_jstatics
   RETURN Self

METHOD initFields_CryptServiceFactory() CLASS CryptServiceFactory
   CryptServiceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_cryptService := CryptService():jinit_CryptService_0()
   RETURN Self

METHOD jifaces() CLASS CryptServiceFactory
   RETURN " ServiceFactory " + ::JObject:jifaces()

    
METHOD jinit_CryptServiceFactory_0() CLASS CryptServiceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CryptServiceFactory()
   RETURN Self

    
METHOD getService_2(l_bundle, l_registration) CLASS CryptServiceFactory
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getService" )
        RETURN Self:f_cryptService

    
METHOD ungetService_3(l_bundle, l_registration, l_service) CLASS CryptServiceFactory
    RETURN NIL



