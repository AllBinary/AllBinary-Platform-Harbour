// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money
#include "hbclass.ch"

CREATE CLASS Money INHERIT JObject
   VAR f_units
   VAR f_DEFAULT_CURRENCY
   METHOD initFields_Money()
   METHOD jinit_Money_1_Money(l_money)
   METHOD jinit_Money_0()
   METHOD jinit_Money_1_String(l_usDollarStr)
   METHOD jinit_Money_1_long(l_units)
   METHOD isValid_0()
   METHOD add_1_Money(l_moreMoney)
   METHOD add_1_String(l_usDollarStr)
   METHOD subtract_1(l_usDollarStr)
   METHOD multiply_1_Float(l_multiplier)
   METHOD multiply_1_int(l_multiplier)
   METHOD convertUnitsTo_1(l_currency)
   METHOD convertUsdToUnits_1(l_usDollarStr)
   METHOD getUnits_0()
   METHOD getUnitsLong_0()
   METHOD toString_0()
   METHOD add_1(a1)
   METHOD multiply_1(a1)
   METHOD jinit_Money_1(a1)
ENDCLASS

CREATE CLASS Money_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Money_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Money_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Money_jstatics
   RETURN Self

METHOD initFields_Money() CLASS Money
   Money_jcls()
    ::f_DEFAULT_CURRENCY := e"USD"
   RETURN Self

    
METHOD jinit_Money_1_Money(l_money) CLASS Money
   ::JObject:jinit_JObject_0()
   ::initFields_Money()
        Self:f_units := l_money:getUnits_0()
   RETURN Self

    
METHOD jinit_Money_0() CLASS Money
   ::JObject:jinit_JObject_0()
   ::initFields_Money()
        Self:f_units := 0
   RETURN Self

    
METHOD jinit_Money_1_String(l_usDollarStr) CLASS Money
   ::JObject:jinit_JObject_0()
   ::initFields_Money()
        IF ( ( l_usDollarStr != NIL ) .AND. StringValidationUtil_jcls():getInstance_0():isNumber_1( l_usDollarStr ) )
            Self:f_units := ::convertUsdToUnits_1( l_usDollarStr )
        ENDIF
   RETURN Self

    
METHOD jinit_Money_1_long(l_units) CLASS Money
   ::JObject:jinit_JObject_0()
   ::initFields_Money()
        Self:f_units := l_units
   RETURN Self

    
METHOD isValid_0() CLASS Money
        IF ( ( ( Self:f_units != NIL ) .AND. ( Self:f_units:longValue_0() > 0 ) ) .AND. ( Self:f_units:longValue_0() < Long_jcls():f_MAX_VALUE ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD add_1_Money(l_moreMoney) CLASS Money
        ::add_1( l_moreMoney:toString_0() )
    RETURN NIL

    
METHOD add_1_String(l_usDollarStr) CLASS Money
        Self:f_units := JR_I64( Self:f_units:longValue_0() + ::convertUsdToUnits_1( l_usDollarStr ) )
    RETURN NIL

    
METHOD subtract_1(l_usDollarStr) CLASS Money
        Self:f_units := JR_I64( Self:f_units:longValue_0() - ::convertUsdToUnits_1( l_usDollarStr ) )
    RETURN NIL

    
METHOD multiply_1_Float(l_multiplier) CLASS Money
        Self:f_units := JR_F32( JR_F32( JR_F32( Self:f_units:longValue_0() ) * l_multiplier:floatValue_0() ) ):longValue_0()
    RETURN NIL

    
METHOD multiply_1_int(l_multiplier) CLASS Money
        Self:f_units := JR_I64( Self:f_units:longValue_0() * l_multiplier )
    RETURN NIL

    
METHOD convertUnitsTo_1(l_currency) CLASS Money
   LOCAL l_stringBuffer, l_dollar, l_cents
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        IF ( l_currency:compareTo_1( Self:f_DEFAULT_CURRENCY ) == 0 )
            l_dollar := JR_LDiv( Self:f_units:longValue_0(), 100 )
            l_cents := JR_I64( Self:f_units:longValue_0() - (JR_I64( l_dollar * 100 )) )
            l_stringBuffer:append_1( l_dollar:toString_0() )
            l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
            IF ( l_cents < 10 )
                l_stringBuffer:append_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
            ENDIF
            l_stringBuffer:append_1( l_cents:toString_0() )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD convertUsdToUnits_1(l_usDollarStr) CLASS Money
   LOCAL l_localUnit, l_index, l_stringUtil, l_dollarStr, l_centsStr
        l_localUnit := 0
        l_index := l_usDollarStr:indexOf_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_dollarStr := l_stringUtil:f_EMPTY_STRING
        l_centsStr := l_stringUtil:f_EMPTY_STRING
        IF ( l_index < 1 )
            l_dollarStr := String_jcls():newString_1( l_usDollarStr )
            l_centsStr := e"00"
        ELSE
            l_dollarStr := String_jcls():newString_1( l_usDollarStr:substring_2( 0, l_index ) )
            l_centsStr := String_jcls():newString_1( l_usDollarStr:substring_1( JR_I32( l_index + 1 ) ) )
        ENDIF
        l_localUnit := JR_I64( l_dollarStr:longValue_0() * 100 ):longValue_0()
        l_localUnit := JR_I64( l_localUnit + l_centsStr:longValue_0() )
        RETURN l_localUnit

    
METHOD getUnits_0() CLASS Money
        RETURN Self:f_units:longValue_0()

    
METHOD getUnitsLong_0() CLASS Money
        RETURN Self:f_units

    
METHOD toString_0() CLASS Money
        RETURN String_jcls():newString_1( ::convertUnitsTo_1( Self:f_DEFAULT_CURRENCY ) )


METHOD add_1(a1) CLASS Money
    IF JR_IsStr(a1)
        RETURN ::add_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Money")
        RETURN ::add_1_Money(a1)
    ENDIF
    RETURN ::add_1_String(a1)

METHOD multiply_1(a1) CLASS Money
    IF JR_IsInt(a1)
        RETURN ::multiply_1_int(a1)
    ENDIF
    IF JR_IsNum(a1)
        RETURN ::multiply_1_Float(a1)
    ENDIF
    RETURN ::multiply_1_int(a1)

METHOD jinit_Money_1(a1) CLASS Money
    IF JR_IsInt(a1)
        RETURN ::jinit_Money_1_long(a1)
    ENDIF
    IF JR_IsStr(a1)
        RETURN ::jinit_Money_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Money")
        RETURN ::jinit_Money_1_Money(a1)
    ENDIF
    RETURN ::jinit_Money_1_long(a1)


