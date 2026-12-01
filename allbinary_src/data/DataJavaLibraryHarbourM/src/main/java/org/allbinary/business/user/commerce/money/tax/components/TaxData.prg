// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.tax.components
#include "hbclass.ch"

CREATE CLASS TaxData INHERIT JObject
   METHOD initFields_TaxData()
   METHOD jinit_TaxData_0()
ENDCLASS

CREATE CLASS TaxData_jstatics
   VAR f_NAME INIT e"TAX_NAME"
   VAR f_RATE INIT e"TAX_RATE"
   METHOD jclinit()
ENDCLASS

FUNCTION TaxData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TaxData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TaxData_jstatics
   RETURN Self

METHOD initFields_TaxData() CLASS TaxData
   TaxData_jcls()
   RETURN Self

    
METHOD jinit_TaxData_0() CLASS TaxData
   ::JObject:jinit_JObject_0()
   ::initFields_TaxData()
   RETURN Self



