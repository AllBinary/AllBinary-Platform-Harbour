// Generated Code Do Not Modify
// package org.bouncycastle.jce.provider
#include "hbclass.ch"

CREATE CLASS BouncyCastleProvider INHERIT Provider
   METHOD initFields_BouncyCastleProvider()
   METHOD jinit_BouncyCastleProvider_0()
   METHOD setParameter_2(l_parameterName, l_parameter)
ENDCLASS

CREATE CLASS BouncyCastleProvider_jstatics
   VAR f_info INIT e"BouncyCastle Security Provider v1.41"
   VAR f_PROVIDER_NAME INIT e"BC"
   METHOD jclinit()
ENDCLASS

FUNCTION BouncyCastleProvider_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BouncyCastleProvider_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BouncyCastleProvider_jstatics
   RETURN Self

METHOD initFields_BouncyCastleProvider() CLASS BouncyCastleProvider
   BouncyCastleProvider_jcls()
   RETURN Self

    
METHOD jinit_BouncyCastleProvider_0() CLASS BouncyCastleProvider
        ::Provider:jinit_Provider_3( BouncyCastleProvider_jcls():f_PROVIDER_NAME, 1.41, BouncyCastleProvider_jcls():f_info )
        ::initFields_BouncyCastleProvider()
   RETURN Self

    
METHOD setParameter_2(l_parameterName, l_parameter) CLASS BouncyCastleProvider
    RETURN NIL



