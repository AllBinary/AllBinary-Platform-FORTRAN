!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.business.user.commerce.money
module Money_m
  use JR_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use CommonPhoneStrings_m
  use Long_m
  use Float_m
  use Float_m
  use Long_m
  implicit none

  type, extends(JObject) :: Money
    integer(8) :: f_units = 0_8
    character(len=:), allocatable :: f_DEFAULT_CURRENCY
  contains
    procedure :: jm_isValid_0 => Money_jm_isValid_0
    procedure :: jm_add_1 => Money_jm_add_1
    procedure :: jm_add_1b => Money_jm_add_1b
    procedure :: jm_subtract_1 => Money_jm_subtract_1
    procedure :: jm_multiply_1 => Money_jm_multiply_1
    procedure :: jm_multiply_1b => Money_jm_multiply_1b
    procedure :: jm_convertUnitsTo_1 => Money_jm_convertUnitsTo_1
    procedure :: jm_convertUsdToUnits_1 => Money_jm_convertUsdToUnits_1
    procedure :: jm_getUnits_0 => Money_jm_getUnits_0
    procedure :: jm_getUnitsLong_0 => Money_jm_getUnitsLong_0
    procedure :: jm_toString_0 => Money_jm_toString_0
  end type


contains

  function Money_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Money), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Money)
      jresult => object
    end select
  end function

  recursive function Money_jnew_1(j_money) result(this)
    class(Money), target, optional :: j_money
    class(Money), pointer :: this
    allocate(this)
    this%jclass = 'Money'
    this%f_DEFAULT_CURRENCY = ''
    
    this%f_DEFAULT_CURRENCY = 'USD'
        this%f_units = j_money%jm_getUnits_0()
  end function

  recursive function Money_jnew_0() result(this)
    class(Money), pointer :: this
    allocate(this)
    this%jclass = 'Money'
    this%f_DEFAULT_CURRENCY = ''
    
    this%f_DEFAULT_CURRENCY = 'USD'
        this%f_units = 0
  end function

  recursive function Money_jnew_1b(j_usDollarStr) result(this)
    character(len=*), intent(in) :: j_usDollarStr
    class(Money), pointer :: this
    class(StringValidationUtil), pointer :: jtemp1
    logical :: jsc_N67154
    allocate(this)
    this%jclass = 'Money'
    this%f_DEFAULT_CURRENCY = ''
    
    this%f_DEFAULT_CURRENCY = 'USD'
        jsc_N67154 = .true.
        if (jsc_N67154) then
            jtemp1 => StringValidationUtil_jm_getInstance_0()
            jsc_N67154 = jtemp1%jm_isNumber_1(j_usDollarStr)
        end if
        if (jsc_N67154) then
            this%f_units = this%jm_convertUsdToUnits_1(j_usDollarStr)
        end if
  end function

  recursive function Money_jnew_1c(j_units) result(this)
    integer(8), value :: j_units
    class(Money), pointer :: this
    allocate(this)
    this%jclass = 'Money'
    this%f_DEFAULT_CURRENCY = ''
    
    this%f_DEFAULT_CURRENCY = 'USD'
        this%f_units = j_units
  end function

  recursive function Money_jm_isValid_0(this) result(jresult)
    class(Money), target :: this
    logical :: jresult
    logical :: jsc_N67407
    logical :: jsc_N67411
        jsc_N67411 = .true.
        if (jsc_N67411) then
            jsc_N67411 = (int(this%f_units, 8) > 0_8)
        end if
        jsc_N67407 = jsc_N67411
        if (jsc_N67407) then
            jsc_N67407 = (int(this%f_units, 8) < Long_jstatic_MAX_VALUE())
        end if
        if (jsc_N67407) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine Money_jm_add_1(this, j_moreMoney)
    class(Money), target :: this
    class(Money), target, optional :: j_moreMoney
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_add_1b(j_moreMoney%jm_toString_0())
  end subroutine

  recursive subroutine Money_jm_add_1b(this, j_usDollarStr)
    class(Money), target :: this
    character(len=*), intent(in) :: j_usDollarStr
        this%f_units = (int(this%f_units, 8) + this%jm_convertUsdToUnits_1(j_usDollarStr))
  end subroutine

  recursive subroutine Money_jm_subtract_1(this, j_usDollarStr)
    class(Money), target :: this
    character(len=*), intent(in) :: j_usDollarStr
        this%f_units = (int(this%f_units, 8) - this%jm_convertUsdToUnits_1(j_usDollarStr))
  end subroutine

  recursive subroutine Money_jm_multiply_1(this, j_multiplier)
    class(Money), target :: this
    real(4), value :: j_multiplier
    real(4) :: jtemp2
        jtemp2 = (real(int(this%f_units, 8), 4) * real(j_multiplier, 4))
        this%f_units = jtemp2%jm_longValue_0()
  end subroutine

  recursive subroutine Money_jm_multiply_1b(this, j_multiplier)
    class(Money), target :: this
    integer(4), value :: j_multiplier
        this%f_units = (int(this%f_units, 8) * int(j_multiplier, 8))
  end subroutine

  recursive function Money_jm_convertUnitsTo_1(this, j_currency) result(jresult)
    class(Money), target :: this
    character(len=*), intent(in) :: j_currency
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    integer(8) :: j_dollar
    integer(8) :: j_cents
    integer(8) :: jtemp3
    class(AbPathData), pointer :: jtemp4
    class(CommonPhoneStrings), pointer :: jtemp5
    integer(8) :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        if ((JR_compareTo(j_currency, this%f_DEFAULT_CURRENCY) == 0)) then
            j_dollar = (int(this%f_units, 8) / 100_8)
            j_cents = (int(this%f_units, 8) - ((j_dollar * 100_8)))
            jtemp3 = j_dollar
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%jm_toString_0())
            jtemp4 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%f_EXTENSION_SEP)
            if ((j_cents < 10_8)) then
                jtemp5 => CommonPhoneStrings_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_ZERO)
            end if
            jtemp6 = j_cents
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%jm_toString_0())
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function Money_jm_convertUsdToUnits_1(this, j_usDollarStr) result(jresult)
    class(Money), target :: this
    character(len=*), intent(in) :: j_usDollarStr
    integer(8) :: jresult
    integer(8) :: j_localUnit
    integer(4) :: j_index
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_dollarStr
    character(len=:), allocatable :: j_centsStr
    class(AbPathData), pointer :: jtemp7
    integer(8) :: jtemp8
    integer(8) :: jtemp9
    integer(8) :: jtemp10
        j_localUnit = 0_8
        jtemp7 => AbPathData_jm_getInstance_0()
        j_index = JR_indexOf(j_usDollarStr, jtemp7%f_EXTENSION_SEP)
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_dollarStr = j_stringUtil%f_EMPTY_STRING
        j_centsStr = j_stringUtil%f_EMPTY_STRING
        if ((j_index < 1)) then
            j_dollarStr = j_usDollarStr
            j_centsStr = '00'
        else
            j_dollarStr = JR_substring(j_usDollarStr, 0, j_index)
            j_centsStr = JR_substring(j_usDollarStr, (j_index + 1))
        end if
        jtemp9 = j_dollarStr
        jtemp8 = (jtemp9%jm_longValue_0() * 100_8)
        j_localUnit = jtemp8%jm_longValue_0()
        jtemp10 = j_centsStr
        j_localUnit = (j_localUnit + jtemp10%jm_longValue_0())
        jresult = j_localUnit
        return
  end function

  recursive function Money_jm_getUnits_0(this) result(jresult)
    class(Money), target :: this
    integer(8) :: jresult
        jresult = int(this%f_units, 8)
        return
  end function

  recursive function Money_jm_getUnitsLong_0(this) result(jresult)
    class(Money), target :: this
    integer(8) :: jresult
        jresult = this%f_units
        return
  end function

  recursive function Money_jm_toString_0(this) result(jresult)
    class(Money), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%jm_convertUnitsTo_1(this%f_DEFAULT_CURRENCY)
        return
  end function
end module Money_m

