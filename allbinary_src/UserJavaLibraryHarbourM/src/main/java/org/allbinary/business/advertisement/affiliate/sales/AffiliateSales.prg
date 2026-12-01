// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.affiliate.sales
#include "hbclass.ch"

CREATE CLASS AffiliateSales INHERIT JObject
   METHOD initFields_AffiliateSales()
   METHOD jinit_AffiliateSales_0()
   METHOD isValid_0()
ENDCLASS

CREATE CLASS AffiliateSales_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AffiliateSales_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AffiliateSales_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AffiliateSales_jstatics
   RETURN Self

METHOD initFields_AffiliateSales() CLASS AffiliateSales
   AffiliateSales_jcls()
   RETURN Self

    
METHOD jinit_AffiliateSales_0() CLASS AffiliateSales
   ::JObject:jinit_JObject_0()
   ::initFields_AffiliateSales()
   RETURN Self

    
METHOD isValid_0() CLASS AffiliateSales
        RETURN .T.



