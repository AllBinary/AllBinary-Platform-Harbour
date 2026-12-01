// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.data
#include "hbclass.ch"

CREATE CLASS TransformStoreDocument INHERIT TransformHttpRequestDocument
   VAR f_logUtil
   METHOD initFields_TransformStoreDocument()
   METHOD jinit_TransformStoreDocument_2(l_pageContext, l_weblisketSession)
   METHOD jinit_TransformStoreDocument_1(l_searchRequest)
ENDCLASS

CREATE CLASS TransformStoreDocument_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformStoreDocument_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformStoreDocument_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformStoreDocument_jstatics
   RETURN Self

METHOD initFields_TransformStoreDocument() CLASS TransformStoreDocument
   TransformStoreDocument_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TransformStoreDocument_2(l_pageContext, l_weblisketSession) CLASS TransformStoreDocument
   LOCAL l_storeName, jvcN70177, l_e
        ::TransformHttpRequestDocument:jinit_TransformHttpRequestDocument_2( l_pageContext, l_weblisketSession )
        ::initFields_TransformStoreDocument()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_storeName := l_weblisketSession:getStoreName_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Using Session StoreName: " + l_storeName ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
            ENDIF
            ::getBaseNode_0():appendChild_1( StoreFrontViewFactory_jcls():getInstance_1( l_storeName ):toXmlNode_1( ::getDoc_0() ) )
            ::getBaseNode_0():appendChild_1( RequestParams():jinit_RequestParams_1( l_pageContext:getRequest_0() ):toXmlNode_1( ::getDoc_0() ) )
        RECOVER USING jvcN70177
            IF ValType( jvcN70177 ) != "C"
                jvcN70177 := JR_Caught( jvcN70177 )
                IF JR_InstanceOf( jvcN70177, "Exception" )
                l_e := jvcN70177
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70177 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD jinit_TransformStoreDocument_1(l_searchRequest) CLASS TransformStoreDocument
   LOCAL jvcN70803, l_e
        ::TransformHttpRequestDocument:jinit_TransformHttpRequestDocument_1( l_searchRequest )
        ::initFields_TransformStoreDocument()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::getBaseNode_0():appendChild_1( StoreFrontViewFactory_jcls():getInstance_1( l_searchRequest:getStoreFront_0():getName_0() ):toXmlNode_1( ::getDoc_0() ) )
            ::getBaseNode_0():appendChild_1( l_searchRequest:getParams_0():getParamsNode_1( ::getDoc_0() ) )
        RECOVER USING jvcN70803
            IF ValType( jvcN70803 ) != "C"
                jvcN70803 := JR_Caught( jvcN70803 )
                IF JR_InstanceOf( jvcN70803, "Exception" )
                l_e := jvcN70803
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70803 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self



