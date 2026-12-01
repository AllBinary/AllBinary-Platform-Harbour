// Generated Code Do Not Modify
// package views.generic.user
#include "hbclass.ch"

CREATE CLASS UsersView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_userVector
   METHOD initFields_UsersView()
   METHOD jifaces()
   METHOD jinit_UsersView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS UsersView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UsersView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UsersView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UsersView_jstatics
   RETURN Self

METHOD initFields_UsersView() CLASS UsersView
   UsersView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UsersView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_UsersView_1(l_transformInfoInterface) CLASS UsersView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_UsersView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS UsersView
   LOCAL l_usersNode, l_size, l_index, jvforN73528, l_userInterface, l_node, jvrv, jvx := "", jvcN73416, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_usersNode := l_document:createElement_1( UsersData_jcls():f_NAME )
            l_size := Self:f_userVector:size_0()
            l_index := 0
            jvforN73528 := .T.
            DO WHILE IIF( jvforN73528, ( jvforN73528 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_userInterface := Self:f_userVector:get_1( l_index )
                IF ( l_userInterface != NIL )
                    l_node := UserDomNode():jinit_UserDomNode_1( l_userInterface ):toXmlNode_1( l_document )
                    l_usersNode:appendChild_1( l_node )
                ELSE
                    Self:f_logUtil:putF_3( e"UserHelper", Self, e"toXmlNode" )
                ENDIF
            ENDDO
            jvrv := l_usersNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73416
            IF ValType( jvcN73416 ) != "C"
                jvcN73416 := JR_Caught( jvcN73416 )
                IF JR_InstanceOf( jvcN73416, "Exception" )
                l_e := jvcN73416
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73416 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS UsersView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS UsersView
   LOCAL jvrv, jvx := "", jvcN74131, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74131
            IF ValType( jvcN74131 ) != "C"
                jvcN74131 := JR_Caught( jvcN74131 )
                IF JR_InstanceOf( jvcN74131, "Exception" )
                l_e := jvcN74131
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN74131 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



