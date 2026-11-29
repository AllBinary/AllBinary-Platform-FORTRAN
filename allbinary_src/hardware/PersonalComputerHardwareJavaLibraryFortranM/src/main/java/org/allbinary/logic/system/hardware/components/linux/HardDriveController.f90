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
module HardDriveController_m
  use JR_m
  use HardDriveControllerInterface_m
  use HardwareComponentInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: HardDriveController
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_compareTo_1 => HardDriveController_jm_compareTo_1
    procedure :: jm_toString_0 => HardDriveController_jm_toString_0
  end type

  ! HardDriveController used as a HardDriveControllerInterface
  type, extends(HardDriveControllerInterface) :: HardDriveController_jas_HardDriveControllerInterface
    class(HardDriveController), pointer :: jtarget => null()
  end type


contains

  function HardDriveController_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HardDriveController), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HardDriveController)
      jresult => object
    class is (HardDriveController_jas_HardDriveControllerInterface)
      jresult => object%jtarget
    end select
  end function

  function HardDriveController_jas_HardDriveControllerInterface_jnew(object) result(jresult)
    class(HardDriveController), target :: object
    class(HardDriveController_jas_HardDriveControllerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'HardDriveController'
    jresult%jtarget => object
  end function

  recursive function HardDriveController_jnew_1(j_data) result(this)
    character(len=*), intent(in) :: j_data
    class(HardDriveController), pointer :: this
    allocate(this)
    this%jclass = 'HardDriveController'
    this%f_data = ''
    
        this%f_data = j_data
  end function

  recursive function HardDriveController_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(HardDriveController), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function HardDriveController_jm_toString_0(this) result(jresult)
    class(HardDriveController), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_data
        return
  end function
end module HardDriveController_m

