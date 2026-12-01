// Generated Code Do Not Modify
// package org.allbinary.business.context.configuration
#include "hbclass.ch"

CREATE CLASS ContextConfigurationDomDocumentMapping INHERIT JObject
   VAR f_contextConfigurationInterface
   MESSAGE initFields_ContextConfigurationD_41841bed69 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ContextConfigurationDomDoc_02e0afbc94 METHOD jm2(l_contextConfigurationInterface)
   METHOD toXmlDoc_0()
   METHOD toDomDocumentString_0()
ENDCLASS

CREATE CLASS ContextConfigurationDomDocumentMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ContextConfigurationDomDocumentMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextConfigurationDomDocumentMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextConfigurationDomDocumentMapping_jstatics
   RETURN Self

METHOD jm1() CLASS ContextConfigurationDomDocumentMapping
   ContextConfigurationDomDocumentMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS ContextConfigurationDomDocumentMapping
   RETURN " DomDocumentMappingInterface " + ::JObject:jifaces()

    
METHOD jm2(l_contextConfigurationInterface) CLASS ContextConfigurationDomDocumentMapping
   ::JObject:jinit_JObject_0()
   ::initFields_ContextConfigurationD_41841bed69()
        Self:f_contextConfigurationInterface := l_contextConfigurationInterface
   RETURN Self

    
METHOD toXmlDoc_0() CLASS ContextConfigurationDomDocumentMapping
   LOCAL l_document, l_node
        l_document := DomDocumentHelper_jcls():create_0()
        l_node := ContextConfigurationView():jinit_ContextConfigurationView_1( Self:f_contextConfigurationInterface ):toXmlNode_1( l_document )
        l_document:appendChild_1( l_node )
        RETURN l_document

    
METHOD toDomDocumentString_0() CLASS ContextConfigurationDomDocumentMapping
        RETURN XmlDocumentHelper_jcls():toString_1( ::toXmlDoc_0() )



