// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom.document
#include "hbclass.ch"

CREATE CLASS DocumentToNode INHERIT JObject
   METHOD initFields_DocumentToNode()
   METHOD jinit_DocumentToNode_0()
ENDCLASS

CREATE CLASS DocumentToNode_jstatics
   VAR f_XMLROOT INIT e"<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
   VAR f_XMLROOTSTART INIT e"<?xml"
   VAR f_XMLROOTEND INIT e"?>"
   VAR f_XMLJSPROOTSTART INIT e"<jsp:root"
   VAR f_XMLEND INIT e">"
   VAR f_XMLJSPROOTENDSTART INIT e"</jsp:root"
   METHOD jclinit()
   METHOD convertDocumentToNodeString_1(l_documentString)
   METHOD removeXmlDefinitionFromDocumentString_1(l_documentString)
   METHOD remove_3(l_documentString, l_start, l_end)
ENDCLASS

FUNCTION DocumentToNode_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DocumentToNode_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DocumentToNode_jstatics
   RETURN Self

METHOD initFields_DocumentToNode() CLASS DocumentToNode
   DocumentToNode_jcls()
   RETURN Self

    
METHOD jinit_DocumentToNode_0() CLASS DocumentToNode
   ::JObject:jinit_JObject_0()
   ::initFields_DocumentToNode()
   RETURN Self

    
METHOD convertDocumentToNodeString_1(l_documentString) CLASS DocumentToNode_jstatics
   LOCAL l_replaceXmlRoot
        l_documentString := DocumentToNode_jcls():remove_3( l_documentString, DocumentToNode_jcls():f_XMLJSPROOTSTART, DocumentToNode_jcls():f_XMLEND )
        l_documentString := DocumentToNode_jcls():remove_3( l_documentString, DocumentToNode_jcls():f_XMLJSPROOTENDSTART, DocumentToNode_jcls():f_XMLEND )
        l_replaceXmlRoot := Replace():jinit_Replace_2( DocumentToNode_jcls():f_XMLROOT, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        RETURN l_replaceXmlRoot:all_1( l_documentString )

    
METHOD removeXmlDefinitionFromDocumentString_1(l_documentString) CLASS DocumentToNode_jstatics
        RETURN DocumentToNode_jcls():remove_3( l_documentString, DocumentToNode_jcls():f_XMLROOTSTART, DocumentToNode_jcls():f_XMLROOTEND )

    
METHOD remove_3(l_documentString, l_start, l_end) CLASS DocumentToNode_jstatics
   LOCAL l_startIndex, l_endIndex, l_startString, l_resultString
        l_startIndex := 0
        DO WHILE ( ! JR_Eq( (( l_startIndex := l_documentString:indexOf_1( l_start ) )), JR_I32( - ( 1 ) ) ) )
            IF ( l_startIndex >= 0 )
                l_endIndex := l_documentString:indexOf_2( l_end, l_startIndex )
                IF ( l_endIndex >= 0 )
                    l_startString := l_documentString:substring_2( 0, l_startIndex )
                    l_resultString := l_documentString:substring_1( JR_I32( l_endIndex + 1 ) )
                    RETURN ( l_startString + l_resultString )
                ENDIF
            ENDIF
        ENDDO
        RETURN l_documentString



