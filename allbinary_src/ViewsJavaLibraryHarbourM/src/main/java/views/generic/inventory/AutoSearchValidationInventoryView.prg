// Generated Code Do Not Modify
// package views.generic.inventory
#include "hbclass.ch"

CREATE CLASS AutoSearchValidationInventoryView INHERIT InventorySearch
   MESSAGE initFields_AutoSearchValidationInventoryView METHOD jm1()
   MESSAGE jinit_AutoSearchValidationInventoryView_1 METHOD jm2(l_searchRequest)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
ENDCLASS

CREATE CLASS AutoSearchValidationInventoryView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AutoSearchValidationInventoryView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AutoSearchValidationInventoryView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AutoSearchValidationInventoryView_jstatics
   RETURN Self

METHOD jm1() CLASS AutoSearchValidationInventoryView
   AutoSearchValidationInventoryView_jcls()
   RETURN Self

    
METHOD jm2(l_searchRequest) CLASS AutoSearchValidationInventoryView
        ::InventorySearch:jinit_InventorySearch_1( l_searchRequest )
        ::initFields_AutoSearchValidationInventoryView()
   RETURN Self

    
METHOD isValid_0() CLASS AutoSearchValidationInventoryView
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS AutoSearchValidationInventoryView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS AutoSearchValidationInventoryView
        RETURN NIL

    
METHOD validationInfo_0() CLASS AutoSearchValidationInventoryView
        RETURN NIL



