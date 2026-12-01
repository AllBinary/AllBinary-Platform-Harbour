// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping.modules
#include "hbclass.ch"

CREATE CLASS PickUpShippingModuleView INHERIT PickUpShippingModule
   VAR f_logUtil
   METHOD initFields_PickUpShippingModuleView()
   METHOD jifaces()
   METHOD jinit_PickUpShippingModuleView_0()
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD toXmlNode_1(l_document)
   METHOD validationInfo_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS PickUpShippingModuleView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickUpShippingModuleView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickUpShippingModuleView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickUpShippingModuleView_jstatics
   RETURN Self

METHOD initFields_PickUpShippingModuleView() CLASS PickUpShippingModuleView
   PickUpShippingModuleView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PickUpShippingModuleView
   RETURN " DomNodeInterface " + ::PickUpShippingModule:jifaces()

    
METHOD jinit_PickUpShippingModuleView_0() CLASS PickUpShippingModuleView
   ::PickUpShippingModule:jinit_PickUpShippingModule_0()
   ::initFields_PickUpShippingModuleView()
   RETURN Self

    
METHOD isValid_0() CLASS PickUpShippingModuleView
        RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS PickUpShippingModuleView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS PickUpShippingModuleView
        RETURN NIL

    
METHOD toXmlDoc_0() CLASS PickUpShippingModuleView
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS PickUpShippingModuleView
   LOCAL l_shippingMethodNode, jvrv, jvx := "", jvcN69527, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_shippingMethodNode := l_document:createElement_1( ShippingMethodData_jcls():f_NAME )
            l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ShippingMethodData_jcls():f_NAME, ::getName_0() ) )
            l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ShippingMethodData_jcls():f_DESCRIPTION, ::getDescription_0() ) )
            jvrv := l_shippingMethodNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69527
            IF ValType( jvcN69527 ) != "C"
                jvcN69527 := JR_Caught( jvcN69527 )
                IF JR_InstanceOf( jvcN69527, "Exception" )
                l_e := jvcN69527
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69527 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS PickUpShippingModuleView
        RETURN NIL

    
METHOD view_0() CLASS PickUpShippingModuleView
        RETURN NIL



