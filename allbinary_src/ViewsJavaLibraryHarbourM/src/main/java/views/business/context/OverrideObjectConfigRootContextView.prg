// Generated Code Do Not Modify
// package views.business.context
#include "hbclass.ch"

CREATE CLASS OverrideObjectConfigRootContextView INHERIT HttpStoreComponentView
   VAR f_logUtil
   MESSAGE initFields_OverrideObjectConfigR_4c33629754 METHOD jm1()
   MESSAGE jinit_OverrideObjectConfigRootContextView_1 METHOD jm2(l_transformInfoInterface)
   METHOD view_0()
ENDCLASS

CREATE CLASS OverrideObjectConfigRootContextView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OverrideObjectConfigRootContextView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OverrideObjectConfigRootContextView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OverrideObjectConfigRootContextView_jstatics
   RETURN Self

METHOD jm1() CLASS OverrideObjectConfigRootContextView
   OverrideObjectConfigRootContextView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface) CLASS OverrideObjectConfigRootContextView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_OverrideObjectConfigR_4c33629754()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, e"OverrideObjectRootContextView()" )
        ENDIF
   RETURN Self

    
METHOD view_0() CLASS OverrideObjectConfigRootContextView
   LOCAL l_rootTransformInfoInterface, l_stringBuffer, l_nameStart, l_overrideObjectConfigDocument, l_transformFactory, l_rootComponentInterface, l_transformTemplateInterface, l_componentInterface, l_transformInfoObjectConfigInterface, jvrv, jvx := "", jvcN71134, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"View Name: " + ::getTransformInfoInterface_0():getName_0() ), Self, e"view()" )
            ENDIF
            l_rootTransformInfoInterface := TransformInfoHttp():jinit_TransformInfoHttp_1( ::getTransformInfoInterface_0() )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( ::getTransformInfoInterface_0():getStoreName_0() )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
            l_nameStart := l_stringBuffer:toString_0()
            IF ( ::getTransformInfoInterface_0():getName_0():indexOf_1( GeneratorTransformInfoData_jcls():f_NAME ) > 0 )
                l_rootTransformInfoInterface:setName_1( ( l_nameStart + GeneratorTransformInfoData_jcls():f_NAME ) )
            ELSEIF ( ::getTransformInfoInterface_0():getName_0():indexOf_1( RootTransformInfoData_jcls():f_NAME ) > 0 )
                l_rootTransformInfoInterface:setName_1( ( l_nameStart + RootTransformInfoData_jcls():f_NAME ) )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Override Currently Not Supported" ) ) )
            ENDIF
            l_overrideObjectConfigDocument := ::getTransformInfoInterface_0():getObjectConfigInterface_0():toXmlDoc_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Retrieved OverrideObjectConfig: " + XmlDocumentHelper_jcls():toString_1( l_overrideObjectConfigDocument ) ), Self, e"view()" )
            ENDIF
            l_transformFactory := TransformFactory_jcls():getInstance_0()
            l_rootComponentInterface := l_transformFactory:getInstance_3( Self:f_abeClientInformation, l_rootTransformInfoInterface:getName_0(), l_rootTransformInfoInterface )
            l_transformTemplateInterface := l_rootComponentInterface
            l_componentInterface := l_transformFactory:getInstance_3( Self:f_abeClientInformation, l_transformTemplateInterface:getName_0(), l_rootComponentInterface:getTransformInfoInterface_0() )
            l_transformInfoObjectConfigInterface := TransformInfoObjectConfigAndMani_0fbf8376fd_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, l_componentInterface:getTransformInfoInterface_0(), l_overrideObjectConfigDocument )
            l_componentInterface:getTransformInfoInterface_0():setObjectConfigInterface_1( l_transformInfoObjectConfigInterface )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Set OverrideObjectConfig: " + l_componentInterface:getTransformInfoInterface_0():getObjectConfigInterface_0():toString_0() ), Self, e"view()" )
            ENDIF
            jvrv := l_componentInterface:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71134
            IF ValType( jvcN71134 ) != "C"
                jvcN71134 := JR_Caught( jvcN71134 )
                IF JR_InstanceOf( jvcN71134, "Exception" )
                l_e := jvcN71134
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71134 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



