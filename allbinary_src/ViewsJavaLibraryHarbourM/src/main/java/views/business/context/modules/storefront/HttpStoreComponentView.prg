// Generated Code Do Not Modify
// package views.business.context.modules.storefront
#include "hbclass.ch"

CREATE CLASS HttpStoreComponentView INHERIT HttpComponentView
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_HttpStoreComponentView()
   METHOD jinit_HttpStoreComponentView_1(l_transformInfoInterface)
   METHOD view_0()
ENDCLASS

CREATE CLASS HttpStoreComponentView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HttpStoreComponentView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HttpStoreComponentView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HttpStoreComponentView_jstatics
   RETURN Self

METHOD initFields_HttpStoreComponentView() CLASS HttpStoreComponentView
   HttpStoreComponentView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_HttpStoreComponentView_1(l_transformInfoInterface) CLASS HttpStoreComponentView
        ::HttpComponentView:jinit_HttpComponentView_1( l_transformInfoInterface )
        ::initFields_HttpStoreComponentView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setTransformDocumentInterface_1( TransformStoreDocumentFactory_jcls():getInstance_2( ::getPageContext_0(), ::getWeblisketSession_0() ) )
   RETURN Self

    
METHOD view_0() CLASS HttpStoreComponentView
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70477, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"view" )
            ENDIF
            ::toXmlDoc_0()
            l_success := XmlDocumentHelper_jcls():toString_1( ::getDoc_0() )
            l_result := StoreTransformer():jinit_StoreTransformer_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() ):translate_1( l_success )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70477
            IF ValType( jvcN70477 ) != "C"
                jvcN70477 := JR_Caught( jvcN70477 )
                IF JR_InstanceOf( jvcN70477, "Exception" )
                l_e := jvcN70477
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70477 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



