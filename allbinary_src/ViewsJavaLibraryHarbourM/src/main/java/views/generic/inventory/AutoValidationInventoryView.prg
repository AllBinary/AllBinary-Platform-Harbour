// Generated Code Do Not Modify
// package views.generic.inventory
#include "hbclass.ch"

CREATE CLASS AutoValidationInventoryView INHERIT InventoryView
   MESSAGE initFields_AutoValidationInventoryView METHOD jm1()
   METHOD jifaces()
   METHOD jinit_AutoValidationInventoryView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS AutoValidationInventoryView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AutoValidationInventoryView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AutoValidationInventoryView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AutoValidationInventoryView_jstatics
   RETURN Self

METHOD jm1() CLASS AutoValidationInventoryView
   AutoValidationInventoryView_jcls()
   RETURN Self

METHOD jifaces() CLASS AutoValidationInventoryView
   RETURN " ValidationComponentInterface " + ::InventoryView:jifaces()

    
METHOD jinit_AutoValidationInventoryView_1(l_transformInfoInterface) CLASS AutoValidationInventoryView
        ::InventoryView:jinit_InventoryView_1( l_transformInfoInterface )
        ::initFields_AutoValidationInventoryView()
   RETURN Self

    
METHOD isValid_0() CLASS AutoValidationInventoryView
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS AutoValidationInventoryView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS AutoValidationInventoryView
        RETURN NIL

    
METHOD validationInfo_0() CLASS AutoValidationInventoryView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS AutoValidationInventoryView
        RETURN ::InventoryView:getTransformInfoInterface_0()



