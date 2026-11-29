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
module StoreFrontsRequestHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFront_m
  use StoreFrontInterface_m
  use Portion_m
  use StoreFrontsEntityFactory_m
  use WeblisketSession_m
  use LogUtil_m
  use UserEmailEventNameData_m
  use UserEmailEventHandler_m
  use AdminUserEmailEventHandlerSingletons_m
  use StoreAdminUserEmailEventHandlerSingletons_m
  use AdminEmailInfo_m
  use BasicEmailInfo_m
  use EmailInfo_m
  use StoreEmailInfo_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ModifyTable_m
  use StoreFrontsEntity_m
  use Integer_m
  implicit none

  type, extends(ModifyTable) :: StoreFrontsRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(PageContext), pointer :: f_pageContext => null()
    class(HttpServletRequest), pointer :: f_request => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    character(len=:), allocatable :: f_storeName
    class(StoreFrontInterface), pointer :: f_modifyingStoreFrontInterface => null()
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_getFormData_0 => StoreFrontsRequestHelper_jm_getFormData_0
    procedure :: jm_update_0 => StoreFrontsRequestHelper_jm_update_0
    procedure :: jm_sendStoreCreatedEmails_0 => StoreFrontsRequestHelper_jm_sendStoreCreatedEmails_0
    procedure :: jm_install_0 => StoreFrontsRequestHelper_jm_install_0
    procedure :: jm_insert_0 => StoreFrontsRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => StoreFrontsRequestHelper_jm_delete_0
  end type


