// Generated Code Do Not Modify
// package org.allbinary.business.installer
#include "hbclass.ch"

CREATE CLASS DeleteCloud INHERIT JObject
   VAR f_logUtil
   METHOD initFields_DeleteCloud()
   METHOD jinit_DeleteCloud_0()
   METHOD delete_3(l_prePath, l_current, l_total)
ENDCLASS

CREATE CLASS DeleteCloud_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DeleteCloud_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DeleteCloud_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DeleteCloud_jstatics
   RETURN Self

METHOD initFields_DeleteCloud() CLASS DeleteCloud
   DeleteCloud_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_DeleteCloud_0() CLASS DeleteCloud
   ::JObject:jinit_JObject_0()
   ::initFields_DeleteCloud()
   RETURN Self

    
METHOD delete_3(l_prePath, l_current, l_total) CLASS DeleteCloud
   LOCAL l_stringBuffer, l_path, l_file, l_fileBasicArrayList, l_size, l_portion, l_start, l_end, l_nextFile, l_index, jvforN70290, jvcN70354, l_e, jvrv, jvx := "", jvcN69304
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF AbIOSystem_jcls():getInstance_0():isType_1( e"com.vobject.appengine.java.io" )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
                l_stringBuffer:append_1( l_prePath )
                l_path := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
                l_file := AbFile_jcls():createAbFileFromAbPath_1( l_path )
                l_fileBasicArrayList := JDirectory_jcls():getInstance_0():search_2( l_file, .T. )
                l_size := l_fileBasicArrayList:size_0()
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( e"Searched: " )
                l_stringBuffer:append_1( l_path:toFileSystemString_0() )
                l_stringBuffer:append_1( e" BasicArrayList: " )
                l_stringBuffer:appendint_1( l_size )
                l_portion := JR_I32( JR_IDiv( l_size, l_total ) + 1 )
                l_start := JR_I32( l_portion * l_current )
                l_end := JR_I32( l_start + l_portion )
                IF ( l_end > l_size )
                    l_end := l_size
                ENDIF
                l_stringBuffer:append_1( e" Section: " )
                l_stringBuffer:appendint_1( l_start )
                l_stringBuffer:append_1( e" - " )
                l_stringBuffer:appendint_1( l_end )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"initialize()" )
                l_nextFile := NIL
                l_index := l_start
                jvforN70290 := .T.
                DO WHILE IIF( jvforN70290, ( jvforN70290 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_end ) )
                    l_nextFile := l_fileBasicArrayList:get_1( l_index )
                    BEGIN SEQUENCE WITH {| e | Break( e ) }
                        IF ( l_nextFile:getPath_0():indexOf_1( FileUploadData_jcls():getInstance_0():f_FILE ) < 0 )
                            l_nextFile:delete_0()
                        ENDIF
                    RECOVER USING jvcN70354
                        IF ValType( jvcN70354 ) != "C"
                            jvcN70354 := JR_Caught( jvcN70354 )
                            IF JR_InstanceOf( jvcN70354, "Exception" )
                            l_e := jvcN70354
                            ELSE
                                Break( jvcN70354 )
                            ENDIF
                        ENDIF
                    END SEQUENCE
                ENDDO
                Self:f_logUtil:putF_3( e"Deleted Files From Cloud", Self, e"initialize()" )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69304
            IF ValType( jvcN69304 ) != "C"
                jvcN69304 := JR_Caught( jvcN69304 )
                IF JR_InstanceOf( jvcN69304, "Exception" )
                l_e := jvcN69304
            Self:f_logUtil:put_4( e"Unable to copy installer files into cloud", Self, e"initialize()", l_e )
            RETURN .F.
                ELSE
                    Break( jvcN69304 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



