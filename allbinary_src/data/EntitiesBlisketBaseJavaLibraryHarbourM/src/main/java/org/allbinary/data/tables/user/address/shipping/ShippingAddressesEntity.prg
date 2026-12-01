// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.address.shipping
#include "hbclass.ch"

CREATE CLASS ShippingAddressesEntity INHERIT StreetAddressesEntity
   VAR f_TABLENAME
   METHOD initFields_ShippingAddressesEntity()
   METHOD jinit_ShippingAddressesEntity_1(l_userName)
ENDCLASS

CREATE CLASS ShippingAddressesEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingAddressesEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingAddressesEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingAddressesEntity_jstatics
   RETURN Self

METHOD initFields_ShippingAddressesEntity() CLASS ShippingAddressesEntity
   ShippingAddressesEntity_jcls()
    ::f_TABLENAME := e"shipping"
   RETURN Self

    
METHOD jinit_ShippingAddressesEntity_1(l_userName) CLASS ShippingAddressesEntity
        ::StreetAddressesEntity:jinit_StreetAddressesEntity_1( l_userName )
        ::initFields_ShippingAddressesEntity()
        ::setTableName_1( Self:f_TABLENAME )
   RETURN Self



