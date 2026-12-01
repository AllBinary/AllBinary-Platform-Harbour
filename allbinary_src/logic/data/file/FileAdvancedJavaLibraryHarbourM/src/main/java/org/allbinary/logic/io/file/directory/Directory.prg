// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.directory
#include "hbclass.ch"

CREATE CLASS JDirectory INHERIT JObject
   METHOD initFields_JDirectory()
   METHOD jinit_JDirectory_0()
   METHOD create_1_AbPath(l_directoryAbPath)
   METHOD remove_1_AbPath(l_existingDirectoryAbPath)
   METHOD create_1_String(l_directory)
   METHOD remove_1_String(l_existingDirectory)
   METHOD search_2_FileFilter_AbFile(l_fileFilter, l_file)
   METHOD search_3_FileFilter_AbFile_boolean(l_fileFilter, l_file, l_isRecursiveSearch)
   METHOD search_1(l_file)
   METHOD search_2_AbFile_boolean(l_file, l_isRecursiveSearch)
   METHOD search_2_String_AbFile(l_searchValue, l_file)
   METHOD search_3_String_AbFile_boolean(l_searchValue, l_file, l_isRecursiveSearch)
   METHOD search_2_int_AbFile(l_level, l_file)
   METHOD search_3_int_AbFile_boolean(l_level, l_file, l_isRecursiveSearch)
   METHOD create_1(a1)
   METHOD remove_1(a1)
   METHOD search_2(a1, a2)
   METHOD search_3(a1, a2, a3)
ENDCLASS

CREATE CLASS JDirectory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION JDirectory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JDirectory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JDirectory_jstatics
    ::f_instance := JDirectory():jinit_JDirectory_0()
   RETURN Self

METHOD initFields_JDirectory() CLASS JDirectory
   JDirectory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS JDirectory_jstatics
        RETURN JDirectory_jcls():f_instance

    
METHOD jinit_JDirectory_0() CLASS JDirectory
   ::JObject:jinit_JObject_0()
   ::initFields_JDirectory()
   RETURN Self

    
METHOD create_1_AbPath(l_directoryAbPath) CLASS JDirectory
        RETURN ::create_1( l_directoryAbPath:toFileSystemString_0() )

    
METHOD remove_1_AbPath(l_existingDirectoryAbPath) CLASS JDirectory
        ::remove_1( l_existingDirectoryAbPath:toFileSystemString_0() )
    RETURN NIL

    
