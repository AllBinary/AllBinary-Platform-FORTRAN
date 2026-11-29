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
module StaticPagesRequestHelper_m
  use JR_m
  use HashMap_m
  use AbContext_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use URLGLOBALS_m
  use AcceptableResponseGenerator_m
  use LogUtil_m
  use UserEmailEventNameData_m
  use UserEmailEventHandler_m
  use AdminUserEmailEventHandlerSingletons_m
  use StoreAdminUserEmailEventHandlerSingletons_m
  use AdminEmailInfo_m
  use BasicEmailInfo_m
  use EmailInfo_m
  use StoreEmailInfo_m
  use SearchParams_m
  use SearchRequest_m
  use FileUtil_m
  use AbPath_m
  use AbPathData_m
  use StringUtil_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use TransformInfoData_m
  use ProductListingFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TagHelperInterface_m
  use ProductListingInterface_m
  implicit none

  type, extends(AbContext) :: StaticPagesRequestHelper
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_storeName
    class(SearchParams), pointer :: f_searchParams => null()
    character(len=:), allocatable :: f_xslFile
  contains
    procedure :: jm_getFormData_0 => StaticPagesRequestHelper_jm_getFormData_0
    procedure :: jm_email_0 => StaticPagesRequestHelper_jm_email_0
    procedure :: jm_generateStaticPages_0 => StaticPagesRequestHelper_jm_generateStaticPages_0
    procedure :: jm_makePublic_0 => StaticPagesRequestHelper_jm_makePublic_0
  end type

  ! StaticPagesRequestHelper used as a TagHelperInterface
  type, extends(TagHelperInterface) :: StaticPagesRequestHelper_jas_TagHelperInterface
    class(StaticPagesRequestHelper), pointer :: jtarget => null()
  end type


