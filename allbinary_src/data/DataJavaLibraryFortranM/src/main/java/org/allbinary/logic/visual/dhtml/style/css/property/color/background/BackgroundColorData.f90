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
! package org.allbinary.logic.visual.dhtml.style.css.property.color.background
module BackgroundColorData_m
  use JR_m
  implicit none

  type, extends(JObject) :: BackgroundColorData
    character(len=:), allocatable :: f_VALUE
  end type

  class(BackgroundColorData), pointer, save :: BackgroundColorData_jcell_instance => null()
  logical, save :: BackgroundColorData_jset_instance = .false.

contains

  function BackgroundColorData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BackgroundColorData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BackgroundColorData)
      jresult => object
    end select
  end function

  function BackgroundColorData_jstatic_instance() result(jresult)
    class(BackgroundColorData), pointer :: jresult
    if (.not. BackgroundColorData_jset_instance) then
      BackgroundColorData_jset_instance = .true.
      BackgroundColorData_jcell_instance => BackgroundColorData_jnew_0()
    end if
    jresult => BackgroundColorData_jcell_instance
  end function

  subroutine BackgroundColorData_jsetstatic_instance(jvalue)
    class(BackgroundColorData), target, optional :: jvalue
    BackgroundColorData_jset_instance = .true.
    if (present(jvalue)) then
      BackgroundColorData_jcell_instance => jvalue
    else
      BackgroundColorData_jcell_instance => null()
    end if
  end subroutine

  recursive function BackgroundColorData_jnew_0() result(this)
    class(BackgroundColorData), pointer :: this
    allocate(this)
    this%jclass = 'BackgroundColorData'
    this%f_VALUE = ''
    this%f_VALUE = 'background-color'
        continue
  end function

  recursive function BackgroundColorData_jm_getInstance_0() result(jresult)
    class(BackgroundColorData), pointer :: jresult
        jresult => BackgroundColorData_jstatic_instance()
        return
  end function
end module BackgroundColorData_m

