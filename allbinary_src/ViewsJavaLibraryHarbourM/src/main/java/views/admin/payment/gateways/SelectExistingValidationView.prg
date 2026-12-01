// Generated Code Do Not Modify
// package views.admin.payment.gateways
#include "hbclass.ch"

CREATE CLASS SelectExistingValidationView INHERIT HttpStoreComponentView
   MESSAGE initFields_SelectExistingValidationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SelectExistingValidationView_1 METHOD jm2(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD toXmlDoc_0()
   METHOD toXmlNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS SelectExistingValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectExistingValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectExistingValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectExistingValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS SelectExistingValidationView
   SelectExistingValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS SelectExistingValidationView
   RETURN " ValidationComponentInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS SelectExistingValidationView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_SelectExistingValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS SelectExistingValidationView
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS SelectExistingValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS SelectExistingValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS SelectExistingValidationView
        Break( JR_Throwable( Exception():jinit_Exception_1( e"validationInfo" ) ) )

    
METHOD toXmlDoc_0() CLASS SelectExistingValidationView
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS SelectExistingValidationView
        RETURN NIL

    
METHOD view_0() CLASS SelectExistingValidationView
        RETURN SelectExistingView():jinit_SelectExistingView_1( ::getTransformInfoInterface_0() ):view_0()

    
METHOD getTransformInfoInterface_0() CLASS SelectExistingValidationView
        RETURN ::HttpStoreComponentView:getTransformInfoInterface_0()



