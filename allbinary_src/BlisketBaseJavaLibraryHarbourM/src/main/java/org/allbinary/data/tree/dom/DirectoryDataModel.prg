// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS DirectoryDataModel INHERIT JObject
   VAR f_fileBasicArrayList
   VAR f_transformDocumentInterface
   VAR f_NO_TYPE INIT 0
   METHOD initFields_DirectoryDataModel()
   METHOD jifaces()
   METHOD jinit_DirectoryDataModel_1(l_file)
   METHOD getTypeId_0()
   METHOD getTransformInfoInterface_0()
   METHOD setTransformDocumentInterface_1(l_transformDocumentInterface)
   METHOD getTransformDocumentInterface_0()
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS DirectoryDataModel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DirectoryDataModel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectoryDataModel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectoryDataModel_jstatics
   RETURN Self

METHOD initFields_DirectoryDataModel() CLASS DirectoryDataModel
   DirectoryDataModel_jcls()
    ::f_NO_TYPE := 0
   RETURN Self

METHOD jifaces() CLASS DirectoryDataModel
   RETURN " DomNodeInterface TransformInterface " + ::JObject:jifaces()

    
METHOD jinit_DirectoryDataModel_1(l_file) CLASS DirectoryDataModel
   ::JObject:jinit_JObject_0()
   ::initFields_DirectoryDataModel()
        Self:f_fileBasicArrayList := JDirectory_jcls():getInstance_0():search_1( l_file )
        Self:f_transformDocumentInterface := TransformDocumentFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getTypeId_0() CLASS DirectoryDataModel
        RETURN Self:f_NO_TYPE

    
METHOD getTransformInfoInterface_0() CLASS DirectoryDataModel
        RETURN NIL

    
METHOD setTransformDocumentInterface_1(l_transformDocumentInterface) CLASS DirectoryDataModel
        Self:f_transformDocumentInterface := l_transformDocumentInterface
    RETURN NIL

    
METHOD getTransformDocumentInterface_0() CLASS DirectoryDataModel
        RETURN Self:f_transformDocumentInterface

    
METHOD toXmlNode_1(l_document) CLASS DirectoryDataModel
   LOCAL l_dirNode, l_size, l_nextFile, l_fileNode, l_index, jvforN69696
        l_dirNode := l_document:createElement_1( e"dir" )
        l_size := Self:f_fileBasicArrayList:size_0()
        l_nextFile := NIL
        l_fileNode := NIL
        l_index := 0
        jvforN69696 := .T.
        DO WHILE IIF( jvforN69696, ( jvforN69696 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextFile := Self:f_fileBasicArrayList:get_1( l_index )
            l_fileNode := FileDomDataModel():jinit_FileDomDataModel_1( l_nextFile ):toXmlNode_1( l_document )
            l_dirNode:appendChild_1( l_fileNode )
        ENDDO
        RETURN l_dirNode

    
METHOD toXmlDoc_0() CLASS DirectoryDataModel
        RETURN ::getTransformDocumentInterface_0():getDoc_0()

    
METHOD view_0() CLASS DirectoryDataModel
   LOCAL l_node
        l_node := ::toXmlNode_1( ::getTransformDocumentInterface_0():getDoc_0() )
        ::getTransformDocumentInterface_0():getBaseNode_0():appendChild_1( l_node )
        RETURN XmlDocumentHelper_jcls():toString_1( ::getTransformDocumentInterface_0():getDoc_0() )