METHOD create_1_String(l_directory) CLASS JDirectory
   LOCAL l_directoryFile, jvrv, jvx := "", jvcN68656, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_directoryFile := FileFactory_jcls():getInstance_0():getInstance_1( l_directory )
            IF ( ! l_directoryFile:isDirectory_0() )
                PreLogUtil_jcls():put_3( ( e"Creating Directories: " + l_directory ), Self, e"create" )
                IF ( ! l_directoryFile:mkdirs_0() )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68656
            IF ValType( jvcN68656 ) != "C"
                jvcN68656 := JR_Caught( jvcN68656 )
                IF JR_InstanceOf( jvcN68656, "Exception" )
                l_e := jvcN68656
            PreLogUtil_jcls():putOE_4( ( e"Error Creating Directories: " + l_directory ), Self, e"create", l_e )
            RETURN .F.
                ELSE
                    Break( jvcN68656 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD remove_1_String(l_existingDirectory) CLASS JDirectory
   LOCAL l_existingDirectoryFile
        l_existingDirectoryFile := FileFactory_jcls():getInstance_0():getInstance_1( l_existingDirectory )
        IF l_existingDirectoryFile:isDirectory_0()
            IF ( Len( l_existingDirectoryFile:list_0() ) > 0 )
                Break( JR_Throwable( Exception():jinit_Exception_1( ( ( e"Did not remove category: " + l_existingDirectory ) + e" because files exist" ) ) ) )
            ELSEIF l_existingDirectoryFile:delete_0()
                PreLogUtil_jcls():put_3( ( e"Successfully Removed: " + l_existingDirectory ), e"Directory", e"remove" )
            ENDIF
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Category Directory Is Missing:" + l_existingDirectory ) ) ) )
        ENDIF
    RETURN NIL

    
METHOD search_2_FileFilter_AbFile(l_fileFilter, l_file) CLASS JDirectory
        RETURN ::search_3( l_fileFilter, l_file, .F. )

    
METHOD search_3_FileFilter_AbFile_boolean(l_fileFilter, l_file, l_isRecursiveSearch) CLASS JDirectory
   LOCAL l_fileList, l_recursiveFileList, l_fileArray, l_files, l_size, l_index, jvforN69883
        l_fileList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_recursiveFileList := NIL
        IF l_file:isDirectory_0()
            l_fileArray := l_file:listFilesFileFilter_1( l_fileFilter )
            IF ( l_fileArray == NIL )
                RETURN l_fileList
            ENDIF
            l_files := FileWrapperUtil_jcls():wrapFiles_1( l_fileArray )
            IF ( l_files == NIL )
                RETURN l_fileList
            ENDIF
            l_size := Len( l_files )
            l_index := 0
            jvforN69883 := .T.
            DO WHILE IIF( jvforN69883, ( jvforN69883 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_fileList:add_1( l_files[ l_index + 1 ] )
                IF l_isRecursiveSearch
                    l_recursiveFileList := ::search_3( l_fileFilter, l_files[ l_index + 1 ], l_isRecursiveSearch )
                    l_fileList:addAllList_1( l_recursiveFileList )
                ENDIF
            ENDDO
        ENDIF
        RETURN l_fileList

    
METHOD search_1(l_file) CLASS JDirectory
        RETURN ::search_2( l_file, .F. )

    
METHOD search_2_AbFile_boolean(l_file, l_isRecursiveSearch) CLASS JDirectory
   LOCAL l_fileList, l_recursiveFileList, l_fileArray, l_files, l_index, jvforN70622
        l_fileList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_recursiveFileList := NIL
        IF l_file:isDirectory_0()
            l_fileArray := l_file:listFiles_0()
            IF ( l_fileArray == NIL )
                RETURN l_fileList
            ENDIF
            l_files := FileWrapperUtil_jcls():wrapFiles_1( l_fileArray )
            IF ( l_files == NIL )
                RETURN l_fileList
            ENDIF
            l_index := 0
            jvforN70622 := .T.
            DO WHILE IIF( jvforN70622, ( jvforN70622 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_files ) ) )
                l_fileList:add_1( l_files[ l_index + 1 ] )
                IF l_isRecursiveSearch
                    l_recursiveFileList := ::search_2( l_files[ l_index + 1 ], l_isRecursiveSearch )
                    l_fileList:addAllList_1( l_recursiveFileList )
                ENDIF
            ENDDO
        ENDIF
        RETURN l_fileList

    
METHOD search_2_String_AbFile(l_searchValue, l_file) CLASS JDirectory
        RETURN ::search_3( l_searchValue, l_file, .F. )

    
METHOD search_3_String_AbFile_boolean(l_searchValue, l_file, l_isRecursiveSearch) CLASS JDirectory
   LOCAL l_fileList, l_recursiveFileList, l_fileArray, l_files, l_index, jvforN71369
        l_fileList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_recursiveFileList := NIL
        IF l_file:isDirectory_0()
            l_fileArray := l_file:listFiles_0()
            IF ( l_fileArray == NIL )
                RETURN l_fileList
            ENDIF
            l_files := FileWrapperUtil_jcls():wrapFiles_1( l_fileArray )
            IF ( l_files == NIL )
                RETURN l_fileList
            ENDIF
            l_index := 0
            jvforN71369 := .T.
            DO WHILE IIF( jvforN71369, ( jvforN71369 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_files ) ) )
                IF ( l_files[ l_index + 1 ]:getPath_0():indexOf_1( l_searchValue ) >= 0 )
                    l_fileList:add_1( l_files[ l_index + 1 ] )
                ENDIF
                IF l_isRecursiveSearch
                    l_recursiveFileList := ::search_3( l_searchValue, l_files[ l_index + 1 ], l_isRecursiveSearch )
                    l_fileList:addAllList_1( l_recursiveFileList )
                ENDIF
            ENDDO
        ENDIF
        RETURN l_fileList

    
METHOD search_2_int_AbFile(l_level, l_file) CLASS JDirectory
        RETURN ::search_3( l_level, l_file, .F. )

    
METHOD search_3_int_AbFile_boolean(l_level, l_file, l_isRecursiveSearch) CLASS JDirectory
   LOCAL l_fileList, l_recursiveFileList, l_fileArray, l_files, l_index, jvforN72211
        l_fileList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_recursiveFileList := NIL
        IF l_file:isDirectory_0()
            l_fileArray := l_file:listFiles_0()
            IF ( l_fileArray == NIL )
                RETURN l_fileList
            ENDIF
            l_files := FileWrapperUtil_jcls():wrapFiles_1( l_fileArray )
            IF ( l_files == NIL )
                RETURN l_fileList
            ENDIF
            l_index := 0
            jvforN72211 := .T.
            DO WHILE IIF( jvforN72211, ( jvforN72211 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_files ) ) )
                l_fileList:add_1( l_files[ l_index + 1 ] )
                IF ( l_level <= 0 )
                    RETURN l_fileList
                ENDIF
                l_recursiveFileList := ::search_3( JR_I32( l_level - 1 ), l_files[ l_index + 1 ], l_isRecursiveSearch )
                l_fileList:addAllList_1( l_recursiveFileList )
            ENDDO
        ENDIF
        RETURN l_fileList


