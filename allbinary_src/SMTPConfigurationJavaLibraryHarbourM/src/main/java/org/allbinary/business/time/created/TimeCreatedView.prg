// Generated Code Do Not Modify
// package org.allbinary.business.time.created
#include "hbclass.ch"

CREATE CLASS TimeCreatedView INHERIT JObject
   VAR f_timeCreated
   METHOD initFields_TimeCreatedView()
   METHOD jifaces()
   METHOD jinit_TimeCreatedView_1_TimeCreated(l_timeCreated)
   METHOD jinit_TimeCreatedView_1_Node(l_node)
   METHOD toXmlNode_1(l_document)
   METHOD getTimeCreated_0()
   METHOD setTimeCreated_1(l_timeCreated)
   METHOD jinit_TimeCreatedView_1(a1)
ENDCLASS

CREATE CLASS TimeCreatedView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeCreatedView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeCreatedView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeCreatedView_jstatics
   RETURN Self

METHOD initFields_TimeCreatedView() CLASS TimeCreatedView
   TimeCreatedView_jcls()
   RETURN Self

METHOD jifaces() CLASS TimeCreatedView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_TimeCreatedView_1_TimeCreated(l_timeCreated) CLASS TimeCreatedView
   ::JObject:jinit_JObject_0()
   ::initFields_TimeCreatedView()
        ::setTimeCreated_1( l_timeCreated )
   RETURN Self

    
METHOD jinit_TimeCreatedView_1_Node(l_node) CLASS TimeCreatedView
   ::JObject:jinit_JObject_0()
   ::initFields_TimeCreatedView()
        ::setTimeCreated_1( TimeCreated():jinit_TimeCreated_1( DomNodeHelper_jcls():getTextNodeValue_1( l_node ) ) )
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS TimeCreatedView
        RETURN ModDomHelper_jcls():createTextNode_3( l_document, EntryData_jcls():getInstance_0():f_TIMECREATED, ::getTimeCreated_0():toString_0() )

    
METHOD getTimeCreated_0() CLASS TimeCreatedView
        RETURN Self:f_timeCreated

    
METHOD setTimeCreated_1(l_timeCreated) CLASS TimeCreatedView
        Self:f_timeCreated := l_timeCreated
    RETURN NIL


METHOD jinit_TimeCreatedView_1(a1) CLASS TimeCreatedView
    IF JR_IsA(a1, "TimeCreated")
        RETURN ::jinit_TimeCreatedView_1_TimeCreated(a1)
    ENDIF
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_TimeCreatedView_1_Node(a1)
    ENDIF
    RETURN ::jinit_TimeCreatedView_1_TimeCreated(a1)


