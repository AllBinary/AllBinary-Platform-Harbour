// Generated Code Do Not Modify
// package views.admin.workflow
#include "hbclass.ch"

CREATE CLASS WorkFlowsView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_workFlowsVector
   METHOD initFields_WorkFlowsView()
   METHOD jifaces()
   METHOD jinit_WorkFlowsView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS WorkFlowsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowsView_jstatics
   RETURN Self

METHOD initFields_WorkFlowsView() CLASS WorkFlowsView
   WorkFlowsView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS WorkFlowsView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_WorkFlowsView_1(l_transformInfoInterface) CLASS WorkFlowsView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_WorkFlowsView()
        Self:f_workFlowsVector := WorkFlowEntityFactory_jcls():getInstance_0():create2_0():get_1( ::getWeblisketSession_0():getStoreName_0() )
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS WorkFlowsView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS WorkFlowsView
   LOCAL jvrv, jvx := "", jvcN71383, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71383
            IF ValType( jvcN71383 ) != "C"
                jvcN71383 := JR_Caught( jvcN71383 )
                IF JR_InstanceOf( jvcN71383, "Exception" )
                l_e := jvcN71383
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71383 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS WorkFlowsView
   LOCAL l_node, l_size, l_index, jvforN71758, l_workFlowInterface, jvrv, jvx := "", jvcN71631, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_node := l_document:createElement_1( WorkFlowData_jcls():getInstance_0():f_WORKFLOWS )
            l_size := Self:f_workFlowsVector:size_0()
            l_index := 0
            jvforN71758 := .T.
            DO WHILE IIF( jvforN71758, ( jvforN71758 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_workFlowInterface := Self:f_workFlowsVector:get_1( l_index )
            ENDDO
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71631
            IF ValType( jvcN71631 ) != "C"
                jvcN71631 := JR_Caught( jvcN71631 )
                IF JR_InstanceOf( jvcN71631, "Exception" )
                l_e := jvcN71631
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlNode()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71631 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



