// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS GameAdStateFactoryInterface INHERIT JObject
   METHOD jinit_GameAdStateFactoryInterface_0()
   METHOD getInstanceForApp_1(l_softwareInformation)
ENDCLASS

CREATE CLASS GameAdStateFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameAdStateFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameAdStateFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameAdStateFactoryInterface_jstatics
   RETURN Self

METHOD jinit_GameAdStateFactoryInterface_0() CLASS GameAdStateFactoryInterface
   RETURN Self

    
METHOD getInstanceForApp_1(l_softwareInformation) CLASS GameAdStateFactoryInterface
   Break( JR_AbstractMethod( "getInstanceForApp" ) )
   RETURN NIL



