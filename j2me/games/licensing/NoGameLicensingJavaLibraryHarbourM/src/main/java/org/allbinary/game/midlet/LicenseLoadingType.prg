// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS LicenseLoadingType INHERIT JObject
   METHOD initFields_LicenseLoadingType()
   METHOD jinit_LicenseLoadingType_1(l_name)
ENDCLASS

CREATE CLASS LicenseLoadingType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LicenseLoadingType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseLoadingType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseLoadingType_jstatics
   RETURN Self

METHOD initFields_LicenseLoadingType() CLASS LicenseLoadingType
   LicenseLoadingType_jcls()
   RETURN Self

    
METHOD jinit_LicenseLoadingType_1(l_name) CLASS LicenseLoadingType
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseLoadingType()
   RETURN Self



