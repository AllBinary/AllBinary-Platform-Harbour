// Generated Code Do Not Modify
// package views.admin.payment.gateway
#include "hbclass.ch"

CREATE CLASS GatewayValidationView INHERIT HttpStoreComponentView
   METHOD initFields_GatewayValidationView()
   METHOD jifaces()
   METHOD jinit_GatewayValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD toXmlDoc_0()
   METHOD toXmlNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS GatewayValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GatewayValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GatewayValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GatewayValidationView_jstatics
   RETURN Self

METHOD initFields_GatewayValidationView() CLASS GatewayValidationView
   GatewayValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS GatewayValidationView
   RETURN " ValidationComponentInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_GatewayValidationView_1(l_transformInfoInterface) CLASS GatewayValidationView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_GatewayValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS GatewayValidationView
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS GatewayValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS GatewayValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS GatewayValidationView
        Break( JR_Throwable( Exception():jinit_Exception_1( e"validationInfo" ) ) )

    
METHOD toXmlDoc_0() CLASS GatewayValidationView
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GatewayValidationView
        RETURN NIL

    
METHOD view_0() CLASS GatewayValidationView
        RETURN GatewayView():jinit_GatewayView_1( ::getTransformInfoInterface_0() ):view_0()

    
METHOD getTransformInfoInterface_0() CLASS GatewayValidationView
        RETURN ::HttpStoreComponentView:getTransformInfoInterface_0()



