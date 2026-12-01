// Generated Code Do Not Modify
// package org.allbinary.business.installer
#include "hbclass.ch"

CREATE CLASS InitializeCloud INHERIT JObject
   VAR f_logUtil
   METHOD initFields_InitializeCloud()
   METHOD jinit_InitializeCloud_0()
   METHOD initialize_5(l_cloud, l_overwriteNewer, l_overwriteAll, l_current, l_total)
ENDCLASS

CREATE CLASS InitializeCloud_jstatics
   VAR f_CLOUD INIT e"cloud/"
   VAR f_CLOUD_UPDATE INIT e"cloudupdate/"
   METHOD jclinit()
ENDCLASS

FUNCTION InitializeCloud_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitializeCloud_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitializeCloud_jstatics
   RETURN Self

METHOD initFields_InitializeCloud() CLASS InitializeCloud
   InitializeCloud_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InitializeCloud_0() CLASS InitializeCloud
   ::JObject:jinit_JObject_0()
   ::initFields_InitializeCloud()
   RETURN Self

    
METHOD initialize_5(l_cloud, l_overwriteNewer, l_overwriteAll, l_current, l_total) CLASS InitializeCloud
   LOCAL l_stringBuffer, l_path, l_realPath, l_file, l_fileBasicArrayList, l_size, l_portion, l_start, l_end, l_nextFile, l_index, jvforN71555, jvrv, jvx := "", jvcN70318, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF AbIOSystem_jcls():getInstance_0():isType_1( e"com.vobject.appengine.java.io" )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
                l_stringBuffer:append_1( l_cloud )
                l_stringBuffer:append_1( PATH_GLOBALS_jcls():getInstance_0():f_DATA_PATH )
                l_path := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
                l_realPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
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
                jvforN71555 := .T.
                DO WHILE IIF( jvforN71555, ( jvforN71555 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_end ) )
                    l_nextFile := l_fileBasicArrayList:get_1( l_index )
                    IF l_nextFile:isDirectory_0()
                    ELSE
                        FileUtil_jcls():getInstance_0():copyToCloud_6( l_nextFile, l_path, l_realPath, l_cloud, l_overwriteNewer, l_overwriteAll )
                    ENDIF
                ENDDO
                Self:f_logUtil:putF_3( e"Copied Files To Cloud", Self, e"initialize()" )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70318
            IF ValType( jvcN70318 ) != "C"
                jvcN70318 := JR_Caught( jvcN70318 )
                IF JR_InstanceOf( jvcN70318, "Exception" )
                l_e := jvcN70318
            Self:f_logUtil:put_4( e"Unable to copy installer files into cloud", Self, e"initialize()", l_e )
            RETURN .F.
                ELSE
                    Break( jvcN70318 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



