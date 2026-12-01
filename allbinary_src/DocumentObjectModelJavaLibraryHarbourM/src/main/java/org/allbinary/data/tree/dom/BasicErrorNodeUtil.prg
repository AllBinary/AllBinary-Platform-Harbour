// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS BasicErrorNodeUtil INHERIT JObject
   METHOD initFields_BasicErrorNodeUtil()
   METHOD jinit_BasicErrorNodeUtil_0()
ENDCLASS

CREATE CLASS BasicErrorNodeUtil_jstatics
   METHOD jclinit()
   METHOD get_2(l_document, l_errorText)
ENDCLASS

FUNCTION BasicErrorNodeUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicErrorNodeUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicErrorNodeUtil_jstatics
   RETURN Self

METHOD initFields_BasicErrorNodeUtil() CLASS BasicErrorNodeUtil
   BasicErrorNodeUtil_jcls()
   RETURN Self

    
METHOD jinit_BasicErrorNodeUtil_0() CLASS BasicErrorNodeUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BasicErrorNodeUtil()
   RETURN Self

    
METHOD get_2(l_document, l_errorText) CLASS BasicErrorNodeUtil_jstatics
   LOCAL l_node, jvrv, jvx := "", jvcN66906, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_node := l_document:createElement_1( ErrorData_jcls():getInstance_0():f_NAME )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ErrorData_jcls():getInstance_0():f_TEXT, l_errorText ) )
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN66906
            IF ValType( jvcN66906 ) != "C"
                jvcN66906 := JR_Caught( jvcN66906 )
                IF JR_InstanceOf( jvcN66906, "Exception" )
                l_e := jvcN66906
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Error Node Creation Failure" ) ) )
                ELSE
                    Break( jvcN66906 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



