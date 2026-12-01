// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.bodies.generic.title
#include "hbclass.ch"

CREATE CLASS TitleBodyCustomizerView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_titleBody
   METHOD initFields_TitleBodyCustomizerView()
   METHOD jifaces()
   METHOD jinit_TitleBodyCustomizerView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD toXmlNode_1(l_document)
   METHOD view_0()
ENDCLASS

CREATE CLASS TitleBodyCustomizerView_jstatics
   VAR f_NAME INIT e"None"
   METHOD jclinit()
ENDCLASS

FUNCTION TitleBodyCustomizerView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleBodyCustomizerView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleBodyCustomizerView_jstatics
   RETURN Self

METHOD initFields_TitleBodyCustomizerView() CLASS TitleBodyCustomizerView
   TitleBodyCustomizerView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TitleBodyCustomizerView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_TitleBodyCustomizerView_1(l_transformInfoInterface) CLASS TitleBodyCustomizerView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_TitleBodyCustomizerView()
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS TitleBodyCustomizerView
        ::addDomNodeInterface_1( Self:f_titleBody )
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS TitleBodyCustomizerView
   LOCAL l_pageName
        l_pageName := TransformTemplateCustomizerUtil_jcls():getInstance_0():getPageNameHack_2( ::getTransformInfoInterface_0():getName_0(), ::getWeblisketSession_0():getStoreName_0() )
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_pageName )
            l_pageName := TitleBodyCustomizerView_jcls():f_NAME
        ENDIF
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, PageData_jcls():getInstance_0():f_NAME, l_pageName )

    
METHOD view_0() CLASS TitleBodyCustomizerView
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72177, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := XmlDocumentHelper_jcls():toString_1( ::getDoc_0() )
            l_result := StoreTransformer():jinit_StoreTransformer_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() ):translate_1( l_success )
            jvrv := StringEscapeUtils_jcls():unescapeHtml3_1( l_result )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72177
            IF ValType( jvcN72177 ) != "C"
                jvcN72177 := JR_Caught( jvcN72177 )
                IF JR_InstanceOf( jvcN72177, "Exception" )
                l_e := jvcN72177
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72177 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



