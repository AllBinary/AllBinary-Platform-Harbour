// Generated Code Do Not Modify
// package views.admin.inventory.listings
#include "hbclass.ch"

CREATE CLASS InventoryViewSearchInterface INHERIT JObject
   MESSAGE jinit_InventoryViewSearchInterface_0 METHOD jm1()
   METHOD searchSingleStaticPage_0()
   METHOD searchSingleDynamicPage_0()
   METHOD search_0()
   METHOD getProduct_1(l_product)
ENDCLASS

CREATE CLASS InventoryViewSearchInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryViewSearchInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryViewSearchInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryViewSearchInterface_jstatics
   RETURN Self

METHOD jm1() CLASS InventoryViewSearchInterface
   RETURN Self

    
METHOD searchSingleStaticPage_0() CLASS InventoryViewSearchInterface
   Break( JR_AbstractMethod( "searchSingleStaticPage" ) )
   RETURN NIL

    
METHOD searchSingleDynamicPage_0() CLASS InventoryViewSearchInterface
   Break( JR_AbstractMethod( "searchSingleDynamicPage" ) )
   RETURN NIL

    
METHOD search_0() CLASS InventoryViewSearchInterface
   Break( JR_AbstractMethod( "search" ) )
   RETURN NIL

    
METHOD getProduct_1(l_product) CLASS InventoryViewSearchInterface
   Break( JR_AbstractMethod( "getProduct" ) )
   RETURN NIL



