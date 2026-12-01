// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FileWrapperUtil INHERIT JObject
   METHOD initFields_FileWrapperUtil()
   METHOD jinit_FileWrapperUtil_0()
ENDCLASS

CREATE CLASS FileWrapperUtil_jstatics
   METHOD jclinit()
   METHOD wrapFiles_1(l_files)
   METHOD wrapFile_1(l_file)
ENDCLASS

FUNCTION FileWrapperUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileWrapperUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileWrapperUtil_jstatics
   RETURN Self

METHOD initFields_FileWrapperUtil() CLASS FileWrapperUtil
   FileWrapperUtil_jcls()
   RETURN Self

METHOD jinit_FileWrapperUtil_0() CLASS FileWrapperUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FileWrapperUtil()
   RETURN Self

    
METHOD wrapFiles_1(l_files) CLASS FileWrapperUtil_jstatics
   LOCAL l_abFileArray, l_index, jvforN67323, jvrv, jvx := "", jvcN67241, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_abFileArray := JR_NewArray( Len( l_files ), NIL )
            l_index := JR_I32( Len( l_files ) - 1 )
            jvforN67323 := .T.
            DO WHILE IIF( jvforN67323, ( jvforN67323 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_abFileArray[ l_index + 1 ] := AbFile():jinit_AbFile_1( l_files[ l_index + 1 ] )
            ENDDO
            jvrv := l_abFileArray
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67241
            IF ValType( jvcN67241 ) != "C"
                jvcN67241 := JR_Caught( jvcN67241 )
                IF JR_InstanceOf( jvcN67241, "Exception" )
                l_e := jvcN67241
            PreLogUtil_jcls():putSE_4( e"Exception Wrapping Files", e"FileWrapperUtil", e"wrapFiles", l_e )
            RETURN JR_NewArray( 0, NIL )
                ELSE
                    Break( jvcN67241 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD wrapFile_1(l_file) CLASS FileWrapperUtil_jstatics
   LOCAL jvrv, jvx := "", jvcN67675, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AbFile():jinit_AbFile_1( l_file )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67675
            IF ValType( jvcN67675 ) != "C"
                jvcN67675 := JR_Caught( jvcN67675 )
                IF JR_InstanceOf( jvcN67675, "Exception" )
                l_e := jvcN67675
            PreLogUtil_jcls():putSE_4( e"Exception Wrapping File", e"FileWrapperUtil", e"wrapFile", l_e )
            RETURN AbFile_jcls():f_NULL_FILE
                ELSE
                    Break( jvcN67675 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



