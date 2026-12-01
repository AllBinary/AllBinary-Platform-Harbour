// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LicenseType INHERIT JObject
   VAR f_name
   METHOD initFields_LicenseType()
   METHOD jinit_LicenseType_1(l_name)
   METHOD setName_1(l_name)
   METHOD getName_0()
ENDCLASS

CREATE CLASS LicenseType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LicenseType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseType_jstatics
   RETURN Self

METHOD initFields_LicenseType() CLASS LicenseType
   LicenseType_jcls()
   RETURN Self

    
METHOD jinit_LicenseType_1(l_name) CLASS LicenseType
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseType()
        ::setName_1( l_name )
   RETURN Self

    
METHOD setName_1(l_name) CLASS LicenseType
        Self:f_name := l_name
    RETURN NIL

    
METHOD getName_0() CLASS LicenseType
        RETURN Self:f_name



