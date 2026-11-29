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
module Unknown_m
  use JR_m
  use HardwareComponentInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: Unknown
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_compareTo_1 => Unknown_jm_compareTo_1
    procedure :: jm_toString_0 => Unknown_jm_toString_0
  end type


contains

  function Unknown_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Unknown), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Unknown)
      jresult => object
    end select
  end function

  recursive function Unknown_jnew_1(j_data) result(this)
    character(len=*), intent(in) :: j_data
    class(Unknown), pointer :: this
    allocate(this)
    this%jclass = 'Unknown'
    this%f_data = ''
    
        this%f_data = j_data
  end function

  recursive function Unknown_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(Unknown), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Unknown_jm_toString_0(this) result(jresult)
    class(Unknown), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_data
        return
  end function
end module Unknown_m

