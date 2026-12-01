// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS FileTableMapping INHERIT JObject
   VAR f_file
   METHOD initFields_FileTableMapping()
   METHOD jifaces()
   METHOD jinit_FileTableMapping_1(l_file)
   METHOD getKey_0()
   METHOD toVector_0()
   METHOD toHashMap_0()
ENDCLASS

CREATE CLASS FileTableMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FileTableMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileTableMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileTableMapping_jstatics
   RETURN Self

METHOD initFields_FileTableMapping() CLASS FileTableMapping
   FileTableMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS FileTableMapping
   RETURN " TableMappingInterface " + ::JObject:jifaces()

    
METHOD jinit_FileTableMapping_1(l_file) CLASS FileTableMapping
   ::JObject:jinit_JObject_0()
   ::initFields_FileTableMapping()
        Self:f_file := l_file
   RETURN Self

    
METHOD getKey_0() CLASS FileTableMapping
        RETURN Self:f_file:getPath_0()

    
METHOD toVector_0() CLASS FileTableMapping
   LOCAL l_filePropertyVector
        l_filePropertyVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_filePropertyVector:add_1( Self:f_file:getAbsolutePath_0() )
        l_filePropertyVector:add_1( Self:f_file:getCanonicalPath_0() )
        l_filePropertyVector:add_1( Self:f_file:getName_0() )
        l_filePropertyVector:add_1( Self:f_file:getParent_0() )
        l_filePropertyVector:add_1( Self:f_file:getPath_0() )
        RETURN l_filePropertyVector

    
METHOD toHashMap_0() CLASS FileTableMapping
   LOCAL l_filePropertyHashMap, l_pathData, l_pathUtil, l_rootFileName, l_fileData
        l_filePropertyHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_pathData := AbPathData_jcls():getInstance_0()
        l_pathUtil := PathUtil_jcls():getInstance_0()
        l_rootFileName := l_pathData:getNameFromPath_1( l_pathUtil:getWithoutExtension_1( Self:f_file:getPath_0() ) )
        l_fileData := FileData_jcls():getInstance_0()
        l_filePropertyHashMap:put_2( l_fileData:f_ROOT_NAME, l_rootFileName )
        l_filePropertyHashMap:put_2( l_fileData:f_ISFILE, Boolean_jcls():valueOf_1( Self:f_file:isFile_0() ):toString_0() )
        l_filePropertyHashMap:put_2( l_fileData:f_ISDIRECTORY, Boolean_jcls():valueOf_1( Self:f_file:isDirectory_0() ):toString_0() )
        l_filePropertyHashMap:put_2( l_fileData:f_ISHIDDEN, Boolean_jcls():valueOf_1( Self:f_file:isHidden_0() ):toString_0() )
        l_filePropertyHashMap:put_2( l_fileData:f_ISABSOLUTE, Boolean_jcls():valueOf_1( Self:f_file:isAbsolute_0() ):toString_0() )
        l_filePropertyHashMap:put_2( l_fileData:f_ABSOLUTE_PATH, ::f_file:getAbsolutePath_0() )
        l_filePropertyHashMap:put_2( l_fileData:f_CANONICAL_PATH, ::f_file:getCanonicalPath_0() )
        l_filePropertyHashMap:put_2( l_fileData:f_NAME, ::f_file:getName_0() )
        l_filePropertyHashMap:put_2( l_fileData:f_PARENT, ::f_file:getParent_0() )
        l_filePropertyHashMap:put_2( l_fileData:f_PATH, ::f_file:getPath_0() )
        RETURN l_filePropertyHashMap



