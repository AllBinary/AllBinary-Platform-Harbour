// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FileListFetcher INHERIT JObject
   VAR f_subDirectory
   METHOD initFields_FileListFetcher()
   METHOD jinit_FileListFetcher_0()
   METHOD getFiles_1(l_path)
   METHOD getFiles_2_String_StringA(l_path, l_includeExtensions)
   METHOD getFiles_2_String_String(l_path, l_includeExtension)
   METHOD getFiles_3(l_path, l_pathIncludes, l_includeExtension)
   METHOD getTrackedFiles_2_String_StringA(l_path, l_includeExtensions)
   METHOD getTrackedFiles_2_String_String(l_path, l_includeExtension)
   METHOD getDirectories_1(l_path)
   METHOD getFiles_2(a1, a2)
   METHOD getTrackedFiles_2(a1, a2)
ENDCLASS

CREATE CLASS FileListFetcher_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileListFetcher_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileListFetcher_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileListFetcher_jstatics
    ::f_instance := FileListFetcher():jinit_FileListFetcher_0()
   RETURN Self

METHOD initFields_FileListFetcher() CLASS FileListFetcher
   FileListFetcher_jcls()
    ::f_subDirectory := SubDirectory_jcls():getInstance_0()
   RETURN Self

METHOD jinit_FileListFetcher_0() CLASS FileListFetcher
   ::JObject:jinit_JObject_0()
   ::initFields_FileListFetcher()
   RETURN Self

    
METHOD getInstance_0() CLASS FileListFetcher_jstatics
        RETURN FileListFetcher_jcls():f_instance

    
