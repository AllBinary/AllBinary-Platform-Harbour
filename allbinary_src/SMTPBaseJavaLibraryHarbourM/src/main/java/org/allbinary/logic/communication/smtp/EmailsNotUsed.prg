// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp
#include "hbclass.ch"

CREATE CLASS EmailsNotUsed INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_emailInfoVector
   METHOD initFields_EmailsNotUsed()
   METHOD jifaces()
   METHOD jinit_EmailsNotUsed_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS EmailsNotUsed_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmailsNotUsed_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailsNotUsed_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailsNotUsed_jstatics
   RETURN Self

METHOD initFields_EmailsNotUsed() CLASS EmailsNotUsed
   EmailsNotUsed_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EmailsNotUsed
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_EmailsNotUsed_0() CLASS EmailsNotUsed
   ::JObject:jinit_JObject_0()
   ::initFields_EmailsNotUsed()
        Self:f_emailInfoVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS EmailsNotUsed
   LOCAL l_node, l_size, l_index, jvforN70770, l_email, l_emailNode, jvrv, jvx := "", jvcN70537, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENT )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"toXmlNode" )
            ENDIF
            l_node := l_document:createElement_1( EmailData_jcls():f_NAME )
            l_size := Self:f_emailInfoVector:size_0()
            l_index := 0
            jvforN70770 := .T.
            DO WHILE IIF( jvforN70770, ( jvforN70770 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_email := Self:f_emailInfoVector:get_1( l_index )
                l_emailNode := l_email:toXmlNode_1( l_document )
                IF ( l_emailNode != NIL )
                    l_node:appendChild_1( l_emailNode )
                ENDIF
            ENDDO
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENT )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, e"toXmlNode()" )
            ENDIF
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70537
            IF ValType( jvcN70537 ) != "C"
                jvcN70537 := JR_Caught( jvcN70537 )
                IF JR_InstanceOf( jvcN70537, "Exception" )
                l_e := jvcN70537
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlNode()", l_e )
            ENDIF
            l_error := e"Error Processing Order.  Please contact us if error persists.<p/>"
            RETURN BasicErrorNodeUtil_jcls():get_2( l_document, l_error )
                ELSE
                    Break( jvcN70537 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



