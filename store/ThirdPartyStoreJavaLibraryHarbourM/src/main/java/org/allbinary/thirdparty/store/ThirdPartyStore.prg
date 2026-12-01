// Generated Code Do Not Modify
// package org.allbinary.thirdparty.store
#include "hbclass.ch"

CREATE CLASS ThirdPartyStore INHERIT JObject
   VAR f_authorized INIT .F.
   VAR f_name
   METHOD initFields_ThirdPartyStore()
   METHOD jinit_ThirdPartyStore_1(l_name)
   METHOD authorize_1(l_clientInformationInterface)
   METHOD isAuthorized_0()
   METHOD setAuthorized_1(l_authorized)
   METHOD getName_0()
ENDCLASS

CREATE CLASS ThirdPartyStore_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThirdPartyStore_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThirdPartyStore_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThirdPartyStore_jstatics
   RETURN Self

METHOD initFields_ThirdPartyStore() CLASS ThirdPartyStore
   ThirdPartyStore_jcls()
   RETURN Self

    
METHOD jinit_ThirdPartyStore_1(l_name) CLASS ThirdPartyStore
   ::JObject:jinit_JObject_0()
   ::initFields_ThirdPartyStore()
        Self:f_name := l_name
   RETURN Self

    
METHOD authorize_1(l_clientInformationInterface) CLASS ThirdPartyStore
    RETURN NIL

    
METHOD isAuthorized_0() CLASS ThirdPartyStore
        RETURN Self:f_authorized

    
METHOD setAuthorized_1(l_authorized) CLASS ThirdPartyStore
        Self:f_authorized := l_authorized
    RETURN NIL

    
METHOD getName_0() CLASS ThirdPartyStore
        RETURN Self:f_name



