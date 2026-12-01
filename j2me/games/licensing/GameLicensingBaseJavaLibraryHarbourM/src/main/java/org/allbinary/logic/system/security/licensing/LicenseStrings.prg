// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LicenseStrings INHERIT JObject
   VAR f_LOCKED
   METHOD initFields_LicenseStrings()
   METHOD jinit_LicenseStrings_0()
ENDCLASS

CREATE CLASS LicenseStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LicenseStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseStrings_jstatics
    ::f_instance := LicenseStrings():jinit_LicenseStrings_0()
   RETURN Self

METHOD initFields_LicenseStrings() CLASS LicenseStrings
   LicenseStrings_jcls()
    ::f_LOCKED := e"Demo Locked Feature"
   RETURN Self

METHOD jinit_LicenseStrings_0() CLASS LicenseStrings
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS LicenseStrings_jstatics
        RETURN LicenseStrings_jcls():f_instance



