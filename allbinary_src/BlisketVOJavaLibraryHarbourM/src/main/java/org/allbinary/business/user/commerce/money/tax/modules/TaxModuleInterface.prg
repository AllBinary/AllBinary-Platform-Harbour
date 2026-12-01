// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.tax.modules
#include "hbclass.ch"

CREATE CLASS TaxModuleInterface INHERIT JObject
   METHOD jinit_TaxModuleInterface_0()
   METHOD getTaxRate_2(l_streetAddress, l_storeFrontInterface)
   METHOD isValid_2(l_streetAddress, l_storeFrontInterface)
ENDCLASS

CREATE CLASS TaxModuleInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TaxModuleInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TaxModuleInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TaxModuleInterface_jstatics
   RETURN Self

METHOD jinit_TaxModuleInterface_0() CLASS TaxModuleInterface
   RETURN Self

    
METHOD getTaxRate_2(l_streetAddress, l_storeFrontInterface) CLASS TaxModuleInterface
   Break( JR_AbstractMethod( "getTaxRate" ) )
   RETURN NIL

    
METHOD isValid_2(l_streetAddress, l_storeFrontInterface) CLASS TaxModuleInterface
   Break( JR_AbstractMethod( "isValid" ) )
   RETURN NIL



