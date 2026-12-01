// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.address
#include "hbclass.ch"

CREATE CLASS StreetAddressesEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_StreetAddressesEntityInterface_0 METHOD jm1()
   METHOD remove_1(l_index)
   METHOD add_1(l_address)
   METHOD update_1(l_address)
   METHOD getLastId_0()
   METHOD getDefault_0()
   METHOD setDefault_1(l_value)
ENDCLASS

CREATE CLASS StreetAddressesEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StreetAddressesEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StreetAddressesEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StreetAddressesEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StreetAddressesEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS StreetAddressesEntityInterface
   RETURN Self

    
METHOD remove_1(l_index) CLASS StreetAddressesEntityInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL

    
METHOD add_1(l_address) CLASS StreetAddressesEntityInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL

    
METHOD update_1(l_address) CLASS StreetAddressesEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL

    
METHOD getLastId_0() CLASS StreetAddressesEntityInterface
   Break( JR_AbstractMethod( "getLastId" ) )
   RETURN NIL

    
METHOD getDefault_0() CLASS StreetAddressesEntityInterface
   Break( JR_AbstractMethod( "getDefault" ) )
   RETURN NIL

    
METHOD setDefault_1(l_value) CLASS StreetAddressesEntityInterface
   Break( JR_AbstractMethod( "setDefault" ) )
   RETURN NIL



