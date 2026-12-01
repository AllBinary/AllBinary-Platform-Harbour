// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.configuration
#include "hbclass.ch"

CREATE CLASS UserConfigurationDomDocumentMapping INHERIT JObject
   VAR f_userConfigurationInterface
   MESSAGE initFields_UserConfigurationDomD_e60783618b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UserConfigurationDomDocumentMapping_1 METHOD jm2(l_userConfigurationInterface)
   METHOD toXmlDoc_0()
   METHOD toDomDocumentString_0()
ENDCLASS

CREATE CLASS UserConfigurationDomDocumentMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserConfigurationDomDocumentMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserConfigurationDomDocumentMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserConfigurationDomDocumentMapping_jstatics
   RETURN Self

METHOD jm1() CLASS UserConfigurationDomDocumentMapping
   UserConfigurationDomDocumentMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS UserConfigurationDomDocumentMapping
   RETURN " DomDocumentMappingInterface " + ::JObject:jifaces()

    
METHOD jm2(l_userConfigurationInterface) CLASS UserConfigurationDomDocumentMapping
   ::JObject:jinit_JObject_0()
   ::initFields_UserConfigurationDomD_e60783618b()
        Self:f_userConfigurationInterface := l_userConfigurationInterface
   RETURN Self

    
METHOD toXmlDoc_0() CLASS UserConfigurationDomDocumentMapping
   LOCAL l_document, l_node
        l_document := DomDocumentHelper_jcls():create_0()
        l_node := UserConfigurationView():jinit_UserConfigurationView_1( Self:f_userConfigurationInterface ):toXmlNode_1( l_document )
        l_document:appendChild_1( l_node )
        RETURN l_document

    
METHOD toDomDocumentString_0() CLASS UserConfigurationDomDocumentMapping
        RETURN XmlDocumentHelper_jcls():toString_1( ::toXmlDoc_0() )



