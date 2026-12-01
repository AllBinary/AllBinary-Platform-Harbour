// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LicenseTypeFactory INHERIT JObject
   VAR f_UNKNOWN
   VAR f_DEMO
   VAR f_NORMAL
   METHOD initFields_LicenseTypeFactory()
   METHOD jinit_LicenseTypeFactory_0()
   METHOD getInstance_1(l_name)
ENDCLASS

CREATE CLASS LicenseTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LicenseTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseTypeFactory_jstatics
    ::f_instance := LicenseTypeFactory():jinit_LicenseTypeFactory_0()
   RETURN Self

METHOD initFields_LicenseTypeFactory() CLASS LicenseTypeFactory
   LicenseTypeFactory_jcls()
    ::f_UNKNOWN := LicenseType():jinit_LicenseType_1( CommonStrings_jcls():getInstance_0():f_UNKNOWN )
    ::f_DEMO := LicenseType():jinit_LicenseType_1( e"Demo" )
    ::f_NORMAL := LicenseType():jinit_LicenseType_1( e"Normal" )
   RETURN Self

METHOD jinit_LicenseTypeFactory_0() CLASS LicenseTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS LicenseTypeFactory_jstatics
        RETURN LicenseTypeFactory_jcls():f_instance

    
METHOD getInstance_1(l_name) CLASS LicenseTypeFactory
        IF ( Self:f_DEMO:getName_0():compareTo_1( l_name ) == 0 )
            RETURN Self:f_DEMO
        ELSEIF ( Self:f_NORMAL:getName_0():compareTo_1( l_name ) == 0 )
            RETURN Self:f_NORMAL
        ENDIF
        RETURN Self:f_UNKNOWN



