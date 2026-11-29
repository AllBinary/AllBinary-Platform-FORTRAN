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
module MachineAccessControlAddress_m
  use JR_m
  use StringUtil_m
  use HardwareComponentInterface_m
  use MachineAccessControlAddressInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: MachineAccessControlAddress
  contains
    procedure :: jm_compareTo_1 => MachineAccessControlAddress_jm_compareTo_1
    procedure :: jm_toString_0 => MachineAccessControlAddress_jm_toString_0
  end type

  ! MachineAccessControlAddress used as a MachineAccessControlAddressInterface
  type, extends(MachineAccessControlAddressInterface) :: MachineAccessControlAddress_jas_MachineAccessControlAd_cd33b0f7
    class(MachineAccessControlAddress), pointer :: jtarget => null()
  end type


contains

  function MachineAccessControlAddress_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MachineAccessControlAddress), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MachineAccessControlAddress)
      jresult => object
    class is (MachineAccessControlAddress_jas_MachineAccessControlAd_cd33b0f7)
      jresult => object%jtarget
    end select
  end function

  function MachineAccessControlAddress_jas_MachineAccessControlAd_7a83e33e(object) result(jresult)
    class(MachineAccessControlAddress), target :: object
    class(MachineAccessControlAddress_jas_MachineAccessControlAd_cd33b0f7), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MachineAccessControlAddress'
    jresult%jtarget => object
  end function

  recursive function MachineAccessControlAddress_jnew_0() result(this)
    class(MachineAccessControlAddress), pointer :: this
    allocate(this)
    this%jclass = 'MachineAccessControlAddress'
        continue
  end function

  recursive function MachineAccessControlAddress_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(MachineAccessControlAddress), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function MachineAccessControlAddress_jm_toString_0(this) result(jresult)
    class(MachineAccessControlAddress), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp1
        jtemp1 => StringUtil_jm_getInstance_0()
        jresult = jtemp1%f_EMPTY_STRING
        return
  end function
end module MachineAccessControlAddress_m