contains

  function StaticPagesRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticPagesRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticPagesRequestHelper)
      jresult => object
    class is (StaticPagesRequestHelper_jas_TagHelperInterface)
      jresult => object%jtarget
    end select
  end function

  function StaticPagesRequestHelper_jas_TagHelperInterface_jnew(object) result(jresult)
    class(StaticPagesRequestHelper), target :: object
    class(StaticPagesRequestHelper_jas_TagHelperInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StaticPagesRequestHelper'
    jresult%jtarget => object
  end function

  recursive function StaticPagesRequestHelper_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(StaticPagesRequestHelper), pointer :: this
    class(TransformInfoData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StaticPagesRequestHelper'
    this%f_storeName = ''
    this%f_xslFile = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
    
    
        continue ! super()
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        jtemp1 => TransformInfoData_jm_getInstance_0()
        this%f_xslFile = JR_toString(j_propertiesHashMap%jm_get_1(jtemp1%f_TEMPLATEFILENAME))
        call this%jm_getFormData_0()
  end function

  recursive subroutine StaticPagesRequestHelper_jm_getFormData_0(this)
    class(StaticPagesRequestHelper), target :: this
    class(StoreFrontData), pointer :: jtemp2
        jtemp2 => StoreFrontData_jm_getInstance_0()
        this%f_storeName = this%f_request%jm_getParameter_1(jtemp2%f_NAME)
        this%f_searchParams => SearchParams_jnew_1(this%f_request)
  end subroutine

  recursive subroutine StaticPagesRequestHelper_jm_email_0(this)
    class(StaticPagesRequestHelper), target :: this
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_adminEmailSubject
    character(len=:), allocatable :: j_adminEmailTextBody
    class(BasicEmailInfo), pointer :: j_adminBasicEmailInfo
    class(BasicEmailInfo), pointer :: j_storeAdminBasicEmailInfo
    class(EmailInfo), pointer :: j_storeAdminEmailInfo
    class(EmailInfo), pointer :: j_adminEmailInfo
    class(UserEmailEventHandler), pointer :: j_adminUserEmailEventHandler
    class(UserEmailEventHandler), pointer :: j_storeAdminUserEmailEventHandler
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(AdminUserEmailEventHandlerSingletons), pointer :: jtemp4
    class(StoreAdminUserEmailEventHandlerSingletons), pointer :: jtemp5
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
            associate (jstatic_N74132 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74132%jm_contains_1(jtemp3%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3('Generated Static Pages Notification Email', this, 'email')
            end if
            end associate
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(this%f_storeName)
            j_adminEmailSubject = 'Generated Static Pages Email Notification'
            j_adminEmailTextBody = ('Generated static pages for store: ' // this%f_storeName)
            j_adminBasicEmailInfo => BasicEmailInfo_jcast(AdminEmailInfo_jnew_2(j_adminEmailSubject, j_adminEmailTextBody))
            j_storeAdminBasicEmailInfo => BasicEmailInfo_jcast(StoreEmailInfo_jnew_3(j_storeFrontInterface, j_adminEmailSubject, j_adminEmailTextBody))
            j_storeAdminEmailInfo => EmailInfo_jnew_1(j_storeAdminBasicEmailInfo)
            j_adminEmailInfo => EmailInfo_jnew_1(j_adminBasicEmailInfo)
            jtemp4 => AdminUserEmailEventHandlerSingletons_jm_getInstance_0()
            j_adminUserEmailEventHandler => jtemp4%jm_getInstance_2(this%f_abeClientInformation, UserEmailEventNameData_jstatic_STOREGENERATINGSTATICPAGES())
            jtemp5 => StoreAdminUserEmailEventHandlerSingletons_jm_getInstance_0()
            j_storeAdminUserEmailEventHandler => jtemp5%jm_getInstance_3(UserEmailEventNameData_jstatic_STOREGENERATINGSTATICPAGES(), this%f_abeClientInformation, j_storeFrontInterface)
            call j_storeAdminUserEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_STOREGENERATINGSTATICPAGES(), j_storeAdminEmailInfo)
            call j_adminUserEmailEventHandler%jm_receiveEmailInfo_2(UserEmailEventNameData_jstatic_STOREGENERATINGSTATICPAGES(), j_adminEmailInfo)
  end subroutine

  recursive function StaticPagesRequestHelper_jm_generateStaticPages_0(this) result(jresult)
    class(StaticPagesRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_contentType
    class(SearchRequest), pointer :: j_searchRequest
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(AcceptableResponseGenerator), pointer :: jtemp7
    class(ProductListingInterface), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp7 => AcceptableResponseGenerator_jm_getInstance_0()
            j_contentType = jtemp7%jm_get_1(this%f_request)
            j_searchRequest => SearchRequest_jnew_6(null(), this%f_searchParams, this%f_xslFile, j_contentType, this%jm_getPropertiesHashMap_0(), this%jm_getPageContext_0())
            jtemp8 => ProductListingFactory_jm_getInstance_1(j_searchRequest)
            j_success = jtemp8%jm_generateAll_1(this%f_storeName)
            call this%jm_email_0()
            associate (jstatic_N75339 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75339%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'generateStaticPages()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function StaticPagesRequestHelper_jm_makePublic_0(this) result(jresult)
    class(StaticPagesRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(AbPath), pointer :: j_fromAbPath
    class(AbPath), pointer :: j_toAbPath
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(StringUtil), pointer :: jtemp11
    class(AbPathData), pointer :: jtemp12
    class(StringUtil), pointer :: jtemp13
    class(FileUtil), pointer :: jtemp14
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
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(this%f_storeName)
            jtemp11 => StringUtil_jm_getInstance_0()
            j_fromAbPath => AbPath_jnew_2((j_storeFrontInterface%jm_getTestHtmlPath_0() // j_storeFrontInterface%jm_getStaticPath_0()), jtemp11%f_EMPTY_STRING)
            jtemp12 => AbPathData_jm_getInstance_0()
            jtemp13 => StringUtil_jm_getInstance_0()
            j_toAbPath => AbPath_jnew_2((((URLGLOBALS_jm_getWebappPath_0() // j_storeFrontInterface%jm_getName_0()) // jtemp12%f_SEPARATOR) // j_storeFrontInterface%jm_getStaticPath_0()), jtemp13%f_EMPTY_STRING)
            jtemp14 => FileUtil_jm_getInstance_0()
            call jtemp14%jm_copy_2(j_fromAbPath, j_toAbPath)
            j_success = 'Made Public'
            associate (jstatic_N76082 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76082%jm_contains_1(jtemp15%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'makePublic()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module StaticPagesRequestHelper_m

