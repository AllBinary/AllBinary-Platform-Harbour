// Generated Code Do Not Modify
// package org.allbinary.business.time.modified
#include "hbclass.ch"

CREATE CLASS TimeLastModifiedView INHERIT JObject
   VAR f_timeLastModified
   METHOD initFields_TimeLastModifiedView()
   METHOD jifaces()
   MESSAGE jinit_TimeLastModifiedView_1_Tim_16fabdddfe METHOD jm1(l_timeLastModified)
   METHOD jinit_TimeLastModifiedView_1_Node(l_node)
   METHOD toXmlNode_1(l_document)
   METHOD getTimeLastModified_0()
   METHOD setTimeLastModified_1(l_timeLastModified)
   METHOD jinit_TimeLastModifiedView_1(a1)
ENDCLASS

CREATE CLASS TimeLastModifiedView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeLastModifiedView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeLastModifiedView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeLastModifiedView_jstatics
   RETURN Self

METHOD initFields_TimeLastModifiedView() CLASS TimeLastModifiedView
   TimeLastModifiedView_jcls()
   RETURN Self

METHOD jifaces() CLASS TimeLastModifiedView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm1(l_timeLastModified) CLASS TimeLastModifiedView
   ::JObject:jinit_JObject_0()
   ::initFields_TimeLastModifiedView()
        ::setTimeLastModified_1( l_timeLastModified )
   RETURN Self

    
METHOD jinit_TimeLastModifiedView_1_Node(l_node) CLASS TimeLastModifiedView
   ::JObject:jinit_JObject_0()
   ::initFields_TimeLastModifiedView()
        ::setTimeLastModified_1( TimeLastModified():jinit_TimeLastModified_1( DomNodeHelper_jcls():getTextNodeValue_1( l_node ) ) )
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS TimeLastModifiedView
        RETURN ModDomHelper_jcls():createTextNode_3( l_document, EntryData_jcls():getInstance_0():f_TIMECREATED, ::getTimeLastModified_0():toString_0() )

    
METHOD getTimeLastModified_0() CLASS TimeLastModifiedView
        RETURN Self:f_timeLastModified

    
METHOD setTimeLastModified_1(l_timeLastModified) CLASS TimeLastModifiedView
        Self:f_timeLastModified := l_timeLastModified
    RETURN NIL


METHOD jinit_TimeLastModifiedView_1(a1) CLASS TimeLastModifiedView
    IF JR_IsA(a1, "TimeLastModified")
        RETURN ::jinit_TimeLastModifiedView_1_Tim_16fabdddfe(a1)
    ENDIF
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_TimeLastModifiedView_1_Node(a1)
    ENDIF
    RETURN ::jinit_TimeLastModifiedView_1_Tim_16fabdddfe(a1)


