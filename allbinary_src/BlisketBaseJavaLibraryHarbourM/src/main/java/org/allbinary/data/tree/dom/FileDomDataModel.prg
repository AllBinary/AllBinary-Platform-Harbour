// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS FileDomDataModel INHERIT JObject
   VAR f_file
   METHOD initFields_FileDomDataModel()
   METHOD jifaces()
   METHOD jinit_FileDomDataModel_1(l_file)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS FileDomDataModel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FileDomDataModel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileDomDataModel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileDomDataModel_jstatics
   RETURN Self

METHOD initFields_FileDomDataModel() CLASS FileDomDataModel
   FileDomDataModel_jcls()
   RETURN Self

METHOD jifaces() CLASS FileDomDataModel
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_FileDomDataModel_1(l_file) CLASS FileDomDataModel
   ::JObject:jinit_JObject_0()
   ::initFields_FileDomDataModel()
        Self:f_file := l_file
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS FileDomDataModel
   LOCAL l_tableMappingInterface, l_hashMap
        l_tableMappingInterface := FileTableMapping():jinit_FileTableMapping_1( Self:f_file )
        l_hashMap := l_tableMappingInterface:toHashMap_0()
        RETURN ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, e"file", l_hashMap )



