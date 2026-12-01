// Generated Code Do Not Modify
// package views.generic.address.billing
#include "hbclass.ch"

CREATE CLASS ValidationView INHERIT BillingAddressesView
   METHOD initFields_ValidationView()
   METHOD jifaces()
   METHOD jinit_ValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS ValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidationView_jstatics
   RETURN Self

METHOD initFields_ValidationView() CLASS ValidationView
   ValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS ValidationView
   RETURN " ValidationComponentInterface " + ::BillingAddressesView:jifaces()

    
METHOD jinit_ValidationView_1(l_transformInfoInterface) CLASS ValidationView
        ::BillingAddressesView:jinit_BillingAddressesView_1( l_transformInfoInterface )
        ::initFields_ValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS ValidationView
   LOCAL l_billingAddressesEntity
        l_billingAddressesEntity := BillingAddressesEntity():jinit_BillingAddressesEntity_1( ::getWeblisketSession_0():getUserName_0() )
        Self:f_streetAddresses := l_billingAddressesEntity:get_0()
        IF ( Self:f_streetAddresses == NIL )
            RETURN .F.
        ENDIF
        IF ( Self:f_streetAddresses:size_0() < 1 )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD validationInfo_0() CLASS ValidationView
        RETURN e"No Billing Addresses to display.<br />"

    
METHOD toValidationInfoDoc_0() CLASS ValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS ValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS ValidationView
        RETURN ::BillingAddressesView:getTransformInfoInterface_0()