METHOD getFiles_1(l_path) CLASS FileListFetcher
   LOCAL l_files, jvrv, jvx := "", jvcN68936, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_files := Self:f_subDirectory:search_1( AbFile_jcls():createAbFile_1( l_path ) )
            jvrv := l_files
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68936
            IF ValType( jvcN68936 ) != "C"
                jvcN68936 := JR_Caught( jvcN68936 )
                IF JR_InstanceOf( jvcN68936, "Exception" )
                l_e := jvcN68936
            l_e:printStackTrace_0()
            System_jcls():f_out:println_1( ( ( ( e"Error: " + JR_Str( l_e ) ) + e"\nMsg: " ) + l_e:getMessage_0() ) )
                ELSE
                    Break( jvcN68936 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN NIL

    
METHOD getFiles_2_String_StringA(l_path, l_includeExtensions) CLASS FileListFetcher
   LOCAL l_includeExtensionBasicArrayList, l_size, l_index, jvforN69329, l_visitorFileFilter, l_files, jvrv, jvx := "", jvcN69229, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_includeExtensionBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_size := Len( l_includeExtensions )
            l_index := 0
            jvforN69329 := .T.
            DO WHILE IIF( jvforN69329, ( jvforN69329 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_includeExtensionBasicArrayList:add_1( l_includeExtensions[ l_index + 1 ] )
            ENDDO
            l_visitorFileFilter := VisitorFileFilter():jinit_VisitorFileFilter_1( DirectoryOrIncludeFileExtensionB_b9132963b0():jinit_DirectoryOrIncludeFileExte_806f471bdd( l_includeExtensionBasicArrayList ) )
            l_files := Self:f_subDirectory:search_2( l_visitorFileFilter, AbFile_jcls():createAbFile_1( l_path ) )
            jvrv := l_files
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69229
            IF ValType( jvcN69229 ) != "C"
                jvcN69229 := JR_Caught( jvcN69229 )
                IF JR_InstanceOf( jvcN69229, "Exception" )
                l_e := jvcN69229
            l_e:printStackTrace_0()
            System_jcls():f_out:println_1( ( ( ( e"Error: " + JR_Str( l_e ) ) + e"\nMsg: " ) + l_e:getMessage_0() ) )
                ELSE
                    Break( jvcN69229 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN NIL

    
METHOD getFiles_2_String_String(l_path, l_includeExtension) CLASS FileListFetcher
   LOCAL l_includeExtensionBasicArrayList, l_visitorFileFilter, l_files, jvrv, jvx := "", jvcN69847, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_includeExtensionBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_includeExtensionBasicArrayList:add_1( l_includeExtension )
            l_visitorFileFilter := VisitorFileFilter():jinit_VisitorFileFilter_1( DirectoryOrIncludeFileExtensionB_b9132963b0():jinit_DirectoryOrIncludeFileExte_806f471bdd( l_includeExtensionBasicArrayList ) )
            l_files := Self:f_subDirectory:search_2( l_visitorFileFilter, AbFile_jcls():createAbFile_1( l_path ) )
            jvrv := l_files
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69847
            IF ValType( jvcN69847 ) != "C"
                jvcN69847 := JR_Caught( jvcN69847 )
                IF JR_InstanceOf( jvcN69847, "Exception" )
                l_e := jvcN69847
            l_e:printStackTrace_0()
            System_jcls():f_out:println_1( ( ( ( e"Error: " + JR_Str( l_e ) ) + e"\nMsg: " ) + l_e:getMessage_0() ) )
                ELSE
                    Break( jvcN69847 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN NIL

    
METHOD getFiles_3(l_path, l_pathIncludes, l_includeExtension) CLASS FileListFetcher
   LOCAL l_includeExtensionBasicArrayList, l_visitorFileFilter, l_files, jvrv, jvx := "", jvcN70328, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_includeExtensionBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_includeExtensionBasicArrayList:add_1( l_includeExtension )
            l_visitorFileFilter := VisitorFileFilter():jinit_VisitorFileFilter_1( DirectoryOrIncludeFileExtensionB_b9132963b0():jinit_DirectoryOrIncludeFileExte_806f471bde( l_includeExtensionBasicArrayList, l_pathIncludes ) )
            l_files := Self:f_subDirectory:search_2( l_visitorFileFilter, AbFile_jcls():createAbFile_1( l_path ) )
            jvrv := l_files
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70328
            IF ValType( jvcN70328 ) != "C"
                jvcN70328 := JR_Caught( jvcN70328 )
                IF JR_InstanceOf( jvcN70328, "Exception" )
                l_e := jvcN70328
            l_e:printStackTrace_0()
            System_jcls():f_out:println_1( ( ( ( e"Error: " + JR_Str( l_e ) ) + e"\nMsg: " ) + l_e:getMessage_0() ) )
                ELSE
                    Break( jvcN70328 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN NIL

    
METHOD getTrackedFiles_2_String_StringA(l_path, l_includeExtensions) CLASS FileListFetcher
   LOCAL l_includeExtensionBasicArrayList, l_size, l_index, jvforN70941, l_visitorFileFilter, l_files, jvrv, jvx := "", jvcN70841, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_includeExtensionBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_size := Len( l_includeExtensions )
            l_index := 0
            jvforN70941 := .T.
            DO WHILE IIF( jvforN70941, ( jvforN70941 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_includeExtensionBasicArrayList:add_1( l_includeExtensions[ l_index + 1 ] )
            ENDDO
            l_visitorFileFilter := VisitorFileFilter():jinit_VisitorFileFilter_1( DirectoryOrIncludeFileExtensionA_4f1e99bee3():jinit_DirectoryOrIncludeFileExte_6d2c015890( l_includeExtensionBasicArrayList ) )
            l_files := Self:f_subDirectory:search_2( l_visitorFileFilter, AbFile_jcls():createAbFile_1( l_path ) )
            jvrv := l_files
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70841
            IF ValType( jvcN70841 ) != "C"
                jvcN70841 := JR_Caught( jvcN70841 )
                IF JR_InstanceOf( jvcN70841, "Exception" )
                l_e := jvcN70841
            l_e:printStackTrace_0()
            System_jcls():f_out:println_1( ( ( ( e"Error: " + JR_Str( l_e ) ) + e"\nMsg: " ) + l_e:getMessage_0() ) )
                ELSE
                    Break( jvcN70841 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN NIL

    
METHOD getTrackedFiles_2_String_String(l_path, l_includeExtension) CLASS FileListFetcher
   LOCAL l_includeExtensionBasicArrayList, l_visitorFileFilter, l_files, jvrv, jvx := "", jvcN71459, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_includeExtensionBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_includeExtensionBasicArrayList:add_1( l_includeExtension )
            l_visitorFileFilter := VisitorFileFilter():jinit_VisitorFileFilter_1( DirectoryOrIncludeFileExtensionA_4f1e99bee3():jinit_DirectoryOrIncludeFileExte_6d2c015890( l_includeExtensionBasicArrayList ) )
            l_files := Self:f_subDirectory:search_2( l_visitorFileFilter, AbFile_jcls():createAbFile_1( l_path ) )
            jvrv := l_files
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71459
            IF ValType( jvcN71459 ) != "C"
                jvcN71459 := JR_Caught( jvcN71459 )
                IF JR_InstanceOf( jvcN71459, "Exception" )
                l_e := jvcN71459
            l_e:printStackTrace_0()
            System_jcls():f_out:println_1( ( ( ( e"Error: " + JR_Str( l_e ) ) + e"\nMsg: " ) + l_e:getMessage_0() ) )
                ELSE
                    Break( jvcN71459 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN NIL

    
METHOD getDirectories_1(l_path) CLASS FileListFetcher
   LOCAL l_visitorFileFilter, l_files, jvrv, jvx := "", jvcN71940, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_visitorFileFilter := VisitorFileFilter():jinit_VisitorFileFilter_1( DirectoryBooleanFileVisitor():jinit_DirectoryBooleanFileVisitor_0() )
            l_files := Self:f_subDirectory:search_2( l_visitorFileFilter, AbFile_jcls():createAbFile_1( l_path ) )
            jvrv := l_files
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71940
            IF ValType( jvcN71940 ) != "C"
                jvcN71940 := JR_Caught( jvcN71940 )
                IF JR_InstanceOf( jvcN71940, "Exception" )
                l_e := jvcN71940
            l_e:printStackTrace_0()
            System_jcls():f_out:println_1( ( ( ( e"Error: " + JR_Str( l_e ) ) + e"\nMsg: " ) + l_e:getMessage_0() ) )
                ELSE
                    Break( jvcN71940 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN NIL


METHOD getFiles_2(a1, a2) CLASS FileListFetcher
    IF JR_IsStr(a1) .AND. JR_IsStr(a2)
        RETURN ::getFiles_2_String_String(a1, a2)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsArr(a2)
        RETURN ::getFiles_2_String_StringA(a1, a2)
    ENDIF
    RETURN ::getFiles_2_String_String(a1, a2)

METHOD getTrackedFiles_2(a1, a2) CLASS FileListFetcher
    IF JR_IsStr(a1) .AND. JR_IsStr(a2)
        RETURN ::getTrackedFiles_2_String_String(a1, a2)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsArr(a2)
        RETURN ::getTrackedFiles_2_String_StringA(a1, a2)
    ENDIF
    RETURN ::getTrackedFiles_2_String_String(a1, a2)


