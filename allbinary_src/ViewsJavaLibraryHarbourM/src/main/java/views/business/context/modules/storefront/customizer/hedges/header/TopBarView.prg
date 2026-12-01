// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.hedges.header
#include "hbclass.ch"

CREATE CLASS TopBarView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_heading
   METHOD initFields_TopBarView()
   METHOD jifaces()
   METHOD jinit_TopBarView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD toXmlNode_1(l_document)
   METHOD view_0()
ENDCLASS

CREATE CLASS TopBarView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TopBarView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TopBarView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TopBarView_jstatics
   RETURN Self

METHOD initFields_TopBarView() CLASS TopBarView
   TopBarView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TopBarView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_TopBarView_1(l_transformInfoInterface) CLASS TopBarView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_TopBarView()
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS TopBarView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS TopBarView
   LOCAL jvrv, jvx := "", jvcN70546, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_heading:toXmlNode_1( l_document )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70546
            IF ValType( jvcN70546 ) != "C"
                jvcN70546 := JR_Caught( jvcN70546 )
                IF JR_InstanceOf( jvcN70546, "Exception" )
                l_e := jvcN70546
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70546 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD view_0() CLASS TopBarView
   LOCAL jvrv, jvx := "", jvcN70818, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70818
            IF ValType( jvcN70818 ) != "C"
                jvcN70818 := JR_Caught( jvcN70818 )
                IF JR_InstanceOf( jvcN70818, "Exception" )
                l_e := jvcN70818
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70818 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



