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
! package org.allbinary.business.user.commerce.inventory.order.status
module OrderStatusEmail_m
  use JR_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use UserInterface_m
  use OrderHistory_m
  use UserEntityFactory_m
  use LogUtil_m
  use UserEmailEventNameData_m
  use UserEmailEventHandler_m
  use AdminUserEmailEventHandlerSingletons_m
  use StoreAdminUserEmailEventHandlerSingletons_m
  use UserEmailEventHandlerSingletons_m
  use AdminEmailInfo_m
  use BasicEmailInfo_m
  use EmailInfo_m
  use StoreEmailInfo_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use UserEntity_m
  implicit none

  type, extends(JObject) :: OrderStatusEmail
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(OrderHistory), pointer :: f_orderHistory => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(UserInterface), pointer :: f_user => null()
  contains
    procedure :: jm_process_0 => OrderStatusEmail_jm_process_0
    procedure :: jm_notifyStoreAdmin_0 => OrderStatusEmail_jm_notifyStoreAdmin_0
    procedure :: jm_notifyUser_0 => OrderStatusEmail_jm_notifyUser_0
  end type


contains

  function OrderStatusEmail_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderStatusEmail), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderStatusEmail)
      jresult => object
    end select
  end function

  recursive function OrderStatusEmail_jnew_2(j_abeClientInformation, j_orderHistory) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(OrderHistory), target, optional :: j_orderHistory
    class(OrderStatusEmail), pointer :: this
    character(len=:), allocatable :: j_storeName
    class(UserEntity), pointer :: jtemp1
    allocate(this)
    this%jclass = 'OrderStatusEmail'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
        this%f_abeClientInformation => j_abeClientInformation
        this%f_orderHistory => j_orderHistory
        j_storeName = j_orderHistory%jm_getStoreName_0()
        this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
        jtemp1 => UserEntityFactory_jm_getInstance_0()
        this%f_user => jtemp1%jm_getUser_1(j_orderHistory%jm_getUserName_0())
  end function

  recursive subroutine OrderStatusEmail_jm_process_0(this)
    class(OrderStatusEmail), target :: this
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

  recursive subroutine OrderStatusEmail_jm_notifyStoreAdmin_0(this)
    class(OrderStatusEmail), target :: this
    character(len=:), allocatable :: j_adminEmailSubject
    character(len=:), allocatable :: j_adminEmailTextBody
    class(BasicEmailInfo), pointer :: j_adminBasicEmailInfo
    class(BasicEmailInfo), pointer :: j_storeAdminBasicEmailInfo
    class(EmailInfo), pointer :: j_storeAdminEmailInfo
    class(EmailInfo), pointer :: j_adminEmailInfo
    class(UserEmailEventNameData), pointer :: j_userEmailEventNameData
    class(UserEmailEventHandler), pointer :: j_adminUserEmailEventHandler
    class(UserEmailEventHandler), pointer :: j_storeAdminUserEmailEventHandler
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(AdminUserEmailEventHandlerSingletons), pointer :: jtemp3
    class(StoreAdminUserEmailEventHandlerSingletons), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N74696 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74696%jm_contains_1(jtemp2%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3('Order Email', this, 'emailStoreAdmin')
            end if
            end associate
            j_adminEmailSubject = (('Order ' // this%f_orderHistory%jm_getStatus_0()) // ' Attempt')
            j_adminEmailTextBody = ((('Order attempt: ' // this%f_orderHistory%jm_getId_0()) // ' Preprocessing by: ') // this%f_user%jm_getUserName_0())
            j_adminBasicEmailInfo => BasicEmailInfo_jcast(AdminEmailInfo_jnew_2(j_adminEmailSubject, j_adminEmailTextBody))
            j_storeAdminBasicEmailInfo => BasicEmailInfo_jcast(StoreEmailInfo_jnew_3(this%f_storeFrontInterface, j_adminEmailSubject, j_adminEmailTextBody))
            j_storeAdminEmailInfo => EmailInfo_jnew_1(j_storeAdminBasicEmailInfo)
            j_adminEmailInfo => EmailInfo_jnew_1(j_adminBasicEmailInfo)
            j_userEmailEventNameData => UserEmailEventNameData_jm_getInstance_1(this%f_orderHistory%jm_getStatus_0())
            jtemp3 => AdminUserEmailEventHandlerSingletons_jm_getInstance_0()
            j_adminUserEmailEventHandler => jtemp3%jm_getInstance_2(this%f_abeClientInformation, j_userEmailEventNameData)
            jtemp4 => StoreAdminUserEmailEventHandlerSingletons_jm_getInstance_0()
            j_storeAdminUserEmailEventHandler => jtemp4%jm_getInstance_3(j_userEmailEventNameData, this%f_abeClientInformation, this%f_storeFrontInterface)
            call j_storeAdminUserEmailEventHandler%jm_receiveEmailInfo_2(j_userEmailEventNameData, j_storeAdminEmailInfo)
            call j_adminUserEmailEventHandler%jm_receiveEmailInfo_2(j_userEmailEventNameData, j_adminEmailInfo)
  end subroutine

  recursive subroutine OrderStatusEmail_jm_notifyUser_0(this)
    class(OrderStatusEmail), target :: this
    character(len=:), allocatable :: j_subject
    character(len=:), allocatable :: j_textBody
    class(BasicEmailInfo), pointer :: j_basicEmailInfo
    class(EmailInfo), pointer :: j_emailInfo
    class(UserEmailEventNameData), pointer :: j_userEmailEventNameData
    class(UserEmailEventHandler), pointer :: j_userEmailEventHandler
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(UserEmailEventHandlerSingletons), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N75702 => LogConfigTypes_jstatic_LOGGING())
            jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75702%jm_contains_1(jtemp6%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3('Email User', this, 'notifyUser()')
            end if
            end associate
            j_subject = (('Order ' // this%f_orderHistory%jm_getStatus_0()) // ' Attempt')
            j_textBody = ((('Order attempt: ' // this%f_orderHistory%jm_getId_0()) // ' Preprocessing by: ') // this%f_user%jm_getUserName_0())
            j_basicEmailInfo => BasicEmailInfo_jcast(StoreEmailInfo_jnew_3(this%f_storeFrontInterface, j_subject, j_textBody))
            j_emailInfo => EmailInfo_jnew_1(j_basicEmailInfo)
            j_userEmailEventNameData => UserEmailEventNameData_jm_getInstance_1(this%f_orderHistory%jm_getStatus_0())
            jtemp7 => UserEmailEventHandlerSingletons_jm_getInstance_0()
            j_userEmailEventHandler => jtemp7%jm_getInstance_3(this%f_abeClientInformation, j_userEmailEventNameData, this%f_user)
            call j_userEmailEventHandler%jm_receiveEmailInfo_2(j_userEmailEventNameData, j_emailInfo)
  end subroutine
end module OrderStatusEmail_m

