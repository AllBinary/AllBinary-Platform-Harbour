// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS StoreAppClientInformation INHERIT AbeClientInformation
   VAR f_longArrayIdentifier
   METHOD initFields_StoreAppClientInformation()
   METHOD jifaces()
   METHOD jinit_StoreAppClientInformation_5(l_name, l_version, l_specialName, l_shortName, l_longArrayIdentifier)
   METHOD getLongArrayIdentifier_0()
ENDCLASS

CREATE CLASS StoreAppClientInformation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreAppClientInformation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreAppClientInformation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreAppClientInformation_jstatics
   RETURN Self

METHOD initFields_StoreAppClientInformation() CLASS StoreAppClientInformation
   StoreAppClientInformation_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreAppClientInformation
   RETURN " LongArrayIdentifierInterface " + ::AbeClientInformation:jifaces()

    
METHOD jinit_StoreAppClientInformation_5(l_name, l_version, l_specialName, l_shortName, l_longArrayIdentifier) CLASS StoreAppClientInformation
        ::AbeClientInformation:jinit_AbeClientInformation_4( l_name, l_version, l_specialName, l_shortName )
        ::initFields_StoreAppClientInformation()
        Self:f_longArrayIdentifier := l_longArrayIdentifier
   RETURN Self

    
METHOD getLongArrayIdentifier_0() CLASS StoreAppClientInformation
        RETURN Self:f_longArrayIdentifier