METHOD create_1(a1) CLASS JDirectory
    IF JR_IsStr(a1)
        RETURN ::create_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "AbPath")
        RETURN ::create_1_AbPath(a1)
    ENDIF
    RETURN ::create_1_String(a1)

METHOD remove_1(a1) CLASS JDirectory
    IF JR_IsStr(a1)
        RETURN ::remove_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "AbPath")
        RETURN ::remove_1_AbPath(a1)
    ENDIF
    RETURN ::remove_1_String(a1)

METHOD search_2(a1, a2) CLASS JDirectory
    IF JR_IsInt(a1) .AND. JR_IsA(a2, "AbFile")
        RETURN ::search_2_int_AbFile(a1, a2)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsA(a2, "AbFile")
        RETURN ::search_2_String_AbFile(a1, a2)
    ENDIF
    IF JR_IsA(a1, "AbFile") .AND. JR_IsBool(a2)
        RETURN ::search_2_AbFile_boolean(a1, a2)
    ENDIF
    IF JR_IsA(a1, "FileFilter") .AND. JR_IsA(a2, "AbFile")
        RETURN ::search_2_FileFilter_AbFile(a1, a2)
    ENDIF
    RETURN ::search_2_int_AbFile(a1, a2)

METHOD search_3(a1, a2, a3) CLASS JDirectory
    IF JR_IsInt(a1) .AND. JR_IsA(a2, "AbFile") .AND. JR_IsBool(a3)
        RETURN ::search_3_int_AbFile_boolean(a1, a2, a3)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsA(a2, "AbFile") .AND. JR_IsBool(a3)
        RETURN ::search_3_String_AbFile_boolean(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "FileFilter") .AND. JR_IsA(a2, "AbFile") .AND. JR_IsBool(a3)
        RETURN ::search_3_FileFilter_AbFile_boolean(a1, a2, a3)
    ENDIF
    RETURN ::search_3_int_AbFile_boolean(a1, a2, a3)


