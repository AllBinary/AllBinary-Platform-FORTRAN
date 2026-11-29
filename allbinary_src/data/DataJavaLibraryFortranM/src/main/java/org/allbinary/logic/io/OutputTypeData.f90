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
! package org.allbinary.logic.io
module OutputTypeData_m
  use JR_m
  implicit none

  type, extends(JObject) :: OutputTypeData
    character(len=:), allocatable :: f_NAME
  end type

  class(OutputTypeData), pointer, save :: OutputTypeData_jcell_instance => null()
  logical, save :: OutputTypeData_jset_instance = .false.

contains

  function OutputTypeData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OutputTypeData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OutputTypeData)
      jresult => object
    end select
  end function

  function OutputTypeData_jstatic_instance() result(jresult)
    class(OutputTypeData), pointer :: jresult
    if (.not. OutputTypeData_jset_instance) then
      OutputTypeData_jset_instance = .true.
      OutputTypeData_jcell_instance => OutputTypeData_jnew_0()
    end if
    jresult => OutputTypeData_jcell_instance
  end function

  subroutine OutputTypeData_jsetstatic_instance(jvalue)
    class(OutputTypeData), target, optional :: jvalue
    OutputTypeData_jset_instance = .true.
    if (present(jvalue)) then
      OutputTypeData_jcell_instance => jvalue
    else
      OutputTypeData_jcell_instance => null()
    end if
  end subroutine

  recursive function OutputTypeData_jnew_0() result(this)
    class(OutputTypeData), pointer :: this
    allocate(this)
    this%jclass = 'OutputTypeData'
    this%f_NAME = ''
    this%f_NAME = 'OUTPUT_TYPE_NAME'
        continue
  end function

  recursive function OutputTypeData_jm_getInstance_0() result(jresult)
    class(OutputTypeData), pointer :: jresult
        jresult => OutputTypeData_jstatic_instance()
        return
  end function
end module OutputTypeData_m

