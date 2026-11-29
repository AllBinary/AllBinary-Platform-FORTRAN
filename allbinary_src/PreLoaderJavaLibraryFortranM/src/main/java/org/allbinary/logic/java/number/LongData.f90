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
module LongData_m
  use JR_m
  use Long_m
  use String_m
  use Long_m
  implicit none

  type, extends(JObject) :: LongData
  end type

  integer(4), save :: LongData_jcell_MAX_LONG_LENGTH
  logical, save :: LongData_jset_MAX_LONG_LENGTH = .false.

contains

  function LongData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LongData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LongData)
      jresult => object
    end select
  end function

  function LongData_jstatic_MAX_LONG_LENGTH() result(jresult)
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp1
    integer(8) :: jtemp2
    if (.not. LongData_jset_MAX_LONG_LENGTH) then
      LongData_jset_MAX_LONG_LENGTH = .true.
      jtemp2 = Long_jstatic_MAX_VALUE()
    jtemp1 = jtemp2%jm_toString_0()
    LongData_jcell_MAX_LONG_LENGTH = len(jtemp1)
    end if
    jresult = LongData_jcell_MAX_LONG_LENGTH
  end function

  subroutine LongData_jsetstatic_MAX_LONG_LENGTH(jvalue)
    integer(4), value :: jvalue
    LongData_jset_MAX_LONG_LENGTH = .true.
    LongData_jcell_MAX_LONG_LENGTH = jvalue
  end subroutine

  recursive function LongData_jnew_0() result(this)
    class(LongData), pointer :: this
    allocate(this)
    this%jclass = 'LongData'
        continue
  end function
end module LongData_m

