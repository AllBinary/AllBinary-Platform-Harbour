// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.basket
#include "hbclass.ch"

CREATE CLASS BasketInterface INHERIT JObject
   METHOD jinit_BasketInterface_0()
   METHOD addItem_2(l_id, l_num)
   METHOD removeItem_1(l_id)
   METHOD adjustItem_2(l_id, l_num)
   METHOD getTotalWeight_0()
   METHOD getNumberOfItems_0()
   METHOD getIds_0()
   METHOD getItems_0()
   METHOD getNumberOf_1(l_product)
   METHOD getSubTotal_0()
ENDCLASS

CREATE CLASS BasketInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasketInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketInterface_jstatics
   RETURN Self

METHOD jinit_BasketInterface_0() CLASS BasketInterface
   RETURN Self

    
METHOD addItem_2(l_id, l_num) CLASS BasketInterface
   Break( JR_AbstractMethod( "addItem" ) )
   RETURN NIL

    
METHOD removeItem_1(l_id) CLASS BasketInterface
   Break( JR_AbstractMethod( "removeItem" ) )
   RETURN NIL

    
METHOD adjustItem_2(l_id, l_num) CLASS BasketInterface
   Break( JR_AbstractMethod( "adjustItem" ) )
   RETURN NIL

    
METHOD getTotalWeight_0() CLASS BasketInterface
   Break( JR_AbstractMethod( "getTotalWeight" ) )
   RETURN NIL

    
METHOD getNumberOfItems_0() CLASS BasketInterface
   Break( JR_AbstractMethod( "getNumberOfItems" ) )
   RETURN NIL

    
METHOD getIds_0() CLASS BasketInterface
   Break( JR_AbstractMethod( "getIds" ) )
   RETURN NIL

    
METHOD getItems_0() CLASS BasketInterface
   Break( JR_AbstractMethod( "getItems" ) )
   RETURN NIL

    
METHOD getNumberOf_1(l_product) CLASS BasketInterface
   Break( JR_AbstractMethod( "getNumberOf" ) )
   RETURN NIL

    
METHOD getSubTotal_0() CLASS BasketInterface
   Break( JR_AbstractMethod( "getSubTotal" ) )
   RETURN NIL



