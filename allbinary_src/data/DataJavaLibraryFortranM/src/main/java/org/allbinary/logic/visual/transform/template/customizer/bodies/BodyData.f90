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
! package org.allbinary.logic.visual.transform.template.customizer.bodies
module BodyData_m
  use JR_m
  implicit none

  type, extends(JObject) :: BodyData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_VIEWNAMEKEY
    integer(4) :: f_MIN = 0
  end type

  class(BodyData), pointer, save :: BodyData_jcell_instance => null()
  logical, save :: BodyData_jset_instance = .false.

contains

  function BodyData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BodyData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BodyData)
      jresult => object
    end select
  end function

  function BodyData_jstatic_instance() result(jresult)
    class(BodyData), pointer :: jresult
    if (.not. BodyData_jset_instance) then
      BodyData_jset_instance = .true.
      BodyData_jcell_instance => BodyData_jnew_0()
    end if
    jresult => BodyData_jcell_instance
  end function

  subroutine BodyData_jsetstatic_instance(jvalue)
    class(BodyData), target, optional :: jvalue
    BodyData_jset_instance = .true.
    if (present(jvalue)) then
      BodyData_jcell_instance => jvalue
    else
      BodyData_jcell_instance => null()
    end if
  end subroutine

  recursive function BodyData_jnew_0() result(this)
    class(BodyData), pointer :: this
    allocate(this)
    this%jclass = 'BodyData'
    this%f_NAME = ''
    this%f_VIEWNAMEKEY = ''
    this%f_NAME = 'BODY_NAME'
    this%f_VIEWNAMEKEY = 'Body'
    this%f_MIN = 0
        continue
  end function

  recursive function BodyData_jm_getInstance_0() result(jresult)
    class(BodyData), pointer :: jresult
        jresult => BodyData_jstatic_instance()
        return
  end function
end module BodyData_m

