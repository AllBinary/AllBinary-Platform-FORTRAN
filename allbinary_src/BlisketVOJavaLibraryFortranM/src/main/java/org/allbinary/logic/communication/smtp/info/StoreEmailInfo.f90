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
! package org.allbinary.logic.communication.smtp.info
module StoreEmailInfo_m
  use JR_m
  use ContextConfigurationInterface_m
  use StoreFrontInterface_m
  use LogUtil_m
  use EmailServerConfigurationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicEmailInfo_m
  implicit none

  type, extends(BasicEmailInfo) :: StoreEmailInfo
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
  contains
    procedure :: jm_init_0 => StoreEmailInfo_jm_init_0
  end type


contains

  function StoreEmailInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreEmailInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreEmailInfo)
      jresult => object
    end select
  end function

  recursive function StoreEmailInfo_jnew_3(j_storeFrontInterface, j_subject, j_textBody) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    character(len=*), intent(in) :: j_subject
    character(len=*), intent(in) :: j_textBody
    class(StoreEmailInfo), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreEmailInfo'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        associate (jstatic_N69037 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69037%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, j_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        this%f_storeFrontInterface => j_storeFrontInterface
        call this%jm_init_0()
  end function

  recursive subroutine StoreEmailInfo_jm_init_0(this)
    class(StoreEmailInfo), target :: this
    class(ContextConfigurationInterface), pointer :: j_contextConfigurationInterface
    class(EmailServerConfigurationInterface), pointer :: j_emailServerConfigurationInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_contextConfigurationInterface => this%f_storeFrontInterface%jm_getContextConfigurationInterface_0()
        j_emailServerConfigurationInterface => j_contextConfigurationInterface%jm_getEmailServerConfigurationInterface_0()
        call this%jm_setEmailServerConfigurationInterface_1(j_emailServerConfigurationInterface)
  end subroutine
end module StoreEmailInfo_m

