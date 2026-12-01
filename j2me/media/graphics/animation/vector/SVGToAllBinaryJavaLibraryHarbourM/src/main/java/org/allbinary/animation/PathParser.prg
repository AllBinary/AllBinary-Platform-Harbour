// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS PathParser INHERIT JObject
   METHOD initFields_PathParser()
   METHOD jinit_PathParser_0()
ENDCLASS

CREATE CLASS PathParser_jstatics
   METHOD jclinit()
   METHOD tokenize_1(l_d)
   METHOD parsePath_4(l_d, l_outX, l_outY, l_maxPoints)
   METHOD isCommand_1(l_tok)
ENDCLASS

FUNCTION PathParser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathParser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathParser_jstatics
   RETURN Self

METHOD initFields_PathParser() CLASS PathParser
   PathParser_jcls()
   RETURN Self

METHOD jinit_PathParser_0() CLASS PathParser
   ::JObject:jinit_JObject_0()
   ::initFields_PathParser()
   RETURN Self

    
METHOD tokenize_1(l_d) CLASS PathParser_jstatics
   LOCAL l_tokens, l_sb, l_i, jvforN67753, l_c, l_res
        l_tokens := BasicArrayListD():jinit_BasicArrayListD_0()
        l_sb := StringBuffer():jinit_StringBuffer_0()
        l_i := 0
        jvforN67753 := .T.
        DO WHILE IIF( jvforN67753, ( jvforN67753 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_d:length_0() ) )
            l_c := l_d:charAt_1( l_i )
            IF ( ( ( ( ( l_c == 32 ) .OR. ( l_c == 44 ) ) .OR. ( l_c == 9 ) ) .OR. ( l_c == 10 ) ) .OR. ( l_c == 13 ) )
                IF ( l_sb:length_0() > 0 )
                    l_tokens:add_1( l_sb:toString_0() )
                    l_sb:setLength_1( 0 )
                ENDIF
            ELSEIF ( ( ( ( ( ( ( ( ( ( l_c == 77 ) .OR. ( l_c == 109 ) ) .OR. ( l_c == 76 ) ) .OR. ( l_c == 108 ) ) .OR. ( l_c == 86 ) ) .OR. ( l_c == 118 ) ) .OR. ( l_c == 67 ) ) .OR. ( l_c == 99 ) ) .OR. ( l_c == 90 ) ) .OR. ( l_c == 122 ) )
                IF ( l_sb:length_0() > 0 )
                    l_tokens:add_1( l_sb:toString_0() )
                    l_sb:setLength_1( 0 )
                ENDIF
                l_tokens:add_1( String:valueOf_1( JR_CharString( l_c ) ) )
            ELSE
                l_sb:append_1( JR_CharString( l_c ) )
            ENDIF
        ENDDO
        IF ( l_sb:length_0() > 0 )
            l_tokens:add_1( l_sb:toString_0() )
        ENDIF
        l_res := JR_NewArray( l_tokens:size_0(), NIL )
        l_tokens:toArrayType_1( l_res )
        RETURN l_res

    
