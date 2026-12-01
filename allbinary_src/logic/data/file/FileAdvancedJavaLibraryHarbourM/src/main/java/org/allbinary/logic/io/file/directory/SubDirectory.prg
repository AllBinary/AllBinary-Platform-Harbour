// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.directory
#include "hbclass.ch"

CREATE CLASS SubDirectory INHERIT JObject
   VAR f_directory
   METHOD initFields_SubDirectory()
   METHOD jinit_SubDirectory_0()
   METHOD search_2_FileFilter_AbFile(l_fileFilter, l_file)
   METHOD search_1(l_file)
   METHOD search_2_String_AbFile(l_searchValue, l_file)
   METHOD search_2_int_AbFile(l_level, l_file)
   METHOD search_2(a1, a2)
ENDCLASS

CREATE CLASS SubDirectory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD toString_1(l_files)
ENDCLASS

FUNCTION SubDirectory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SubDirectory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SubDirectory_jstatics
    ::f_instance := SubDirectory():jinit_SubDirectory_0()
   RETURN Self

METHOD initFields_SubDirectory() CLASS SubDirectory
   SubDirectory_jcls()
    ::f_directory := JDirectory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS SubDirectory_jstatics
        RETURN SubDirectory_jcls():f_instance

    
METHOD jinit_SubDirectory_0() CLASS SubDirectory
   ::JObject:jinit_JObject_0()
   ::initFields_SubDirectory()
   RETURN Self

    
METHOD search_2_FileFilter_AbFile(l_fileFilter, l_file) CLASS SubDirectory
        RETURN Self:f_directory:search_3( l_fileFilter, l_file, .T. )

    
METHOD search_1(l_file) CLASS SubDirectory
        RETURN Self:f_directory:search_2( l_file, .T. )

    
METHOD search_2_String_AbFile(l_searchValue, l_file) CLASS SubDirectory
        RETURN Self:f_directory:search_3( l_searchValue, l_file, .T. )

    
METHOD search_2_int_AbFile(l_level, l_file) CLASS SubDirectory
        RETURN Self:f_directory:search_3( l_level, l_file, .T. )

    
METHOD toString_1(l_files) CLASS SubDirectory_jstatics
   LOCAL l_stringBuffer, l_NEW_LINE, l_size, l_index, jvforN68577, l_file
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_NEW_LINE := CommonSeps_jcls():getInstance_0():f_NEW_LINE
        l_size := l_files:size_0()
        l_index := 0
        jvforN68577 := .T.
        DO WHILE IIF( jvforN68577, ( jvforN68577 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_file := l_files:get_1( l_index )
            l_stringBuffer:append_1( l_file:getPath_0() )
            l_stringBuffer:append_1( l_NEW_LINE )
        ENDDO
        RETURN l_stringBuffer:toString_0()


METHOD search_2(a1, a2) CLASS SubDirectory
    IF JR_IsInt(a1) .AND. JR_IsA(a2, "AbFile")
        RETURN ::search_2_int_AbFile(a1, a2)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsA(a2, "AbFile")
        RETURN ::search_2_String_AbFile(a1, a2)
    ENDIF
    IF JR_IsA(a1, "FileFilter") .AND. JR_IsA(a2, "AbFile")
        RETURN ::search_2_FileFilter_AbFile(a1, a2)
    ENDIF
    RETURN ::search_2_int_AbFile(a1, a2)


