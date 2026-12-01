// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.bodies.generic
#include "hbclass.ch"

CREATE CLASS GenericBodyCustomizerView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_body
   METHOD initFields_GenericBodyCustomizerView()
   METHOD jifaces()
   METHOD jinit_GenericBodyCustomizerView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD toXmlNode_1(l_document)
   METHOD view_0()
ENDCLASS

CREATE CLASS GenericBodyCustomizerView_jstatics
   VAR f_NAME INIT e"None"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericBodyCustomizerView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericBodyCustomizerView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericBodyCustomizerView_jstatics
   RETURN Self

METHOD initFields_GenericBodyCustomizerView() CLASS GenericBodyCustomizerView
   GenericBodyCustomizerView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GenericBodyCustomizerView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_GenericBodyCustomizerView_1(l_transformInfoInterface) CLASS GenericBodyCustomizerView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_GenericBodyCustomizerView()
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS GenericBodyCustomizerView
        ::addDomNodeInterface_1( Self:f_body )
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GenericBodyCustomizerView
   LOCAL l_pageName
        l_pageName := TransformTemplateCustomizerUtil_jcls():getInstance_0():getPageNameHack_2( ::getTransformInfoInterface_0():getName_0(), ::getWeblisketSession_0():getStoreName_0() )
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_pageName )
            l_pageName := GenericBodyCustomizerView_jcls():f_NAME
        ENDIF
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, PageData_jcls():getInstance_0():f_NAME, l_pageName )

    
METHOD view_0() CLASS GenericBodyCustomizerView
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72055, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            l_success := XmlDocumentHelper_jcls():toString_1( ::getDoc_0() )
            l_result := StoreTransformer():jinit_StoreTransformer_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() ):translate_1( l_success )
            jvrv := StringEscapeUtils_jcls():unescapeHtml3_1( l_result )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72055
            IF ValType( jvcN72055 ) != "C"
                jvcN72055 := JR_Caught( jvcN72055 )
                IF JR_InstanceOf( jvcN72055, "Exception" )
                l_e := jvcN72055
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72055 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



