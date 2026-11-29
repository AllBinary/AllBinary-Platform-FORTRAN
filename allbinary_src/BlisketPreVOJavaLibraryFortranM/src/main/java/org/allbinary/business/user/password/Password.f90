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
! package org.allbinary.business.user.password
module Password_m
  use JR_m
  use HashMap_m
  use Random_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use UserData_m
  use StdUtil_m
  use LogUtil_m
  use SuperCrypt_m
  use StringUtil_m
  use StringValidationUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Boolean_m
  use Integer_m
  implicit none

  type, extends(JObject) :: Password
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_password
  contains
    procedure :: jm_set_1 => Password_jm_set_1
    procedure :: jm_get_0 => Password_jm_get_0
    procedure :: jm_isValid_0 => Password_jm_isValid_0
    procedure :: jm_getValidationInfo_0 => Password_jm_getValidationInfo_0
    procedure :: jm_toVector_1 => Password_jm_toVector_1
    procedure :: jm_toHashMap_1 => Password_jm_toHashMap_1
  end type


contains

  function Password_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Password), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Password)
      jresult => object
    end select
  end function

  recursive function Password_jnew_1(j_password) result(this)
    character(len=*), intent(in) :: j_password
    class(Password), pointer :: this
    allocate(this)
    this%jclass = 'Password'
    this%f_password = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_password = j_password
  end function

  recursive subroutine Password_jm_set_1(this, j_value)
    class(Password), target :: this
    character(len=*), intent(in) :: j_value
        this%f_password = j_value
  end subroutine

  recursive function Password_jm_get_0(this) result(jresult)
    class(Password), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_password
        return
  end function

  recursive function Password_jm_isValid_0(this) result(jresult)
    class(Password), target :: this
    logical :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    logical :: j_valid
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(StringValidationUtil), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! try
            j_valid = .true.
            associate (jstatic_N70782 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70782%jm_contains_1(jtemp1%f_VALIDATION)) then
                call this%f_logUtil%jm_putF_3(('Password: ' // this%f_password), this, j_commonStrings%f_IS_VALID)
            end if
            end associate
            jtemp2 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp2%jm_isValidRequired_3(this%f_password, 6, UserData_jstatic_MAXLEN()))) then
                associate (jstatic_N70980 => LogConfigTypes_jstatic_LOGGING())
                jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N70980%jm_contains_1(jtemp3%f_VALIDATION)) then
                    call this%f_logUtil%jm_putF_3('Password is invalid', this, j_commonStrings%f_IS_VALID)
                end if
                end associate
                j_valid = .false.
            end if
            jresult = j_valid
            return
  end function

  recursive function Password_jm_getValidationInfo_0(this) result(jresult)
    class(Password), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(StringValidationUtil), pointer :: jtemp5
        jtemp5 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp5%jm_isValidRequired_3(this%f_password, 6, UserData_jstatic_MAXLEN()))) then
            jresult = 'Please enter a Password with more than 6 characters.<br />'
            return
        end if
        j_stringUtil => StringUtil_jm_getInstance_0()
        jresult = j_stringUtil%f_EMPTY_STRING
        return
  end function

  recursive function Password_jm_toVector_1(this, j_secret) result(jresult)
    class(Password), target :: this
    character(len=*), intent(in) :: j_secret
    class(BasicArrayList), pointer :: jresult
    integer(4) :: j_random
    class(BasicArrayList), pointer :: j_vector
    class(StringUtil), pointer :: jtemp6
    class(Random), pointer :: jtemp7
    integer(4) :: jtemp8
    class(SuperCrypt), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StringUtil_jm_getInstance_0()
        this%f_password = jtemp6%jm_getNonNull_1(this%f_password)
        jtemp7 => Random_jnew_0()
        j_random = jtemp7%jm_nextInt_1(SuperCrypt_jstatic_KEYMAX())
        j_vector => BasicArrayListD_jnew_0()
        jtemp8 = j_random
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp8%jm_toString_0()))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_secret))
        jtemp9 => SuperCrypt_jnew_1(j_random)
        jdiscardBoolean = j_vector%jm_add_1(jtemp9%jm_encrypt_1(this%f_password))
        jresult => j_vector
        return
  end function

  recursive function Password_jm_toHashMap_1(this, j_secret) result(jresult)
    class(Password), target :: this
    character(len=*), intent(in) :: j_secret
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_values
    integer(4) :: j_random
    class(StringUtil), pointer :: jtemp10
    class(StdUtil), pointer :: jtemp11
    class(Random), pointer :: jtemp12
    class(EntryData), pointer :: jtemp13
    integer(4) :: jtemp14
    class(SuperCrypt), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => StringUtil_jm_getInstance_0()
        this%f_password = jtemp10%jm_getNonNull_1(this%f_password)
        jtemp11 => StdUtil_jm_getInstance_0()
        j_values => jtemp11%jm_createHashMap_0()
        jtemp12 => Random_jnew_0()
        j_random = jtemp12%jm_nextInt_1(SuperCrypt_jstatic_KEYMAX())
        jtemp13 => EntryData_jm_getInstance_0()
        jtemp14 = j_random
        jdiscardRef => j_values%jm_put_2(jtemp13%f_ENCRYPTION, jtemp14%jm_toString_0())
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_SECRET(), j_secret)
        jtemp15 => SuperCrypt_jnew_1(j_random)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_PASSWORD(), jtemp15%jm_encrypt_1(this%f_password))
        jresult => j_values
        return
  end function
end module Password_m

