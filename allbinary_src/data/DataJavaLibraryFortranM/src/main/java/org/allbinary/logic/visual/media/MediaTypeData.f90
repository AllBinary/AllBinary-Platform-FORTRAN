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
! package org.allbinary.logic.visual.media
module MediaTypeData_m
  use JR_m
  implicit none

  type, extends(JObject) :: MediaTypeData
    character(len=:), allocatable :: f_RESIZABLE_MEDIA
    character(len=:), allocatable :: f_NOT_RESIZABLE_MEDIA
  end type

  class(MediaTypeData), pointer, save :: MediaTypeData_jcell_instance => null()
  logical, save :: MediaTypeData_jset_instance = .false.

contains

  function MediaTypeData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MediaTypeData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MediaTypeData)
      jresult => object
    end select
  end function

  function MediaTypeData_jstatic_instance() result(jresult)
    class(MediaTypeData), pointer :: jresult
    if (.not. MediaTypeData_jset_instance) then
      MediaTypeData_jset_instance = .true.
      MediaTypeData_jcell_instance => MediaTypeData_jnew_0()
    end if
    jresult => MediaTypeData_jcell_instance
  end function

  subroutine MediaTypeData_jsetstatic_instance(jvalue)
    class(MediaTypeData), target, optional :: jvalue
    MediaTypeData_jset_instance = .true.
    if (present(jvalue)) then
      MediaTypeData_jcell_instance => jvalue
    else
      MediaTypeData_jcell_instance => null()
    end if
  end subroutine

  recursive function MediaTypeData_jnew_0() result(this)
    class(MediaTypeData), pointer :: this
    allocate(this)
    this%jclass = 'MediaTypeData'
    this%f_RESIZABLE_MEDIA = ''
    this%f_NOT_RESIZABLE_MEDIA = ''
    this%f_RESIZABLE_MEDIA = 'RESIZABLE_MEDIA'
    this%f_NOT_RESIZABLE_MEDIA = 'NOT_RESIZABLE_MEDIA'
        continue
  end function

  recursive function MediaTypeData_jm_getInstance_0() result(jresult)
    class(MediaTypeData), pointer :: jresult
        jresult => MediaTypeData_jstatic_instance()
        return
  end function
end module MediaTypeData_m

