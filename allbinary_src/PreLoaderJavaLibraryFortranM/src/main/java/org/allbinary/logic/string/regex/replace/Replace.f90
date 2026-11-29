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
! package org.allbinary.logic.string.regex.replace
module Replace_m
  use JR_m
  use HashMap_m
  use J2SEUtil_m
  use AppUrlGlobals_m
  use URLGLOBALS_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use LogConfigTypes_m
  use LogConfigTypeFactory_m
  use System_m
  use Integer_m
  implicit none

  type, extends(JObject) :: Replace
    class(LogUtil), pointer :: f_logUtil => null()
    class(J2SEUtil), pointer :: f_j2seUtil => null()
    character(len=:), allocatable :: f_REPLACERS_
    character(len=:), allocatable :: f_ALL
    character(len=:), allocatable :: f_FOUND_KEY
    class(HashMap), pointer :: f_hashMap => null()
  contains
    procedure :: jm_all_1 => Replace_jm_all_1
    procedure :: jm_upTo_2 => Replace_jm_upTo_2
    procedure :: jm_line_1 => Replace_jm_line_1
  end type


contains

  function Replace_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Replace), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Replace)
      jresult => object
    end select
  end function

  recursive function Replace_jnew_2(j_key, j_value) result(this)
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(Replace), pointer :: this
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Replace'
    this%f_REPLACERS_ = ''
    this%f_ALL = ''
    this%f_FOUND_KEY = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_j2seUtil => J2SEUtil_jm_getInstance_0()
    this%f_REPLACERS_ = 'Replacers: '
    this%f_ALL = 'all'
    this%f_FOUND_KEY = 'found key total: '
    
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_hashMap => jtemp1%jm_createHashMap_0()
        jdiscardRef => this%f_hashMap%jm_put_2([JString :: JString(j_key)], [JString :: JString(j_value)])
  end function

  recursive function Replace_jnew_2b(j_keys, j_values) result(this)
    type(JString) :: j_keys(:)
    type(JString) :: j_values(:)
    class(Replace), pointer :: this
    class(StdUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Replace'
    this%f_REPLACERS_ = ''
    this%f_ALL = ''
    this%f_FOUND_KEY = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_j2seUtil => J2SEUtil_jm_getInstance_0()
    this%f_REPLACERS_ = 'Replacers: '
    this%f_ALL = 'all'
    this%f_FOUND_KEY = 'found key total: '
    
        jtemp2 => StdUtil_jm_getInstance_0()
        this%f_hashMap => jtemp2%jm_createHashMap_0()
        jdiscardRef => this%f_hashMap%jm_put_2(j_keys, j_values)
  end function

  recursive function Replace_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(Replace), pointer :: this
    allocate(this)
    this%jclass = 'Replace'
    this%f_REPLACERS_ = ''
    this%f_ALL = ''
    this%f_FOUND_KEY = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_j2seUtil => J2SEUtil_jm_getInstance_0()
    this%f_REPLACERS_ = 'Replacers: '
    this%f_ALL = 'all'
    this%f_FOUND_KEY = 'found key total: '
    
        this%f_hashMap => j_hashMap
  end function

  recursive function Replace_jm_all_1(this, j_replace) result(jresult)
    class(Replace), target :: this
    character(len=*), intent(in) :: j_replace
    character(len=:), allocatable :: jresult
        jresult = this%jm_upTo_2(j_replace, Integer_jstatic_MIN_VALUE())
        return
  end function

  recursive function Replace_jm_upTo_2(this, j_replace_jin, j_total) result(jresult)
    class(Replace), target :: this
    character(len=*), intent(in) :: j_replace_jin
    character(len=:), allocatable :: j_replace
    integer(4), value :: j_total
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_newStringBuffer
    integer(4) :: j_totalNumberOfReplaces
    type(JString), allocatable :: j_keys(:)
    type(JString), allocatable :: j_values(:)
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    integer(8) :: j_foundTotal
    integer(4) :: j_index
    character(len=:), allocatable :: j_nextKey
    integer(4) :: j_end
    character(len=:), allocatable :: j_nextSecondKey
    integer(4) :: j_begin2
    integer(4) :: j_begin
    integer(4) :: j_end2
    integer(4) :: j_index2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_replace = j_replace_jin
        j_newStringBuffer => StringMaker_jnew_0()
        j_totalNumberOfReplaces = 0
        continue
        continue
        j_keyArray = this%f_j2seUtil%jm_getHashMapAsArray_1(this%f_hashMap)
        j_size = size(j_keyArray, 1)
        j_index2 = 0
        do while ((j_index2 < j_size))
            j_keys = j_keyArray((j_index2) + 1)%v
            j_values = this%f_hashMap%jm_get_1(j_keys)
            j_foundTotal = 0_8
            j_index = 0
            continue
            continue
            continue
            continue
            do while ((j_index < len(j_replace)))
                j_begin = JR_indexOf(j_replace, j_keys((0) + 1)%v, j_index)
                if ((j_begin /= (-1))) then
                    j_foundTotal = j_foundTotal + 1
                    if ((mod(j_foundTotal, 100_8) == 0_8)) then
                        call JR_println((this%f_FOUND_KEY // JR_longString(j_foundTotal)))
                    end if
                    j_nextKey = j_keys((0) + 1)%v
                    j_end = (j_begin + len(j_nextKey))
                    jdiscardRef => j_newStringBuffer%jm_delete_2(0, j_newStringBuffer%jm_length_0())
                    jdiscardRef => j_newStringBuffer%jm_append_1(JR_substring(j_replace, 0, j_begin))
                    jdiscardRef => j_newStringBuffer%jm_append_1(j_values((0) + 1)%v)
                    j_index = j_newStringBuffer%jm_length_0()
                    jdiscardRef => j_newStringBuffer%jm_append_1(JR_substring(j_replace, j_end, len(j_replace)))
                    j_replace = j_newStringBuffer%jm_toString_0()
                    if ((size(j_keys, 1) > 1)) then
                        j_nextSecondKey = j_keys((1) + 1)%v
                        j_begin2 = JR_indexOf(j_replace, j_nextSecondKey, j_index)
                        if ((j_begin2 /= (-1))) then
                            j_end2 = (j_begin2 + len(j_nextSecondKey))
                            jdiscardRef => j_newStringBuffer%jm_delete_2(0, j_newStringBuffer%jm_length_0())
                            jdiscardRef => j_newStringBuffer%jm_append_1(JR_substring(j_replace, 0, j_begin2))
                            jdiscardRef => j_newStringBuffer%jm_append_1(j_values((1) + 1)%v)
                            j_index = j_newStringBuffer%jm_length_0()
                            jdiscardRef => j_newStringBuffer%jm_append_1(JR_substring(j_replace, j_end2, len(j_replace)))
                            j_replace = j_newStringBuffer%jm_toString_0()
                        end if
                    end if
                    j_totalNumberOfReplaces = j_totalNumberOfReplaces + 1
                    if (((j_total /= Integer_jstatic_MIN_VALUE()) .and. (j_totalNumberOfReplaces >= j_total))) then
                        exit
                    end if
                else
                    exit
                end if
            end do
            j_index2 = j_index2 + 1
        end do
        if ((j_totalNumberOfReplaces > 0)) then
            associate (jstatic_N72411 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72411%jm_contains_1(jtemp3%f_REPLACE)) then
                call this%f_logUtil%jm_putF_3(('Total Number Of Replaces: ' // JR_intString(j_totalNumberOfReplaces)), this, this%f_ALL)
            end if
            end associate
        end if
        jresult = j_replace
        return
  end function

  recursive function Replace_jm_line_1(this, j_replace_jin) result(jresult)
    class(Replace), target :: this
    character(len=*), intent(in) :: j_replace_jin
    character(len=:), allocatable :: j_replace
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_newStringBuffer
    integer(4) :: j_totalNumberOfReplaces
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    integer(4) :: j_index
    integer(4) :: j_begin
    integer(4) :: j_end
    integer(4) :: j_index2
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_replace = j_replace_jin
        j_newStringBuffer => StringMaker_jnew_0()
        j_totalNumberOfReplaces = 0
        continue
        continue
        j_keyArray = this%f_j2seUtil%jm_getHashMapAsArray_1(this%f_hashMap)
        j_size = size(j_keyArray, 1)
        j_index2 = 0
        do while ((j_index2 < j_size))
            j_key = JR_toString(j_keyArray((j_index2) + 1)%v)
            j_value = JR_toString(this%f_hashMap%jm_get_1(j_key))
            j_index = 0
            do while ((j_index < len(j_replace)))
                jdiscardRef => j_newStringBuffer%jm_delete_2(0, j_newStringBuffer%jm_length_0())
                j_begin = JR_indexOf(j_replace, j_key, j_index)
                if ((j_begin /= (-1))) then
                    call JR_println(this%f_FOUND_KEY)
                    j_end = (JR_indexOf(j_replace, 10, (j_begin + len(j_key))) + 1)
                    if ((j_end >= 0)) then
                        jdiscardRef => j_newStringBuffer%jm_append_1(JR_substring(j_replace, 0, j_begin))
                        j_index = j_newStringBuffer%jm_length_0()
                        jdiscardRef => j_newStringBuffer%jm_append_1(JR_substring(j_replace, j_end, len(j_replace)))
                        j_replace = j_newStringBuffer%jm_toString_0()
                        j_totalNumberOfReplaces = j_totalNumberOfReplaces + 1
                    end if
                else
                    exit
                end if
            end do
            j_index2 = j_index2 + 1
        end do
        associate (jstatic_N73633 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73633%jm_contains_1(jtemp4%f_REPLACE)) then
            call this%f_logUtil%jm_putF_3(('Total Number Of Replaces: ' // JR_intString(j_totalNumberOfReplaces)), this, this%f_ALL)
        end if
        end associate
        jresult = j_replace
        return
  end function

  recursive subroutine Replace_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(StringUtil), pointer :: j_stringUtil
    class(AppUrlGlobals), pointer :: j_appUrlGlobals
    character(len=:), allocatable :: j_testString
    class(Replace), pointer :: j_replace
    class(Replace), pointer :: j_replaceCat
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringUtil => StringUtil_jm_getInstance_0()
            j_appUrlGlobals => AppUrlGlobals_jnew_0()
            call j_appUrlGlobals%jm_setWebappPath_1('G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools')
            call URLGLOBALS_jm_init_1(j_appUrlGlobals)
            j_testString = JR_unescape('\"super gun\" big tank \"goodgunriflegun')
            j_replace => Replace_jnew_2('gun', 'abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz')
            call JR_println(('Old String: ' // j_testString))
            j_testString = j_replace%jm_all_1(j_testString)
            call JR_println(('New String: ' // j_testString))
            j_replaceCat => Replace_jnew_2('abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz', j_stringUtil%f_EMPTY_STRING)
            j_testString = j_replaceCat%jm_all_1(j_testString)
            call JR_println(('New String: ' // j_testString))
  end subroutine
end module Replace_m

