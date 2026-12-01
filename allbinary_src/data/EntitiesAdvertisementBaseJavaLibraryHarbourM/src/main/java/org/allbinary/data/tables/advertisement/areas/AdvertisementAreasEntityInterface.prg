// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement.areas
#include "hbclass.ch"

CREATE CLASS AdvertisementAreasEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AdvertisementAreasEntityInterface_0 METHOD jm1()
   METHOD get_1(l_storeName)
   METHOD get_2(l_storeName, l_advertisementAreaName)
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS AdvertisementAreasEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementAreasEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementAreasEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementAreasEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AdvertisementAreasEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AdvertisementAreasEntityInterface
   RETURN Self

    
METHOD get_1(l_storeName) CLASS AdvertisementAreasEntityInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD get_2(l_storeName, l_advertisementAreaName) CLASS AdvertisementAreasEntityInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD delete_1(l_value) CLASS AdvertisementAreasEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS AdvertisementAreasEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS AdvertisementAreasEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



