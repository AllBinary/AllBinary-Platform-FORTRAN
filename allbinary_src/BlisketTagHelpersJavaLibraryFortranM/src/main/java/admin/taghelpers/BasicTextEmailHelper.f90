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
! package admin.taghelpers
module BasicTextEmailHelper_m
  use JR_m
  use HashMap_m
  use UserEmailEventNameData_m
  use UserEmailEventHandler_m
  use AdminUserEmailEventHandlerSingletons_m
  use AdminEmailInfo_m
  use BasicEmailInfo_m
  use EmailInfo_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use TagHelper_m
  implicit none

  type, extends(TagHelper) :: BasicTextEmailHelper
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(HashMap), pointer :: f_hashMap => null()
    class(PageContext), pointer :: f_pageContext => null()
  contains
    procedure :: jm_send_0 => BasicTextEmailHelper_jm_send_0
  end type


contains

  function BasicTextEmailHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTextEmailHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTextEmailHelper)
      jresult => object
    end select
  end function

  recursive function BasicTextEmailHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(BasicTextEmailHelper), pointer :: this
    allocate(this)
    this%jclass = 'BasicTextEmailHelper'
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
        this%f_pageContext => j_pageContext
        this%f_hashMap => j_hashMap
  end function

  recursive subroutine BasicTextEmailHelper_jm_send_0(this)
    class(BasicTextEmailHelper), target :: this
    character(len=:), allocatable :: j_adminEmailSubject
    character(len=:), allocatable :: j_adminEmailTextBody
    class(BasicEmailInfo), pointer :: j_adminBasicEmailInfo
    class(EmailInfo), pointer :: j_adminEmailInfo
    class(UserEmailEventHandler), pointer :: j_adminUserEmailEventHandler
    class(AdminUserEmailEventHandlerSingletons), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_adminEmailSubject = JR_toString(this%f_hashMap%jm_get_1('Subject'))
        j_adminEmailTextBody = JR_toString(this%f_hashMap%jm_get_1('Body'))
        j_adminBasicEmailInfo => BasicEmailInfo_jcast(AdminEmailInfo_jnew_2(j_adminEmailSubject, j_adminEmailTextBody))
        j_adminEmailInfo => EmailInfo_jnew_1(j_adminBasicEmailInfo)
        jtemp1 => AdminUserEmailEventHandlerSingletons_jm_getInstance_0()
        j_adminUserEmailEventHandler => jtemp1%jm_getInstance_2(this%f_abeClientInformation, UserEmailEventNameData_jstatic_INSTALLER())
        call j_adminUserEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_INSTALLER(), j_adminEmailInfo)
  end subroutine
end module BasicTextEmailHelper_m

