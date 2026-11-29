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
! package org.allbinary.logic.system.hardware.components.linux
module Video_m
  use JR_m
  use HardwareComponentInterface_m
  use VideoInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: Video
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_compareTo_1 => Video_jm_compareTo_1
    procedure :: jm_toString_0 => Video_jm_toString_0
  end type

  ! Video used as a VideoInterface
  type, extends(VideoInterface) :: Video_jas_VideoInterface
    class(Video), pointer :: jtarget => null()
  end type


contains

  function Video_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Video), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Video)
      jresult => object
    class is (Video_jas_VideoInterface)
      jresult => object%jtarget
    end select
  end function

  function Video_jas_VideoInterface_jnew(object) result(jresult)
    class(Video), target :: object
    class(Video_jas_VideoInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Video'
    jresult%jtarget => object
  end function

  recursive function Video_jnew_1(j_data) result(this)
    character(len=*), intent(in) :: j_data
    class(Video), pointer :: this
    allocate(this)
    this%jclass = 'Video'
    this%f_data = ''
    
        this%f_data = j_data
  end function

  recursive function Video_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(Video), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Video_jm_toString_0(this) result(jresult)
    class(Video), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_data
        return
  end function
end module Video_m