METHOD parsePath_4(l_d, l_outX, l_outY, l_maxPoints) CLASS PathParser_jstatics
   LOCAL l_tokens, l_count, l_fixedPoint, l_curX, l_curY, l_startX, l_startY, l_idx, l_tok, l_cmd, l_x, l_y, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3
        l_tokens := PathParser_jcls():tokenize_1( l_d )
        l_count := { 0 }
        l_fixedPoint := FixedPoint_jcls():getInstance_0()
        l_curX := 0
        l_curY := 0
        l_startX := 0
        l_startY := 0
        l_idx := 0
        DO WHILE ( l_idx < Len( l_tokens ) )
            l_tok := l_tokens[ ( l_idx++ ) + 1 ]
            l_cmd := l_tok:charAt_1( 0 )
            IF ( ( l_cmd == 77 ) .OR. ( l_cmd == 109 ) )
                l_x := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                l_y := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                IF ( l_cmd == 109 )
                    l_x := JR_I32( l_x + l_curX )
                    l_y := JR_I32( l_y + l_curY )
                ENDIF
                l_curX := l_x
                l_curY := l_y
                l_startX := l_x
                l_startY := l_y
                l_outX[ l_count[ 1 ] + 1 ] := l_curX
                l_outY[ l_count[ 1 ] + 1 ] := l_curY
                l_count[ 1 ]++
            ELSEIF ( ( l_cmd == 76 ) .OR. ( l_cmd == 108 ) )
                l_x := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                l_y := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                IF ( l_cmd == 108 )
                    l_x := JR_I32( l_x + l_curX )
                    l_y := JR_I32( l_y + l_curY )
                ENDIF
                l_curX := l_x
                l_curY := l_y
                l_outX[ l_count[ 1 ] + 1 ] := l_curX
                l_outY[ l_count[ 1 ] + 1 ] := l_curY
                l_count[ 1 ]++
            ELSEIF ( ( l_cmd == 86 ) .OR. ( l_cmd == 118 ) )
                l_y := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                IF ( l_cmd == 118 )
                    l_y := JR_I32( l_y + l_curY )
                ENDIF
                l_curY := l_y
                l_outX[ l_count[ 1 ] + 1 ] := l_curX
                l_outY[ l_count[ 1 ] + 1 ] := l_curY
                l_count[ 1 ]++
            ELSEIF ( ( l_cmd == 67 ) .OR. ( l_cmd == 99 ) )
                l_x1 := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                l_y1 := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                l_x2 := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                l_y2 := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                l_x3 := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                l_y3 := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                IF ( l_cmd == 99 )
                    l_x1 := JR_I32( l_x1 + l_curX )
                    l_y1 := JR_I32( l_y1 + l_curY )
                    l_x2 := JR_I32( l_x2 + l_curX )
                    l_y2 := JR_I32( l_y2 + l_curY )
                    l_x3 := JR_I32( l_x3 + l_curX )
                    l_y3 := JR_I32( l_y3 + l_curY )
                ENDIF
                PGUtil_jcls():getInstance_0():flattenCubicBezier_12( l_curX, l_curY, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3, l_outX, l_outY, l_count, l_maxPoints )
                l_curX := l_x3
                l_curY := l_y3
            ELSEIF ( ( l_cmd == 90 ) .OR. ( l_cmd == 122 ) )
                l_curX := l_startX
                l_curY := l_startY
                l_outX[ l_count[ 1 ] + 1 ] := l_curX
                l_outY[ l_count[ 1 ] + 1 ] := l_curY
                l_count[ 1 ]++
            ENDIF
            DO WHILE ( ( l_idx < Len( l_tokens ) ) .AND. ( ! PathParser_jcls():isCommand_1( l_tokens[ l_idx + 1 ] ) ) )
                IF ( ( ( ( l_cmd == 77 ) .OR. ( l_cmd == 109 ) ) .OR. ( l_cmd == 76 ) ) .OR. ( l_cmd == 108 ) )
                    l_x := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                    l_y := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                    IF ( ( l_cmd == 109 ) .OR. ( l_cmd == 108 ) )
                        l_x := JR_I32( l_x + l_curX )
                        l_y := JR_I32( l_y + l_curY )
                    ENDIF
                    l_curX := l_x
                    l_curY := l_y
                    l_outX[ l_count[ 1 ] + 1 ] := l_curX
                    l_outY[ l_count[ 1 ] + 1 ] := l_curY
                    l_count[ 1 ]++
                ELSEIF ( ( l_cmd == 86 ) .OR. ( l_cmd == 118 ) )
                    l_y := l_fixedPoint:toFixed_1( Double_jcls():parseDouble_1( l_tokens[ ( l_idx++ ) + 1 ] ) )
                    IF ( l_cmd == 118 )
                        l_y := JR_I32( l_y + l_curY )
                    ENDIF
                    l_curY := l_y
                    l_outX[ l_count[ 1 ] + 1 ] := l_curX
                    l_outY[ l_count[ 1 ] + 1 ] := l_curY
                    l_count[ 1 ]++
                ENDIF
            ENDDO
        ENDDO
        RETURN l_count[ 1 ]

    
METHOD isCommand_1(l_tok) CLASS PathParser_jstatics
   LOCAL l_c
        l_c := l_tok:charAt_1( 0 )
        RETURN ( e"MmLlVvCcZz":indexOf_1( JR_CharString( l_c ) ) >= 0 )



