// Generated Code Do Not Modify
// package views.admin.payment.gateways
#include "hbclass.ch"

CREATE CLASS SelectNewValidationView INHERIT HttpStoreComponentView
   METHOD initFields_SelectNewValidationView()
   METHOD jifaces()
   METHOD jinit_SelectNewValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD toXmlDoc_0()
   METHOD toXmlNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS SelectNewValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectNewValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectNewValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectNewValidationView_jstatics
   RETURN Self

METHOD initFields_SelectNewValidationView() CLASS SelectNewValidationView
   SelectNewValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS SelectNewValidationView
   RETURN " ValidationComponentInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_SelectNewValidationView_1(l_transformInfoInterface) CLASS SelectNewValidationView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_SelectNewValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS SelectNewValidationView
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS SelectNewValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS SelectNewValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS SelectNewValidationView
        Break( JR_Throwable( Exception():jinit_Exception_1( e"validationInfo" ) ) )

    
METHOD toXmlDoc_0() CLASS SelectNewValidationView
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS SelectNewValidationView
        RETURN NIL

    
METHOD view_0() CLASS SelectNewValidationView
        RETURN SelectNewView():jinit_SelectNewView_1( ::getTransformInfoInterface_0() ):view_0()

    
METHOD getTransformInfoInterface_0() CLASS SelectNewValidationView
        RETURN ::HttpStoreComponentView:getTransformInfoInterface_0()



