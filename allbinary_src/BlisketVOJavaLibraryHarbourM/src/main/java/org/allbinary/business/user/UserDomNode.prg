// Generated Code Do Not Modify
// package org.allbinary.business.user
#include "hbclass.ch"

CREATE CLASS UserDomNode INHERIT JObject
   VAR f_dataMappingInterface
   METHOD initFields_UserDomNode()
   METHOD jifaces()
   METHOD jinit_UserDomNode_1(l_dataMappingInterface)
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS UserDomNode_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserDomNode_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserDomNode_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserDomNode_jstatics
   RETURN Self

METHOD initFields_UserDomNode() CLASS UserDomNode
   UserDomNode_jcls()
   RETURN Self

METHOD jifaces() CLASS UserDomNode
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_UserDomNode_1(l_dataMappingInterface) CLASS UserDomNode
   ::JObject:jinit_JObject_0()
   ::initFields_UserDomNode()
        Self:f_dataMappingInterface := l_dataMappingInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS UserDomNode
   LOCAL l_EMPTY_STRING, l_hashMap
        l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        l_hashMap := Self:f_dataMappingInterface:toHashMap_0()
        l_hashMap:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_EMPTY_STRING )
        l_hashMap:put_2( EntryData_jcls():getInstance_0():f_ENCRYPTION, l_EMPTY_STRING )
        l_hashMap:put_2( UserData_jcls():f_PASSWORD, l_EMPTY_STRING )
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, UserData_jcls():f_NAME, l_hashMap )

    
METHOD toXmlDoc_0() CLASS UserDomNode
        RETURN NIL

    
METHOD view_0() CLASS UserDomNode
        RETURN NIL



