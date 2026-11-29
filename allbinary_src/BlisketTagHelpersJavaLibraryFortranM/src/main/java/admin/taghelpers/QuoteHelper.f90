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
module QuoteHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFront_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use Portion_m
  use UserInterface_m
  use QuoteRequest_m
  use UserEntityFactory_m
  use QuoteRequestEntity_m
  use QuoteRequestEntityFactory_m
  use WeblisketSession_m
  use LogUtil_m
  use UserEmailEventNameData_m
  use UserEmailEventHandler_m
  use AdminUserEmailEventHandlerSingletons_m
  use StoreAdminUserEmailEventHandlerSingletons_m
  use UserEmailEventHandlerSingletons_m
  use BasicEmailInfo_m
  use EmailInfo_m
  use StoreEmailInfo_m
  use AbSqlTableUtil_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use BasicTable_m
  use UserEntity_m
  implicit none

  type, extends(BasicTable) :: QuoteHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_emailUser_1 => QuoteHelper_jm_emailUser_1
    procedure :: jm_emailAdmins_1 => QuoteHelper_jm_emailAdmins_1
    procedure :: jm_email_0 => QuoteHelper_jm_email_0
    procedure :: jm_drop_0 => QuoteHelper_jm_drop_0
    procedure :: jm_create_0 => QuoteHelper_jm_create_0
    procedure :: jm_restore_0 => QuoteHelper_jm_restore_0
    procedure :: jm_backup_0 => QuoteHelper_jm_backup_0
  end type


