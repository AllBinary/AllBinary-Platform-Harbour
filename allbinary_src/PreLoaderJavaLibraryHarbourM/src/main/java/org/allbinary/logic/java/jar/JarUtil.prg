// Generated Code Do Not Modify
// package org.allbinary.logic.java.jar
#include "hbclass.ch"

CREATE CLASS JarUtil INHERIT JObject
   VAR f_jarURL
   METHOD initFields_JarUtil()
   METHOD jinit_JarUtil_1(l_jarURL)
   METHOD show_0()
ENDCLASS

CREATE CLASS JarUtil_jstatics
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION JarUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JarUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JarUtil_jstatics
   RETURN Self

METHOD initFields_JarUtil() CLASS JarUtil
   JarUtil_jcls()
   RETURN Self

    
METHOD jinit_JarUtil_1(l_jarURL) CLASS JarUtil
   ::JObject:jinit_JObject_0()
   ::initFields_JarUtil()
        Self:f_jarURL := l_jarURL
   RETURN Self

    
METHOD show_0() CLASS JarUtil
   LOCAL l_cache, l_conn, l_jis, l_entry, l_offset, l_i, l_newcache, l_tmp, jvcN67116, l_ex
        l_cache := JR_NewArray( 1024, 0 )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_conn := Self:f_jarURL:openConnection_0()
            l_jis := JarInputStream():jinit_JarInputStream_1( l_conn:getInputStream_0() )
            DO WHILE .T.
                l_entry := l_jis:getNextJarEntry_0()
                IF ( l_entry != NIL )
                    IF ( ! l_entry:isDirectory_0() )
                        l_offset := 0
                        l_i := 0
                        DO WHILE ( ! JR_Eq( (( l_i := l_jis:read_3( l_cache, l_offset, JR_I32( Len( l_cache ) - l_offset ) ) )), JR_I32( - ( 1 ) ) ) )
                            l_offset := JR_I32( l_offset + l_i )
                            IF ( l_offset >= Len( l_cache ) )
                                l_newcache := JR_NewArray( JR_I32( Len( l_cache ) + 1024 ), 0 )
                                System_jcls():arraycopy_5( l_cache, 0, l_newcache, 0, Len( l_cache ) )
                                l_cache := l_newcache
                            ENDIF
                        ENDDO
                        l_tmp := JR_NewArray( l_offset, 0 )
                        System_jcls():arraycopy_5( l_cache, 0, l_tmp, 0, l_offset )
                        System_jcls():f_out:println_1( l_entry:getName_0() )
                    ENDIF
                ELSE
                    EXIT
                ENDIF
            ENDDO
        RECOVER USING jvcN67116
            IF ValType( jvcN67116 ) != "C"
                jvcN67116 := JR_Caught( jvcN67116 )
                IF JR_InstanceOf( jvcN67116, "IOException" )
                l_ex := jvcN67116
            System_jcls():f_err:println_1( l_ex )
            l_ex:printStackTrace_0()
                ELSE
                    Break( jvcN67116 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD main_1(l_args) CLASS JarUtil_jstatics
        JarUtil():jinit_JarUtil_1( URL():jinit_URL_1( e"file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar" ) ):show_0()
    RETURN NIL



