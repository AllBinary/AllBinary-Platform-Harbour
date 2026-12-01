// Generated Code Do Not Modify
// package views.business.context
#include "hbclass.ch"

CREATE CLASS HttpContextView INHERIT HttpComponentView
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_HttpContextView()
   METHOD jinit_HttpContextView_1(l_transformInfoInterface)
   METHOD view_0()
ENDCLASS

CREATE CLASS HttpContextView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HttpContextView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HttpContextView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HttpContextView_jstatics
   RETURN Self

METHOD initFields_HttpContextView() CLASS HttpContextView
   HttpContextView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_HttpContextView_1(l_transformInfoInterface) CLASS HttpContextView
        ::HttpComponentView:jinit_HttpComponentView_1( l_transformInfoInterface )
        ::initFields_HttpContextView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setTransformDocumentInterface_1( TransformHttpRequestDocumentFactory_jcls():getInstance_2( ::getPageContext_0(), ::getWeblisketSession_0() ) )
   RETURN Self

    
METHOD view_0() CLASS HttpContextView
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70461, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::toXmlDoc_0()
            l_success := XmlDocumentHelper_jcls():toString_1( ::getDoc_0() )
            l_result := ContextTransformer():jinit_ContextTransformer_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() ):translate_1( l_success )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70461
            IF ValType( jvcN70461 ) != "C"
                jvcN70461 := JR_Caught( jvcN70461 )
                IF JR_InstanceOf( jvcN70461, "Exception" )
                l_e := jvcN70461
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70461 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



