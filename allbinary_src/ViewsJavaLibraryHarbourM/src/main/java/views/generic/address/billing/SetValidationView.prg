// Generated Code Do Not Modify
// package views.generic.address.billing
#include "hbclass.ch"

CREATE CLASS SetValidationView INHERIT BillingAddressView
   METHOD initFields_SetValidationView()
   METHOD jifaces()
   METHOD jinit_SetValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS SetValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SetValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SetValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SetValidationView_jstatics
   RETURN Self

METHOD initFields_SetValidationView() CLASS SetValidationView
   SetValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS SetValidationView
   RETURN " ValidationComponentInterface " + ::BillingAddressView:jifaces()

    
METHOD jinit_SetValidationView_1(l_transformInfoInterface) CLASS SetValidationView
        ::BillingAddressView:jinit_BillingAddressView_1( l_transformInfoInterface )
        ::initFields_SetValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS SetValidationView
        RETURN .T.

    
METHOD validationInfo_0() CLASS SetValidationView
        RETURN MESSAGES_jcls():f_CONTACTADMIN

    
METHOD toValidationInfoDoc_0() CLASS SetValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS SetValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS SetValidationView
        RETURN ::BillingAddressView:getTransformInfoInterface_0()



