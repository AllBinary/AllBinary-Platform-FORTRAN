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
! package org.allbinary.logic.string
module SpecialCharacterUtil_m
  use JR_m
  use HashMap_m
  use StdUtil_m
  use AbPathData_m
  use MathData_m
  use CommonPhoneStrings_m
  use CommonSeps_m
  use StringUtil_m
  implicit none

  type, extends(JObject) :: SpecialCharacterUtil
  end type


contains

  function SpecialCharacterUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpecialCharacterUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpecialCharacterUtil)
      jresult => object
    end select
  end function

  function SpecialCharacterUtil_jnew_0() result(this)
    class(SpecialCharacterUtil), pointer :: this
    allocate(this)
    this%jclass = 'SpecialCharacterUtil'
  end function

  recursive function SpecialCharacterUtil_jm_getHashMap_0() result(jresult)
    class(HashMap), pointer :: jresult
    class(CommonSeps), pointer :: j_commonSeps
    class(CommonPhoneStrings), pointer :: j_commonPhoneStrings
    class(StringUtil), pointer :: j_stringUtil
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp1
    class(MathData), pointer :: jtemp2
    class(AbPathData), pointer :: jtemp3
    class(AbPathData), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_commonPhoneStrings => CommonPhoneStrings_jm_getInstance_0()
        j_stringUtil => StringUtil_jm_getInstance_0()
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2('!', j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('@', j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(j_commonPhoneStrings%f_POUND, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('$', j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('%', j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('^', j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(j_commonSeps%f_AMPERSAND, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(j_commonPhoneStrings%f_STAR, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(j_commonSeps%f_PARENTHESIS_OPEN, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(j_commonSeps%f_PARENTHESIS_CLOSE, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(j_commonSeps%f_DASH, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(j_commonSeps%f_UNDERSCORE, j_stringUtil%f_EMPTY_STRING)
        jtemp2 => MathData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp2%f_PLUS, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(j_commonSeps%f_EQUALS, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(JR_unescape('\\'), j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('|', j_stringUtil%f_EMPTY_STRING)
        jtemp3 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp3%f_EXTENSION_SEP, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(',', j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('<', j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('>', j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('?', j_stringUtil%f_EMPTY_STRING)
        jtemp4 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp4%f_SEPARATOR, j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('~', j_stringUtil%f_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2('`', j_stringUtil%f_EMPTY_STRING)
        jresult => j_hashMap
        return
  end function
end module SpecialCharacterUtil_m

