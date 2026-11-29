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
! package org.allbinary.logic.java.number
module LongUtil_m
  use JR_m
  use StringMaker_m
  use CommonPhoneStrings_m
  use LongData_m
  implicit none

  type, extends(JObject) :: LongUtil
  end type


contains

  function LongUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LongUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LongUtil)
      jresult => object
    end select
  end function

  recursive function LongUtil_jnew_0() result(this)
    class(LongUtil), pointer :: this
    allocate(this)
    this%jclass = 'LongUtil'
        continue
  end function

  recursive function LongUtil_jm_fillIn_1(j_end) result(jresult)
    character(len=*), intent(in) :: j_end
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_frameStringBuffer
    class(CommonPhoneStrings), pointer :: j_commonPhoneStrings
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_frameStringBuffer => StringMaker_jnew_0()
        if ((j_frameStringBuffer%jm_length_0() < LongData_jstatic_MAX_LONG_LENGTH())) then
            j_commonPhoneStrings => CommonPhoneStrings_jm_getInstance_0()
            j_size = (LongData_jstatic_MAX_LONG_LENGTH() - j_frameStringBuffer%jm_length_0())
            j_index = 0
            do while ((j_index < j_size))
                jdiscardRef => j_frameStringBuffer%jm_append_1(j_commonPhoneStrings%f_ZERO)
                j_index = j_index + 1
            end do
        end if
        jdiscardRef => j_frameStringBuffer%jm_append_1(j_end)
        jresult = j_frameStringBuffer%jm_toString_0()
        return
  end function
end module LongUtil_m

