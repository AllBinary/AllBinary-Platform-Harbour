// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping.modules
#include "hbclass.ch"

CREATE CLASS BasicWeightShippingModuleView INHERIT BasicWeightShippingModule
   VAR f_logUtil
   MESSAGE initFields_BasicWeightShippingModuleView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicWeightShippingModuleView_0 METHOD jm2()
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS BasicWeightShippingModuleView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicWeightShippingModuleView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicWeightShippingModuleView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicWeightShippingModuleView_jstatics
   RETURN Self

METHOD jm1() CLASS BasicWeightShippingModuleView
   BasicWeightShippingModuleView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicWeightShippingModuleView
   RETURN " DomNodeInterface " + ::BasicWeightShippingModule:jifaces()

    
METHOD jm2() CLASS BasicWeightShippingModuleView
   ::BasicWeightShippingModule:jinit_BasicWeightShippingModule_0()
   ::initFields_BasicWeightShippingModuleView()
   RETURN Self

    
METHOD isValid_0() CLASS BasicWeightShippingModuleView
        RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS BasicWeightShippingModuleView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS BasicWeightShippingModuleView
        RETURN NIL

    
METHOD validationInfo_0() CLASS BasicWeightShippingModuleView
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS BasicWeightShippingModuleView
   LOCAL l_shippingMethodNode, jvrv, jvx := "", jvcN69602, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_shippingMethodNode := l_document:createElement_1( ShippingMethodData_jcls():f_NAME )
            l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ShippingMethodData_jcls():f_NAME, ::getName_0() ) )
            l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ShippingMethodData_jcls():f_DESCRIPTION, ::getDescription_0() ) )
            jvrv := l_shippingMethodNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69602
            IF ValType( jvcN69602 ) != "C"
                jvcN69602 := JR_Caught( jvcN69602 )
                IF JR_InstanceOf( jvcN69602, "Exception" )
                l_e := jvcN69602
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69602 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toXmlDoc_0() CLASS BasicWeightShippingModuleView
   LOCAL l_document, jvrv, jvx := "", jvcN70056, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_document := DomDocumentHelper_jcls():create_0()
            jvrv := l_document
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70056
            IF ValType( jvcN70056 ) != "C"
                jvcN70056 := JR_Caught( jvcN70056 )
                IF JR_InstanceOf( jvcN70056, "Exception" )
                l_e := jvcN70056
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlDoc", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70056 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD view_0() CLASS BasicWeightShippingModuleView
   LOCAL jvrv, jvx := "", jvcN70321, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::f_commonStrings:f_NOT_IMPLEMENTED
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70321
            IF ValType( jvcN70321 ) != "C"
                jvcN70321 := JR_Caught( jvcN70321 )
                IF JR_InstanceOf( jvcN70321, "Exception" )
                l_e := jvcN70321
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70321 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



