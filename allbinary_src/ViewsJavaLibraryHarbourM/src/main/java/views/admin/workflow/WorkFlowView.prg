// Generated Code Do Not Modify
// package views.admin.workflow
#include "hbclass.ch"

CREATE CLASS WorkFlowView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_workFlowInterface
   METHOD initFields_WorkFlowView()
   METHOD jifaces()
   METHOD jinit_WorkFlowView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS WorkFlowView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowView_jstatics
   RETURN Self

METHOD initFields_WorkFlowView() CLASS WorkFlowView
   WorkFlowView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS WorkFlowView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_WorkFlowView_1(l_transformInfoInterface) CLASS WorkFlowView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_WorkFlowView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS WorkFlowView
   LOCAL jvrv, jvx := "", jvcN70212, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := NIL
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70212
            IF ValType( jvcN70212 ) != "C"
                jvcN70212 := JR_Caught( jvcN70212 )
                IF JR_InstanceOf( jvcN70212, "Exception" )
                l_e := jvcN70212
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlNode()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70212 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS WorkFlowView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS WorkFlowView
   LOCAL jvrv, jvx := "", jvcN70504, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70504
            IF ValType( jvcN70504 ) != "C"
                jvcN70504 := JR_Caught( jvcN70504 )
                IF JR_InstanceOf( jvcN70504, "Exception" )
                l_e := jvcN70504
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70504 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