contains

  function QuoteHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteHelper)
      jresult => object
    end select
  end function

  recursive function QuoteHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(QuoteHelper), pointer :: this
    character(len=:), allocatable :: j_storeName
    class(StoreFrontData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'QuoteHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
    
        jtemp1 => StoreFrontData_jm_getInstance_0()
        j_storeName = JR_toString(j_hashMap%jm_get_1(jtemp1%f_NAME))
        if (.true.) then
            this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
        else
            this%f_storeFrontInterface => StoreFront_jnew_0()
        end if
        this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
        this%f_portion => Portion_jnew_1(j_hashMap)
  end function

  recursive subroutine QuoteHelper_jm_emailUser_1(this, j_quoteRequest)
    class(QuoteHelper), target :: this
    class(QuoteRequest), target, optional :: j_quoteRequest
    class(UserInterface), pointer :: j_user
    character(len=:), allocatable :: j_userEmailSubject
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_userEmailTextBody
    class(BasicEmailInfo), pointer :: j_basicEmailInfo
    class(EmailInfo), pointer :: j_emailInfo
    class(UserEmailEventHandler), pointer :: j_userEmailEventHandler
    class(UserEntity), pointer :: jtemp2
    class(UserEmailEventHandlerSingletons), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => UserEntityFactory_jm_getInstance_0()
        j_user => jtemp2%jm_getUser_1(j_quoteRequest%jm_getUserName_0())
        j_userEmailSubject = 'Quote Request Receipt'
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('This is just a verification email. ')
        jdiscardRef => j_stringBuffer%jm_append_1('We usually respond to quote request within 24 hours.')
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\n\nThank You For Your Business.'))
        j_userEmailTextBody = j_stringBuffer%jm_toString_0()
        j_basicEmailInfo => BasicEmailInfo_jcast(StoreEmailInfo_jnew_3(this%f_storeFrontInterface, j_userEmailSubject, j_userEmailTextBody))
        j_emailInfo => EmailInfo_jnew_1(j_basicEmailInfo)
        jtemp3 => UserEmailEventHandlerSingletons_jm_getInstance_0()
        j_userEmailEventHandler => jtemp3%jm_getInstance_3(this%f_abeClientInformation, UserEmailEventNameData_jstatic_QUOTEREQUEST(), j_user)
        call j_userEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_QUOTEREQUEST(), j_emailInfo)
  end subroutine

  recursive subroutine QuoteHelper_jm_emailAdmins_1(this, j_quoteRequest)
    class(QuoteHelper), target :: this
    class(QuoteRequest), target, optional :: j_quoteRequest
    character(len=:), allocatable :: j_adminEmailSubject
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_adminEmailTextBody
    class(BasicEmailInfo), pointer :: j_basicEmailInfo
    class(EmailInfo), pointer :: j_emailInfo
    class(UserEmailEventHandler), pointer :: j_storeAdminUserEmailEventHandler
    class(UserEmailEventHandler), pointer :: j_adminUserEmailEventHandler
    class(AdminUserEmailEventHandlerSingletons), pointer :: jtemp4
    class(StoreAdminUserEmailEventHandlerSingletons), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_adminEmailSubject = 'Quote Request'
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nUserName: '))
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequest%jm_getUserName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nProject Info: \n'))
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequest%jm_getProjectInfo_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nUser Comments: \n'))
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequest%jm_getUserComments_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nBudget: \n'))
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequest%jm_getBudget_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nTime Frame: \n'))
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequest%jm_getTimeFrame_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nComments: \n'))
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequest%jm_getComments_0())
        j_adminEmailTextBody = j_stringBuffer%jm_toString_0()
        j_basicEmailInfo => BasicEmailInfo_jcast(StoreEmailInfo_jnew_3(this%f_storeFrontInterface, j_adminEmailSubject, j_adminEmailTextBody))
        j_emailInfo => EmailInfo_jnew_1(j_basicEmailInfo)
        jtemp4 => AdminUserEmailEventHandlerSingletons_jm_getInstance_0()
        j_storeAdminUserEmailEventHandler => jtemp4%jm_getInstance_2(this%f_abeClientInformation, UserEmailEventNameData_jstatic_QUOTEREQUEST())
        jtemp5 => StoreAdminUserEmailEventHandlerSingletons_jm_getInstance_0()
        j_adminUserEmailEventHandler => jtemp5%jm_getInstance_3(UserEmailEventNameData_jstatic_QUOTEREQUEST(), this%f_abeClientInformation, this%f_storeFrontInterface)
        call j_storeAdminUserEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_QUOTEREQUEST(), j_emailInfo)
        call j_adminUserEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_QUOTEREQUEST(), j_emailInfo)
  end subroutine

  recursive function QuoteHelper_jm_email_0(this) result(jresult)
    class(QuoteHelper), target :: this
    character(len=:), allocatable :: jresult
    class(QuoteRequestEntity), pointer :: j_quoteRequestEntity
    character(len=:), allocatable :: j_userName
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_id
    integer(4) :: j_size
    integer(4) :: j_nextId
    integer(4) :: j_index
    class(QuoteRequest), pointer :: j_quoteRequest
    class(QuoteRequestEntityFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp6 => QuoteRequestEntityFactory_jm_getInstance_0()
            j_quoteRequestEntity => jtemp6%jm_getQuoteRequestEntityInstance_0()
            j_userName = this%f_weblisketSession%jm_getUserName_0()
            j_vector => j_quoteRequestEntity%jm_getIds_1(j_userName)
            j_id = 0
            j_size = j_vector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_nextId = JR_unboxInt(j_vector%jm_get_1(j_index))%jm_intValue_0()
                if ((j_id < j_nextId)) then
                    j_id = j_nextId
                end if
                j_index = j_index + 1
            end do
            j_quoteRequest => j_quoteRequestEntity%jm_get_2(j_userName, j_id)
            if (associated(j_quoteRequest)) then
                call this%jm_emailUser_1(j_quoteRequest)
                call this%jm_emailAdmins_1(j_quoteRequest)
                jresult = 'Thank You For Your Business.<p/>'
                return
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
  end function

  recursive function QuoteHelper_jm_drop_0(this) result(jresult)
    class(QuoteHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(QuoteRequestEntity), pointer :: jtemp8
    class(QuoteRequestEntityFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp9 => QuoteRequestEntityFactory_jm_getInstance_0()
            jtemp8 => jtemp9%jm_getQuoteRequestEntityInstance_0()
            j_success = jtemp8%jm_dropTable_0()
            associate (jstatic_N80184 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N80184%jm_contains_1(jtemp10%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, this%f_commonStrings%f_DROP)
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function QuoteHelper_jm_create_0(this) result(jresult)
    class(QuoteHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(QuoteRequestEntity), pointer :: jtemp12
    class(QuoteRequestEntityFactory), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp13 => QuoteRequestEntityFactory_jm_getInstance_0()
            jtemp12 => jtemp13%jm_getQuoteRequestEntityInstance_0()
            j_success = jtemp12%jm_createTable_0()
            associate (jstatic_N80625 => LogConfigTypes_jstatic_LOGGING())
            jtemp14 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N80625%jm_contains_1(jtemp14%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'create()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function QuoteHelper_jm_restore_0(this) result(jresult)
    class(QuoteHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp16
    class(QuoteRequestEntityFactory), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Restore Successful'
            jtemp17 => QuoteRequestEntityFactory_jm_getInstance_0()
            jtemp16 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp16%jm_restoreTable_2(jtemp17%jm_getQuoteRequestEntityInstance_0(), this%f_portion)
            associate (jstatic_N81108 => LogConfigTypes_jstatic_LOGGING())
            jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N81108%jm_contains_1(jtemp18%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function QuoteHelper_jm_backup_0(this) result(jresult)
    class(QuoteHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp20
    class(QuoteRequestEntityFactory), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Restore Successful'
            jtemp21 => QuoteRequestEntityFactory_jm_getInstance_0()
            jtemp20 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp20%jm_backupTable_1(jtemp21%jm_getQuoteRequestEntityInstance_0())
            associate (jstatic_N81583 => LogConfigTypes_jstatic_LOGGING())
            jtemp22 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N81583%jm_contains_1(jtemp22%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module QuoteHelper_m

