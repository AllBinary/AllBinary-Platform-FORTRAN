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
! package org.allbinary.business.context.configuration
module ContextConfiguration_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use EmailServerConfiguration_m
  use EmailServerConfigurationInterface_m
  use CommonStrings_m
  use ContextConfigurationInterface_m
  implicit none

  type, extends(ContextConfigurationInterface) :: ContextConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(EmailServerConfigurationInterface), pointer :: f_emailServerConfigurationInterface => null()
  contains
    procedure :: jm_getEmailServerConfigurationInterface_0 => ContextConfiguration_jm_getEmailServerConfigurationInterface_0
    procedure :: jm_setEmailServerConfigurationInterface_1 => ContextConfiguration_jm_setEmailServerConfigurationInterface_1
  end type


contains

  function ContextConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ContextConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ContextConfiguration)
      jresult => object
    end select
  end function

  recursive function ContextConfiguration_jnew_0() result(this)
    class(ContextConfiguration), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ContextConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'ContextConfiguration')
        call this%jm_setEmailServerConfigurationInterface_1(EmailServerConfigurationInterface_jcast(EmailServerConfiguration_jnew_0()))
  end function

  recursive function ContextConfiguration_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(ContextConfiguration), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ContextConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'ContextConfiguration(HashMap)')
        call this%jm_setEmailServerConfigurationInterface_1(EmailServerConfigurationInterface_jcast(EmailServerConfiguration_jnew_1(j_hashMap)))
  end function

  recursive function ContextConfiguration_jm_getEmailServerConfigurationInterface_0(this) result(jresult)
    class(ContextConfiguration), target :: this
    class(EmailServerConfigurationInterface), pointer :: jresult
        jresult => this%f_emailServerConfigurationInterface
        return
  end function

  recursive subroutine ContextConfiguration_jm_setEmailServerConfigurationInterface_1(this, j_emailServerConfigurationInterface)
    class(ContextConfiguration), target :: this
    class(EmailServerConfigurationInterface), target, optional :: j_emailServerConfigurationInterface
        this%f_emailServerConfigurationInterface => j_emailServerConfigurationInterface
  end subroutine
end module ContextConfiguration_m

