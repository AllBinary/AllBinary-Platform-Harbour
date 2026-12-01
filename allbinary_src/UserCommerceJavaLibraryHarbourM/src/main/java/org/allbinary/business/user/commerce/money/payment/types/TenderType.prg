// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS TenderType INHERIT JObject
   VAR f_name
   METHOD initFields_TenderType()
   METHOD jinit_TenderType_1(l_name)
   METHOD isEqual_1(l_tenderType)
   METHOD toString_0()
ENDCLASS

CREATE CLASS TenderType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TenderType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TenderType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TenderType_jstatics
   RETURN Self

METHOD initFields_TenderType() CLASS TenderType
   TenderType_jcls()
   RETURN Self

    
METHOD jinit_TenderType_1(l_name) CLASS TenderType
   ::JObject:jinit_JObject_0()
   ::initFields_TenderType()
        Self:f_name := l_name
   RETURN Self

    
METHOD isEqual_1(l_tenderType) CLASS TenderType
        IF ( ::toString_0():compareTo_1( l_tenderType:toString_0() ) == 0 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS TenderType
        RETURN Self:f_name



