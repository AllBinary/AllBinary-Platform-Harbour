// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS AbeClientInformationInterface INHERIT JObject
   MESSAGE jinit_AbeClientInformationInterface_0 METHOD jm1()
   METHOD init_0()
   METHOD getOperatingSystemInterface_0()
   METHOD getName_0()
   METHOD getSpecialName_0()
   METHOD getVersion_0()
   METHOD getLicenseId_0()
   METHOD getLicenseServers_0()
   METHOD getLicenseServer_1(l_index)
   METHOD getNumberOfLicenseServers_0()
   METHOD toHashtable_0()
   METHOD isSameId_1(l_alicenseId)
   METHOD isLargerOrDifferentServerList_1(l_vector)
   METHOD isHardSale_0()
   METHOD toShortString_0()
ENDCLASS

CREATE CLASS AbeClientInformationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbeClientInformationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeClientInformationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeClientInformationInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AbeClientInformationInterface
   RETURN Self

    
METHOD init_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "init" ) )
   RETURN NIL

    
METHOD getOperatingSystemInterface_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "getOperatingSystemInterface" ) )
   RETURN NIL

    
METHOD getName_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getSpecialName_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "getSpecialName" ) )
   RETURN NIL

    
METHOD getVersion_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "getVersion" ) )
   RETURN NIL

    
METHOD getLicenseId_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "getLicenseId" ) )
   RETURN NIL

    
METHOD getLicenseServers_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "getLicenseServers" ) )
   RETURN NIL

    
METHOD getLicenseServer_1(l_index) CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "getLicenseServer" ) )
   RETURN NIL

    
METHOD getNumberOfLicenseServers_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "getNumberOfLicenseServers" ) )
   RETURN NIL

    
METHOD toHashtable_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "toHashtable" ) )
   RETURN NIL

    
METHOD isSameId_1(l_alicenseId) CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "isSameId" ) )
   RETURN NIL

    
METHOD isLargerOrDifferentServerList_1(l_vector) CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "isLargerOrDifferentServerList" ) )
   RETURN NIL

    
METHOD isHardSale_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "isHardSale" ) )
   RETURN NIL

    
METHOD toShortString_0() CLASS AbeClientInformationInterface
   Break( JR_AbstractMethod( "toShortString" ) )
   RETURN NIL



