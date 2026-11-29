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
! package org.allbinary.logic.communication.smtp.email
module NewPasswordEmail_m
  use JR_m
  use UserInterface_m
  use LogUtil_m
  use UserEmailEventNameData_m
  use UserEmailEventHandler_m
  use AdminUserEmailEventHandlerSingletons_m
  use UserEmailEventHandlerSingletons_m
  use AdminEmailInfo_m
  use BasicEmailInfo_m
  use EmailInfo_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: NewPasswordEmail
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(UserInterface), pointer :: f_userInterface => null()
    character(len=:), allocatable :: f_newPassword
  contains
    procedure :: jm_process_0 => NewPasswordEmail_jm_process_0
    procedure :: jm_notifyStoreAdmin_0 => NewPasswordEmail_jm_notifyStoreAdmin_0
    procedure :: jm_notifyUser_0 => NewPasswordEmail_jm_notifyUser_0
  end type


contains

  function NewPasswordEmail_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewPasswordEmail), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewPasswordEmail)
      jresult => object
    end select
  end function

  recursive function NewPasswordEmail_jnew_3(j_abeClientInformation, j_userInterface, j_newPassword) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(UserInterface), target, optional :: j_userInterface
    character(len=*), intent(in) :: j_newPassword
    class(NewPasswordEmail), pointer :: this
    allocate(this)
    this%jclass = 'NewPasswordEmail'
    this%f_newPassword = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        this%f_abeClientInformation => j_abeClientInformation
        this%f_userInterface => j_userInterface
        this%f_newPassword = j_newPassword
  end function

  recursive subroutine NewPasswordEmail_jm_process_0(this)
    class(NewPasswordEmail), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_notifyStoreAdmin_0()
        call this%jm_notifyUser_0()
  end subroutine

  recursive subroutine NewPasswordEmail_jm_notifyStoreAdmin_0(this)
    class(NewPasswordEmail), target :: this
    character(len=:), allocatable :: j_emailSubject
    character(len=:), allocatable :: j_emailBody
    class(BasicEmailInfo), pointer :: j_basicEmailInfo
    class(EmailInfo), pointer :: j_emailInfo
    class(UserEmailEventHandler), pointer :: j_adminUserEmailEventHandler
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(AdminUserEmailEventHandlerSingletons), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70791 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70791%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3('notifyStoreAdmin', this, 'notifyStoreAdmin')
            end if
            end associate
            j_emailSubject = ('New Password For User: ' // this%f_userInterface%jm_getUserName_0())
            j_emailBody = ('New Password: ' // this%f_newPassword)
            j_basicEmailInfo => BasicEmailInfo_jcast(AdminEmailInfo_jnew_2(j_emailSubject, j_emailBody))
            j_emailInfo => EmailInfo_jnew_1(j_basicEmailInfo)
            jtemp2 => AdminUserEmailEventHandlerSingletons_jm_getInstance_0()
            j_adminUserEmailEventHandler => jtemp2%jm_getInstance_2(this%f_abeClientInformation, UserEmailEventNameData_jstatic_NEWPASSWORD())
            call j_adminUserEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_NEWPASSWORD(), j_emailInfo)
  end subroutine

  recursive subroutine NewPasswordEmail_jm_notifyUser_0(this)
    class(NewPasswordEmail), target :: this
    character(len=:), allocatable :: j_subject
    character(len=:), allocatable :: j_body
    class(BasicEmailInfo), pointer :: j_basicEmailInfo
    class(EmailInfo), pointer :: j_emailInfo
    class(UserEmailEventHandler), pointer :: j_userEmailEventHandler
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(UserEmailEventHandlerSingletons), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N71452 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71452%jm_contains_1(jtemp4%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3('Email User', this, 'notifyUser()')
            end if
            end associate
            j_subject = 'New Password'
            j_body = ('New Password: ' // this%f_newPassword)
            j_basicEmailInfo => BasicEmailInfo_jcast(AdminEmailInfo_jnew_2(j_subject, j_body))
            j_emailInfo => EmailInfo_jnew_1(j_basicEmailInfo)
            jtemp5 => UserEmailEventHandlerSingletons_jm_getInstance_0()
            j_userEmailEventHandler => jtemp5%jm_getInstance_3(this%f_abeClientInformation, UserEmailEventNameData_jstatic_NEWPASSWORD(), this%f_userInterface)
            call j_userEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_NEWPASSWORD(), j_emailInfo)
  end subroutine
end module NewPasswordEmail_m

