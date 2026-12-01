// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement
#include "hbclass.ch"

CREATE CLASS AdvertisementsEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AdvertisementsEntityInterface_0 METHOD jm1()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS AdvertisementsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AdvertisementsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AdvertisementsEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS AdvertisementsEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS AdvertisementsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS AdvertisementsEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



