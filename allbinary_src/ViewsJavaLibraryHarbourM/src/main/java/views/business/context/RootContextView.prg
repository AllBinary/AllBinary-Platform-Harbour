// Generated Code Do Not Modify
// package views.business.context
#include "hbclass.ch"

CREATE CLASS RootContextView INHERIT HttpStoreComponentView
   VAR f_logUtil
   METHOD initFields_RootContextView()
   METHOD jifaces()
   METHOD jinit_RootContextView_1(l_transformInfoInterface)
   METHOD view_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS RootContextView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RootContextView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RootContextView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RootContextView_jstatics
   RETURN Self

METHOD initFields_RootContextView() CLASS RootContextView
   RootContextView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS RootContextView
   RETURN " TransformTemplateInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_RootContextView_1(l_transformInfoInterface) CLASS RootContextView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_RootContextView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, e"RootContextView()" )
        ENDIF
   RETURN Self

    
METHOD view_0() CLASS RootContextView
   LOCAL l_viewName, l_componentInterface, jvrv, jvx := "", jvcN70889, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"View Name: " + ::getTransformInfoInterface_0():getName_0() ), Self, e"view()" )
            ENDIF
            l_viewName := ::getName_0()
            l_componentInterface := TransformFactory_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, l_viewName, ::getTransformInfoInterface_0() )
            jvrv := l_componentInterface:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70889
            IF ValType( jvcN70889 ) != "C"
                jvcN70889 := JR_Caught( jvcN70889 )
                IF JR_InstanceOf( jvcN70889, "Exception" )
                l_e := jvcN70889
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70889 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getName_0() CLASS RootContextView
   LOCAL l_objectConfig, l_componentsVector, l_transformInfoInterface, l_viewName, jvrv, jvx := "", jvcN71376, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_objectConfig := NoTemplateTransformInfoObjectConfig():jinit_NoTemplateTransformInfoObjectConfig_2( ::getTransformInfoInterface_0(), ::getTransformInfoInterface_0():getObjectConfigInterface_0():toXmlDoc_0() )
            l_componentsVector := l_objectConfig:getTransforms_0()
            IF ( l_componentsVector:size_0() == 0 )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Template View Not Set - No Components" ) ) )
            ENDIF
            IF ( l_componentsVector:size_0() > 1 )
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"To Many Root Template Views: " + JR_Str( l_componentsVector:size_0() ) ) ) ) )
            ENDIF
            l_transformInfoInterface := l_componentsVector:get_1( 0 )
            l_viewName := l_transformInfoInterface:getName_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Root Template With View Name: " + l_viewName ), Self, e"getName()" )
            ENDIF
            IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_viewName )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Template View Not Set - No View Name" ) ) )
            ENDIF
            jvrv := l_viewName
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71376
            IF ValType( jvcN71376 ) != "C"
                jvcN71376 := JR_Caught( jvcN71376 )
                IF JR_InstanceOf( jvcN71376, "Exception" )
                l_e := jvcN71376
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getName()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71376 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



