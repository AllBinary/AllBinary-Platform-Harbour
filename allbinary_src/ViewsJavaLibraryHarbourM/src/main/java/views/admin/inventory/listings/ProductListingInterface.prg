// Generated Code Do Not Modify
// package views.admin.inventory.listings
#include "hbclass.ch"

CREATE CLASS ProductListingInterface INHERIT JObject
   METHOD jinit_ProductListingInterface_0()
   METHOD generateAll_0()
   METHOD generateAll_1(l_storeName)
ENDCLASS

CREATE CLASS ProductListingInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProductListingInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProductListingInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProductListingInterface_jstatics
   RETURN Self

METHOD jinit_ProductListingInterface_0() CLASS ProductListingInterface
   RETURN Self

    
METHOD generateAll_0() CLASS ProductListingInterface
   Break( JR_AbstractMethod( "generateAll" ) )
   RETURN NIL

    
METHOD generateAll_1(l_storeName) CLASS ProductListingInterface
   Break( JR_AbstractMethod( "generateAll" ) )
   RETURN NIL