contains

  function StoreFrontsRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontsRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontsRequestHelper)
      jresult => object
    end select
  end function

  recursive function StoreFrontsRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(StoreFrontsRequestHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFrontsRequestHelper'
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
    
    
    
    
        this%f_pageContext => j_pageContext
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
        this%f_portion => Portion_jnew_1(j_hashMap)
        call this%jm_getFormData_0()
  end function

  recursive subroutine StoreFrontsRequestHelper_jm_getFormData_0(this)
    class(StoreFrontsRequestHelper), target :: this
        this%f_storeName = this%f_weblisketSession%jm_getStoreName_0()
        this%f_modifyingStoreFrontInterface => StoreFrontInterface_jcast(StoreFront_jnew_1(this%f_request))
  end subroutine

  recursive function StoreFrontsRequestHelper_jm_update_0(this) result(jresult)
    class(StoreFrontsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(HashMap), pointer :: j_hashMapData
    character(len=:), allocatable :: j_error
    class(StoreFrontsEntity), pointer :: jtemp1
    class(StoreFrontsEntityFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Updated Successfully'
            j_hashMapData => this%f_modifyingStoreFrontInterface%jm_toHashMap_0()
            jtemp2 => StoreFrontsEntityFactory_jm_getInstance_0()
            jtemp1 => jtemp2%jm_getStoreFrontsEntityInstance_0()
            call jtemp1%jm_update_1(j_hashMapData)
            associate (jstatic_N74116 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74116%jm_contains_1(jtemp3%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive subroutine StoreFrontsRequestHelper_jm_sendStoreCreatedEmails_0(this)
    class(StoreFrontsRequestHelper), target :: this
    character(len=:), allocatable :: j_storeManagerEmailSubject
    character(len=:), allocatable :: j_adminEmailSubject
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_adminEmailTextBody
    class(BasicEmailInfo), pointer :: j_adminBasicEmailInfo
    class(BasicEmailInfo), pointer :: j_storeAdminBasicEmailInfo
    class(EmailInfo), pointer :: j_storeAdminEmailInfo
    class(EmailInfo), pointer :: j_adminEmailInfo
    class(UserEmailEventHandler), pointer :: j_adminUserEmailEventHandler
    class(UserEmailEventHandler), pointer :: j_storeAdminUserEmailEventHandler
    class(AdminUserEmailEventHandlerSingletons), pointer :: jtemp5
    class(StoreAdminUserEmailEventHandlerSingletons), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_storeManagerEmailSubject = ('Store Manager Nofification For Store: ' // this%f_modifyingStoreFrontInterface%jm_getName_0())
        j_adminEmailSubject = ('Admin Notification For Store: ' // this%f_modifyingStoreFrontInterface%jm_getName_0())
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Store Created: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_modifyingStoreFrontInterface%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\n\n'))
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('Click here for the Admin Interface:\n'))
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_modifyingStoreFrontInterface%jm_getCurrentHomeHostName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('/admin/login.jsp\n\n'))
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('Goto Your Store:\n'))
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_modifyingStoreFrontInterface%jm_getCurrentHomeHostName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_modifyingStoreFrontInterface%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1('/index.jsp')
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\n\n'))
        jdiscardRef => j_stringBuffer%jm_append_1('UserName: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_weblisketSession%jm_getUserName_0())
        j_adminEmailTextBody = j_stringBuffer%jm_toString_0()
        j_adminBasicEmailInfo => BasicEmailInfo_jcast(AdminEmailInfo_jnew_2(j_adminEmailSubject, j_adminEmailTextBody))
        j_storeAdminBasicEmailInfo => BasicEmailInfo_jcast(StoreEmailInfo_jnew_3(this%f_modifyingStoreFrontInterface, j_storeManagerEmailSubject, j_adminEmailTextBody))
        j_storeAdminEmailInfo => EmailInfo_jnew_1(j_storeAdminBasicEmailInfo)
        j_adminEmailInfo => EmailInfo_jnew_1(j_adminBasicEmailInfo)
        jtemp5 => AdminUserEmailEventHandlerSingletons_jm_getInstance_0()
        j_adminUserEmailEventHandler => jtemp5%jm_getInstance_2(this%f_abeClientInformation, UserEmailEventNameData_jstatic_STORECREATED())
        jtemp6 => StoreAdminUserEmailEventHandlerSingletons_jm_getInstance_0()
        j_storeAdminUserEmailEventHandler => jtemp6%jm_getInstance_3(UserEmailEventNameData_jstatic_STORECREATED(), this%f_abeClientInformation, this%f_modifyingStoreFrontInterface)
        call j_storeAdminUserEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_STORECREATED(), j_storeAdminEmailInfo)
        call j_adminUserEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_STORECREATED(), j_adminEmailInfo)
  end subroutine

  recursive function StoreFrontsRequestHelper_jm_install_0(this) result(jresult)
    class(StoreFrontsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    integer(4) :: jtemp7
    integer(4) :: jtemp8
    integer(4) :: jtemp9
    integer(4) :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Intall StoreFront Successfully: ')
            jtemp7 = this%f_portion%jm_getCurrent_0()
            jdiscardRef => j_stringBuffer%jm_appendint_1(int(jtemp7, 4))
            jdiscardRef => j_stringBuffer%jm_append_1(' of ')
            jtemp8 = this%f_portion%jm_getTotal_0()
            jdiscardRef => j_stringBuffer%jm_appendint_1(int(jtemp8, 4))
            j_success = j_stringBuffer%jm_toString_0()
            jtemp9 = this%f_portion%jm_getCurrent_0()
            jtemp10 = this%f_portion%jm_getTotal_0()
            call this%f_modifyingStoreFrontInterface%jm_install_2(int(jtemp9, 4), int(jtemp10, 4))
            associate (jstatic_N75960 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75960%jm_contains_1(jtemp11%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'install()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function StoreFrontsRequestHelper_jm_insert_0(this) result(jresult)
    class(StoreFrontsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(BasicArrayList), pointer :: j_values
    character(len=:), allocatable :: j_error
    class(StoreFrontsEntity), pointer :: jtemp13
    class(StoreFrontsEntityFactory), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Added Successfully'
            j_values => this%f_modifyingStoreFrontInterface%jm_toVector_0()
            jtemp14 => StoreFrontsEntityFactory_jm_getInstance_0()
            jtemp13 => jtemp14%jm_getStoreFrontsEntityInstance_0()
            call jtemp13%jm_insert_1(j_values)
            associate (jstatic_N76440 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76440%jm_contains_1(jtemp15%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function StoreFrontsRequestHelper_jm_delete_0(this) result(jresult)
    class(StoreFrontsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(StoreFrontsEntity), pointer :: jtemp17
    class(StoreFrontsEntityFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Delete Successfully'
            jtemp18 => StoreFrontsEntityFactory_jm_getInstance_0()
            jtemp17 => jtemp18%jm_getStoreFrontsEntityInstance_0()
            call jtemp17%jm_delete_1(this%f_storeName)
            associate (jstatic_N76877 => LogConfigTypes_jstatic_LOGGING())
            jtemp19 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76877%jm_contains_1(jtemp19%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module StoreFrontsRequestHelper_m

