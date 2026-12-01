// Generated Code Do Not Modify
// package org.allbinary.thirdparty.store
#include "hbclass.ch"

CREATE CLASS NoThirdPartyStore INHERIT ThirdPartyStore
   METHOD initFields_NoThirdPartyStore()
   METHOD jinit_NoThirdPartyStore_0()
   METHOD authorize_1(l_clientInformationInterface)
ENDCLASS

CREATE CLASS NoThirdPartyStore_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoThirdPartyStore_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoThirdPartyStore_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoThirdPartyStore_jstatics
   RETURN Self

METHOD initFields_NoThirdPartyStore() CLASS NoThirdPartyStore
   NoThirdPartyStore_jcls()
   RETURN Self

    
METHOD jinit_NoThirdPartyStore_0() CLASS NoThirdPartyStore
        ::ThirdPartyStore:jinit_ThirdPartyStore_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::initFields_NoThirdPartyStore()
   RETURN Self

    
METHOD authorize_1(l_clientInformationInterface) CLASS NoThirdPartyStore
        ::setAuthorized_1( .T. )
    RETURN NIL



