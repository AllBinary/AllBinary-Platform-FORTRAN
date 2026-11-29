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
module Media_m
  use JR_m
  use HardwareComponentInterface_m
  use MediaInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: Media
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_compareTo_1 => Media_jm_compareTo_1
    procedure :: jm_toString_0 => Media_jm_toString_0
  end type

  ! Media used as a MediaInterface
  type, extends(MediaInterface) :: Media_jas_MediaInterface
    class(Media), pointer :: jtarget => null()
  end type


contains

  function Media_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Media), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Media)
      jresult => object
    class is (Media_jas_MediaInterface)
      jresult => object%jtarget
    end select
  end function

  function Media_jas_MediaInterface_jnew(object) result(jresult)
    class(Media), target :: object
    class(Media_jas_MediaInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Media'
    jresult%jtarget => object
  end function

  recursive function Media_jnew_1(j_data) result(this)
    character(len=*), intent(in) :: j_data
    class(Media), pointer :: this
    allocate(this)
    this%jclass = 'Media'
    this%f_data = ''
    
        this%f_data = j_data
  end function

  recursive function Media_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(Media), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Media_jm_toString_0(this) result(jresult)
    class(Media), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_data
        return
  end function
end module Media_m

