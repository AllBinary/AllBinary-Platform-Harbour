// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.address.billing
#include "hbclass.ch"

CREATE CLASS BillingAddressesEntity INHERIT StreetAddressesEntity
   VAR f_TABLENAME
   METHOD initFields_BillingAddressesEntity()
   METHOD jinit_BillingAddressesEntity_1(l_userName)
ENDCLASS

CREATE CLASS BillingAddressesEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BillingAddressesEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BillingAddressesEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BillingAddressesEntity_jstatics
   RETURN Self

METHOD initFields_BillingAddressesEntity() CLASS BillingAddressesEntity
   BillingAddressesEntity_jcls()
    ::f_TABLENAME := e"billing"
   RETURN Self

    
METHOD jinit_BillingAddressesEntity_1(l_userName) CLASS BillingAddressesEntity
        ::StreetAddressesEntity:jinit_StreetAddressesEntity_1( l_userName )
        ::initFields_BillingAddressesEntity()
        ::setTableName_1( Self:f_TABLENAME )
   RETURN Self



