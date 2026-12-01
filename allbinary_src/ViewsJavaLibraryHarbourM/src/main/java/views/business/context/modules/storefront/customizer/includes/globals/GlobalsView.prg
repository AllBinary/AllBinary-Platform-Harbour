// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.globals
#include "hbclass.ch"

CREATE CLASS GlobalsView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_globalsValidation
   METHOD initFields_GlobalsView()
   METHOD jifaces()
   METHOD jinit_GlobalsView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD toXmlNode_1(l_document)
   METHOD view_0()
ENDCLASS

CREATE CLASS GlobalsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GlobalsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GlobalsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GlobalsView_jstatics
   RETURN Self

METHOD initFields_GlobalsView() CLASS GlobalsView
   GlobalsView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GlobalsView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_GlobalsView_1(l_transformInfoInterface) CLASS GlobalsView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_GlobalsView()
        Self:f_globalsValidation := GlobalsValidation():jinit_GlobalsValidation_1( ::getWeblisketSession_0():getStoreName_0() )
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS GlobalsView
        ::addDomNodeInterface_1( Self:f_globalsValidation )
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GlobalsView
   LOCAL jvrv, jvx := "", jvcN70783, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_globalsValidation:toXmlNode_1( l_document )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70783
            IF ValType( jvcN70783 ) != "C"
                jvcN70783 := JR_Caught( jvcN70783 )
                IF JR_InstanceOf( jvcN70783, "Exception" )
                l_e := jvcN70783
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70783 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD view_0() CLASS GlobalsView
   LOCAL jvrv, jvx := "", jvcN71055, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71055
            IF ValType( jvcN71055 ) != "C"
                jvcN71055 := JR_Caught( jvcN71055 )
                IF JR_InstanceOf( jvcN71055, "Exception" )
                l_e := jvcN71055
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71055 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



