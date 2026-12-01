// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS AbeLicenseInterface INHERIT JObject
   METHOD jinit_AbeLicenseInterface_0()
   METHOD hasKey_0()
   METHOD getKey_1(l_keyName)
   METHOD getLicenseId_0()
   METHOD getServers_0()
   METHOD getSpecial_0()
   METHOD getLicenseType_0()
   METHOD isValid_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS AbeLicenseInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbeLicenseInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeLicenseInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeLicenseInterface_jstatics
   RETURN Self

METHOD jinit_AbeLicenseInterface_0() CLASS AbeLicenseInterface
   RETURN Self

    
METHOD hasKey_0() CLASS AbeLicenseInterface
   Break( JR_AbstractMethod( "hasKey" ) )
   RETURN NIL

    
METHOD getKey_1(l_keyName) CLASS AbeLicenseInterface
   Break( JR_AbstractMethod( "getKey" ) )
   RETURN NIL

    
METHOD getLicenseId_0() CLASS AbeLicenseInterface
   Break( JR_AbstractMethod( "getLicenseId" ) )
   RETURN NIL

    
METHOD getServers_0() CLASS AbeLicenseInterface
   Break( JR_AbstractMethod( "getServers" ) )
   RETURN NIL

    
METHOD getSpecial_0() CLASS AbeLicenseInterface
   Break( JR_AbstractMethod( "getSpecial" ) )
   RETURN NIL

    
METHOD getLicenseType_0() CLASS AbeLicenseInterface
   Break( JR_AbstractMethod( "getLicenseType" ) )
   RETURN NIL

    
METHOD isValid_0() CLASS AbeLicenseInterface
   Break( JR_AbstractMethod( "isValid" ) )
   RETURN NIL

    
METHOD toString_0() CLASS AbeLicenseInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL



