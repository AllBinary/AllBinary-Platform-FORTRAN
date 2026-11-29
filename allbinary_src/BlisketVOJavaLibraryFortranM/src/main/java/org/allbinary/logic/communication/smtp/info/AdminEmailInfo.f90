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
module AdminEmailInfo_m
  use JR_m
  use ContextConfigurationInterface_m
  use AdminConfiguration_m
  use AdminConfigurationInterface_m
  use LogUtil_m
  use EmailServerConfigurationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicEmailInfo_m
  implicit none

  type, extends(BasicEmailInfo) :: AdminEmailInfo
  contains
    procedure :: jm_init_0 => AdminEmailInfo_jm_init_0
  end type


contains

  function AdminEmailInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdminEmailInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdminEmailInfo)
      jresult => object
    end select
  end function

  recursive function AdminEmailInfo_jnew_2(j_subject, j_textBody) result(this)
    character(len=*), intent(in) :: j_subject
    character(len=*), intent(in) :: j_textBody
    class(AdminEmailInfo), pointer :: this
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
    this%jclass = 'AdminEmailInfo'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N68615 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68615%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, j_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_init_0()
  end function

  recursive subroutine AdminEmailInfo_jm_init_0(this)
    class(AdminEmailInfo), target :: this
    class(AdminConfigurationInterface), pointer :: j_adminConfigurationInterface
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
        j_adminConfigurationInterface => AdminConfigurationInterface_jcast(AdminConfiguration_jnew_0())
        j_contextConfigurationInterface => j_adminConfigurationInterface%jm_getContextConfigurationInterface_0()
        j_emailServerConfigurationInterface => j_contextConfigurationInterface%jm_getEmailServerConfigurationInterface_0()
        call this%jm_setEmailServerConfigurationInterface_1(j_emailServerConfigurationInterface)
  end subroutine
end module AdminEmailInfo_m

function AdminEmailInfo_jnew_2_jext(p1, p2) result(this)
  use AdminEmailInfo_m, only: JObject, AdminEmailInfo_jnew_2
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
  class(JObject), pointer :: this
  this => AdminEmailInfo_jnew_2(p1, p2)
end function

