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
! package org.allbinary.logic.string.tokens
module UniqueTokens_m
  use JR_m
  use HashSet_m
  use AbPathData_m
  use Replace_m
  use CommonPhoneStrings_m
  use CommonSeps_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Integer_m
  use Tokenizer_m
  implicit none

  type, extends(JObject) :: UniqueTokens
    class(BasicArrayList), pointer :: f_specialCharacters => null()
  contains
    procedure :: jm_getWhithoutDashesAndSkipNumberOnlyTokens_1 => UniqueTokens_jm_getWhithoutDashesAndSkipNumberOnlyTokens_1
    procedure :: jm_numberOnly_1 => UniqueTokens_jm_numberOnly_1
    procedure :: jm_isSpecialCharacter_1 => UniqueTokens_jm_isSpecialCharacter_1
  end type


contains

  function UniqueTokens_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UniqueTokens), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UniqueTokens)
      jresult => object
    end select
  end function

  recursive function UniqueTokens_jnew_0() result(this)
    class(UniqueTokens), pointer :: this
    class(CommonPhoneStrings), pointer :: jtemp1
    class(CommonSeps), pointer :: jtemp2
    class(CommonPhoneStrings), pointer :: jtemp3
    class(AbPathData), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UniqueTokens'
    this%f_specialCharacters => BasicArrayListD_jnew_0()
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('!'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('@'))
        jtemp1 => CommonPhoneStrings_jm_getInstance_0()
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString(jtemp1%f_POUND))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('$'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('%'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('^'))
        jtemp2 => CommonSeps_jm_getInstance_0()
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString(jtemp2%f_AMPERSAND))
        jtemp3 => CommonPhoneStrings_jm_getInstance_0()
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString(jtemp3%f_STAR))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('('))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString(')'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('-'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('_'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('+'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('='))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString(JR_unescape('\\')))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('|'))
        jtemp4 => AbPathData_jm_getInstance_0()
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString(jtemp4%f_EXTENSION_SEP))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString(','))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('<'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('>'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('?'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('/'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('~'))
        jdiscardBoolean = this%f_specialCharacters%jm_add_1(JR_boxString('`'))
  end function

  recursive function UniqueTokens_jm_getWhithoutDashesAndSkipNumberOnlyTokens_1(this, j_stringVector) result(jresult)
    class(UniqueTokens), target :: this
    class(BasicArrayList), target, optional :: j_stringVector
    class(HashSet), pointer :: jresult
    class(HashSet), pointer :: j_hashSet
    integer(4) :: j_index
    class(CommonSeps), pointer :: j_commonSeps
    character(len=:), allocatable :: j_keywords
    class(Tokenizer), pointer :: j_tokenizer
    class(BasicArrayList), pointer :: j_keywordVector
    character(len=:), allocatable :: j_cleanString
    class(Tokenizer), pointer :: j_spaceTokenizer
    class(BasicArrayList), pointer :: j_subKeywordVector
    character(len=:), allocatable :: j_subCleanString
    integer(4) :: j_spaceIndex
    integer(4) :: j_forIndex
    class(Replace), pointer :: jtemp5
    logical :: jsc_N69332
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_hashSet => HashSet_jnew_0()
            j_index = 0
            j_commonSeps => CommonSeps_jm_getInstance_0()
            do while ((j_index < j_stringVector%jm_size_0()))
                j_keywords = JR_toString(j_stringVector%jm_get_1(j_index))
                j_tokenizer => Tokenizer_jnew_1(j_commonSeps%f_COMMA)
                j_keywordVector => j_tokenizer%jm_getTokensFromString_2(j_keywords, BasicArrayListD_jnew_0())
                j_forIndex = 0
                do while ((j_forIndex < j_keywordVector%jm_size_0()))
                    j_cleanString = JR_toString(j_keywordVector%jm_get_1(j_forIndex))
                    j_cleanString = JR_trim(j_cleanString)
                    if ((JR_indexOf(j_cleanString, iachar('-')) /= (-1))) then
                        jtemp5 => Replace_jnew_2('-', j_commonSeps%f_SPACE)
                    j_cleanString = jtemp5%jm_all_1(j_cleanString)
                    end if
                    jdiscardBoolean = j_hashSet%jm_add_1(j_cleanString)
                    if ((JR_indexOf(j_cleanString, iachar(' ')) /= (-1))) then
                        j_spaceTokenizer => Tokenizer_jnew_1(j_commonSeps%f_SPACE)
                        j_subKeywordVector => j_spaceTokenizer%jm_getTokensFromString_2(j_cleanString, BasicArrayListD_jnew_0())
                        j_spaceIndex = 0
                        do while ((j_spaceIndex < j_subKeywordVector%jm_size_0()))
                            j_subCleanString = JR_toString(j_subKeywordVector%jm_get_1(j_spaceIndex))
                            jsc_N69332 = (.not. this%jm_isSpecialCharacter_1(j_subCleanString))
                            if (jsc_N69332) then
                                jsc_N69332 = (.not. this%jm_numberOnly_1(j_subCleanString))
                            end if
                            if (jsc_N69332) then
                                jdiscardBoolean = j_hashSet%jm_add_1(j_subCleanString)
                            end if
                            j_spaceIndex = j_spaceIndex + 1
                        end do
                    end if
                    j_forIndex = j_forIndex + 1
                end do
                j_index = j_index + 1
            end do
            jresult => j_hashSet
            return
  end function

  recursive function UniqueTokens_jm_numberOnly_1(this, j_subCleaningString) result(jresult)
    class(UniqueTokens), target :: this
    character(len=*), intent(in) :: j_subCleaningString
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jdiscardInt = Integer_jm_parseInt_1(j_subCleaningString)
            jresult = .true.
            return
  end function

  recursive function UniqueTokens_jm_isSpecialCharacter_1(this, j_subCleaningString) result(jresult)
    class(UniqueTokens), target :: this
    character(len=*), intent(in) :: j_subCleaningString
    logical :: jresult
    integer(4) :: j_index
        j_index = 0
        do while ((j_index < this%f_specialCharacters%jm_size_0()))
            if ((JR_compareTo(j_subCleaningString, JR_toString(this%f_specialCharacters%jm_get_1(j_index))) == 0)) then
                jresult = .true.
            return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function
end module UniqueTokens_m

