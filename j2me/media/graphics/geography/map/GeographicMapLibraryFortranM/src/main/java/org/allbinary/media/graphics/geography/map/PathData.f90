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
! package org.allbinary.media.graphics.geography.map
module PathData_m
  use JR_m
  implicit none

  type, extends(JObject) :: PathData
    integer(4) :: f_OFFSET = 0
  end type

  class(PathData), pointer, save :: PathData_jcell_instance => null()
  logical, save :: PathData_jset_instance = .false.

contains

  function PathData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathData)
      jresult => object
    end select
  end function

  function PathData_jstatic_instance() result(jresult)
    class(PathData), pointer :: jresult
    if (.not. PathData_jset_instance) then
      PathData_jset_instance = .true.
      PathData_jcell_instance => PathData_jnew_0()
    end if
    jresult => PathData_jcell_instance
  end function

  subroutine PathData_jsetstatic_instance(jvalue)
    class(PathData), target, optional :: jvalue
    PathData_jset_instance = .true.
    if (present(jvalue)) then
      PathData_jcell_instance => jvalue
    else
      PathData_jcell_instance => null()
    end if
  end subroutine

  function PathData_jnew_0() result(this)
    class(PathData), pointer :: this
    allocate(this)
    this%jclass = 'PathData'
    this%f_OFFSET = 400
  end function

  recursive function PathData_jm_getInstance_0() result(jresult)
    class(PathData), pointer :: jresult
        jresult => PathData_jstatic_instance()
        return
  end function
end module PathData_m

