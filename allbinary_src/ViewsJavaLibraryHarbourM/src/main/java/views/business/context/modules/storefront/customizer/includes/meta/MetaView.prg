// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.meta
#include "hbclass.ch"

CREATE CLASS MetaView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_metasValidation
   METHOD initFields_MetaView()
   METHOD jifaces()
   METHOD jinit_MetaView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD toXmlNode_1(l_document)
   METHOD view_0()
ENDCLASS

CREATE CLASS MetaView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MetaView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MetaView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MetaView_jstatics
   RETURN Self

METHOD initFields_MetaView() CLASS MetaView
   MetaView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS MetaView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_MetaView_1(l_transformInfoInterface) CLASS MetaView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_MetaView()
        Self:f_metasValidation := MetasValidation():jinit_MetasValidation_1( ::getWeblisketSession_0():getStoreName_0() )
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS MetaView
        ::addDomNodeInterface_1( Self:f_metasValidation )
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS MetaView
   LOCAL jvrv, jvx := "", jvcN70788, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_metasValidation:toXmlNode_1( l_document )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70788
            IF ValType( jvcN70788 ) != "C"
                jvcN70788 := JR_Caught( jvcN70788 )
                IF JR_InstanceOf( jvcN70788, "Exception" )
                l_e := jvcN70788
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70788 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD view_0() CLASS MetaView
   LOCAL jvrv, jvx := "", jvcN71060, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71060
            IF ValType( jvcN71060 ) != "C"
                jvcN71060 := JR_Caught( jvcN71060 )
                IF JR_InstanceOf( jvcN71060, "Exception" )
                l_e := jvcN71060
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71060 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



