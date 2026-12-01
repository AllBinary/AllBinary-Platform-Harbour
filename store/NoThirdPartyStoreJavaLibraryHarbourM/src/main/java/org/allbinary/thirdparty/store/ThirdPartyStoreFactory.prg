// Generated Code Do Not Modify
// package org.allbinary.thirdparty.store
#include "hbclass.ch"

CREATE CLASS ThirdPartyStoreFactory INHERIT JObject
   METHOD initFields_ThirdPartyStoreFactory()
   METHOD jinit_ThirdPartyStoreFactory_0()
ENDCLASS

CREATE CLASS ThirdPartyStoreFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThirdPartyStoreFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThirdPartyStoreFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThirdPartyStoreFactory_jstatics
    ::f_instance := NoThirdPartyStore():jinit_NoThirdPartyStore_0()
   RETURN Self

METHOD initFields_ThirdPartyStoreFactory() CLASS ThirdPartyStoreFactory
   ThirdPartyStoreFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ThirdPartyStoreFactory_jstatics
        RETURN ThirdPartyStoreFactory_jcls():f_instance

    
METHOD jinit_ThirdPartyStoreFactory_0() CLASS ThirdPartyStoreFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ThirdPartyStoreFactory()
   RETURN Self



