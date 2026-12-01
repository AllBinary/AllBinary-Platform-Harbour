// Generated Code Do Not Modify
// package views.admin.customizers
#include "hbclass.ch"

CREATE CLASS CustomizersView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_customizersVector
   METHOD initFields_CustomizersView()
   METHOD jifaces()
   METHOD jinit_CustomizersView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS CustomizersView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomizersView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomizersView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomizersView_jstatics
   RETURN Self

METHOD initFields_CustomizersView() CLASS CustomizersView
   CustomizersView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CustomizersView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_CustomizersView_1(l_transformInfoInterface) CLASS CustomizersView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_CustomizersView()
        Self:f_customizersVector := TransformInfoEntityBuilder_jcls():getInstance_0():getNames_1( ::getWeblisketSession_0():getStoreName_0() )
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS CustomizersView
   LOCAL l_node, l_unsortedCustomizerViewVector, l_size, l_index, jvforN73158, l_viewName, l_objectArray, jvforN73680, l_viewNameNode, jvrv, jvx := "", jvcN72986, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_node := l_document:createElement_1( TransformTemplateCustomizersData_jcls():f_NAME )
            l_unsortedCustomizerViewVector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_size := Self:f_customizersVector:size_0()
            l_index := 0
            jvforN73158 := .T.
            DO WHILE IIF( jvforN73158, ( jvforN73158 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_viewName := Self:f_customizersVector:get_1( l_index )
                IF ( ( ( ( l_viewName:indexOf_1( CustomizerTransformInfoData_jcls():f_NAME ) > 0 ) .AND. ( l_viewName:indexOf_1( GLOBALS2_jcls():f_EDIT ) > 0 ) ) .AND. ( l_viewName:indexOf_1( BodyData_jcls():getInstance_0():f_VIEWNAMEKEY ) > 0 ) ) .AND. ( l_viewName:indexOf_1( TitleData_jcls():getInstance_0():f_VIEWNAMEKEY ) > 0 ) )
                    l_unsortedCustomizerViewVector:add_1( l_viewName )
                ENDIF
            ENDDO
            l_objectArray := l_unsortedCustomizerViewVector:toArray_0()
            Arrays_jcls():sort_2( l_objectArray, StringComparator():jinit_StringComparator_0() )
            l_index := 0
            jvforN73680 := .T.
            DO WHILE IIF( jvforN73680, ( jvforN73680 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_objectArray ) ) )
                l_viewName := l_objectArray[ l_index + 1 ]
                l_viewNameNode := ModDomHelper_jcls():createNameValueNodes_4( l_document, TransformTemplateCustomizerData_jcls():f_NAME, l_viewName, TransformTemplateCustomizerUtil_jcls():getInstance_0():getPageNameHack_2( l_viewName, ::getWeblisketSession_0():getStoreName_0() ) )
                l_node:appendChild_1( l_viewNameNode )
            ENDDO
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72986
            IF ValType( jvcN72986 ) != "C"
                jvcN72986 := JR_Caught( jvcN72986 )
                IF JR_InstanceOf( jvcN72986, "Exception" )
                l_e := jvcN72986
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72986 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS CustomizersView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS CustomizersView
   LOCAL jvrv, jvx := "", jvcN74294, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74294
            IF ValType( jvcN74294 ) != "C"
                jvcN74294 := JR_Caught( jvcN74294 )
                IF JR_InstanceOf( jvcN74294, "Exception" )
                l_e := jvcN74294
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN74294 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



