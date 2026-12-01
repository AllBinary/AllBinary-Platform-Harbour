// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS GameAdStateFactory INHERIT JObject
   VAR f_gameAdStateArray
   VAR f_gameAdState
   METHOD initFields_GameAdStateFactory()
   METHOD jifaces()
   METHOD jinit_GameAdStateFactory_0()
   METHOD getCurrentInstance_0()
   METHOD getInstanceForApp_1(l_softwareInformation)
   METHOD isEnabled_0()
ENDCLASS

CREATE CLASS GameAdStateFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameAdStateFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameAdStateFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameAdStateFactory_jstatics
    ::f_instance := GameAdStateFactory():jinit_GameAdStateFactory_0()
   RETURN Self

METHOD initFields_GameAdStateFactory() CLASS GameAdStateFactory
   GameAdStateFactory_jcls()
    ::f_gameAdStateArray := { GameAdState():jinit_GameAdState_1( AppNameLicensingAdConfiguration():jinit_AppNameLicensingAdConfiguration_0() ) }
    ::f_gameAdState := Self:f_gameAdStateArray[ 1 ]
   RETURN Self

METHOD jifaces() CLASS GameAdStateFactory
   RETURN " GameAdStateFactoryInterface " + ::JObject:jifaces()

METHOD jinit_GameAdStateFactory_0() CLASS GameAdStateFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameAdStateFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameAdStateFactory_jstatics
        RETURN GameAdStateFactory_jcls():f_instance

    
METHOD getCurrentInstance_0() CLASS GameAdStateFactory
        RETURN Self:f_gameAdState

    
METHOD getInstanceForApp_1(l_softwareInformation) CLASS GameAdStateFactory
        Self:f_gameAdState := Self:f_gameAdStateArray[ 1 ]
        RETURN Self:f_gameAdStateArray[ 1 ]

    
METHOD isEnabled_0() CLASS GameAdStateFactory
        RETURN .F.



