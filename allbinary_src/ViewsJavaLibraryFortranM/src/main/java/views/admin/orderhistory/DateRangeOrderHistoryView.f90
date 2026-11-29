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
! package views.admin.orderhistory
module DateRangeOrderHistoryView_m
  use JR_m
  use Calendar_m
  use BasicArrayList_m
  use OrderData_m
  use OrderHistory_m
  use OrderHistoryData_m
  use OrderHistoryEntityFactory_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use GLOBALS2_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use TransformInfoInterface_m
  use TimeUtil_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use Boolean_m
  use OrderHistoryEntity_m
  use Long_m
  implicit none

  type, extends(HttpStoreComponentView) :: DateRangeOrderHistoryView
    character(len=:), allocatable :: f_VIEWALLORDERS
    character(len=:), allocatable :: f_VIEWORDERSINLASTHOUR
    character(len=:), allocatable :: f_VIEWORDERSINLASTDAY
    character(len=:), allocatable :: f_VIEWORDERSINLASTWEEK
    character(len=:), allocatable :: f_VIEWORDERSINLAST30DAYS
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_shipped
    character(len=:), allocatable :: f_partiallyShipped
    character(len=:), allocatable :: f_processing
    character(len=:), allocatable :: f_preprocessing
    character(len=:), allocatable :: f_cancelled
    character(len=:), allocatable :: f_dateType
    character(len=:), allocatable :: f_toDate
    character(len=:), allocatable :: f_fromDate
    character(len=:), allocatable :: f_fromYear
    character(len=:), allocatable :: f_fromMonth
    character(len=:), allocatable :: f_fromDay
    character(len=:), allocatable :: f_fromHour
    character(len=:), allocatable :: f_toYear
    character(len=:), allocatable :: f_toMonth
    character(len=:), allocatable :: f_toDay
    character(len=:), allocatable :: f_toHour
    character(len=:), allocatable :: f_command
    character(len=:), allocatable :: f_ON
    integer(4) :: f_MAXLEN = 0
  contains
    procedure :: jm_getFormData_0 => DateRangeOrderHistoryView_jm_getFormData_0
    procedure :: jm_addDomNodeInterfaces_0 => DateRangeOrderHistoryView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => DateRangeOrderHistoryView_jm_view_0
    procedure :: jm_toXmlNode_1 => DateRangeOrderHistoryView_jm_toXmlNode_1
    procedure :: jm_isValid_0 => DateRangeOrderHistoryView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => DateRangeOrderHistoryView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => DateRangeOrderHistoryView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => DateRangeOrderHistoryView_jm_validationInfo_0
    procedure :: jm_getTransformInfoInterface_0 => DateRangeOrderHistoryView_jm_getTransformInfoInterface_0
  end type

  ! DateRangeOrderHistoryView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: DateRangeOrderHistoryView_jas_ValidationComponentInterface
    class(DateRangeOrderHistoryView), pointer :: jtarget => null()
  end type

  ! DateRangeOrderHistoryView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: DateRangeOrderHistoryView_jas_DomNodeInterface
    class(DateRangeOrderHistoryView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => DateRangeOrderHistoryView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function DateRangeOrderHistoryView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DateRangeOrderHistoryView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DateRangeOrderHistoryView)
      jresult => object
    class is (DateRangeOrderHistoryView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    class is (DateRangeOrderHistoryView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function DateRangeOrderHistoryView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(DateRangeOrderHistoryView), target :: object
    class(DateRangeOrderHistoryView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'DateRangeOrderHistoryView'
    jresult%jtarget => object
  end function

  function DateRangeOrderHistoryView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(DateRangeOrderHistoryView), target :: object
    class(DateRangeOrderHistoryView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'DateRangeOrderHistoryView'
    jresult%jtarget => object
  end function

  recursive function DateRangeOrderHistoryView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(DateRangeOrderHistoryView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function DateRangeOrderHistoryView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(DateRangeOrderHistoryView), pointer :: this
    class(PageContext), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'DateRangeOrderHistoryView'
    this%f_VIEWALLORDERS = ''
    this%f_VIEWORDERSINLASTHOUR = ''
    this%f_VIEWORDERSINLASTDAY = ''
    this%f_VIEWORDERSINLASTWEEK = ''
    this%f_VIEWORDERSINLAST30DAYS = ''
    this%f_shipped = ''
    this%f_partiallyShipped = ''
    this%f_processing = ''
    this%f_preprocessing = ''
    this%f_cancelled = ''
    this%f_dateType = ''
    this%f_toDate = ''
    this%f_fromDate = ''
    this%f_fromYear = ''
    this%f_fromMonth = ''
    this%f_fromDay = ''
    this%f_fromHour = ''
    this%f_toYear = ''
    this%f_toMonth = ''
    this%f_toDay = ''
    this%f_toHour = ''
    this%f_command = ''
    this%f_ON = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_VIEWALLORDERS = 'View All'
    this%f_VIEWORDERSINLASTHOUR = 'Last Hour'
    this%f_VIEWORDERSINLASTDAY = 'Last Day'
    this%f_VIEWORDERSINLASTWEEK = 'Last Week'
    this%f_VIEWORDERSINLAST30DAYS = '30 Days'
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this%f_ON = 'on'
    this%f_MAXLEN = 15
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive subroutine DateRangeOrderHistoryView_jm_getFormData_0(this)
    class(DateRangeOrderHistoryView), target :: this
        this%f_dateType = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_DATETYPE())
        this%f_preprocessing = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_PREPROCESSINGNAME())
        this%f_shipped = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_SHIPPEDNAME())
        this%f_partiallyShipped = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_PARTIALLYSHIPPEDNAME())
        this%f_processing = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_PROCESSINGNAME())
        this%f_cancelled = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_CANCELLEDNAME())
        this%f_fromYear = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_FROMYEAR())
        this%f_fromMonth = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_FROMMONTH())
        this%f_fromDay = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_FROMDAY())
        this%f_fromHour = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_FROMHOUR())
        this%f_toYear = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_TOYEAR())
        this%f_toMonth = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_TOMONTH())
        this%f_toDay = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_TODAY())
        this%f_toHour = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_TOHOUR())
        this%f_command = this%f_request%jm_getParameter_1(GLOBALS2_jstatic_ADMINCOMMAND())
  end subroutine

  recursive subroutine DateRangeOrderHistoryView_jm_addDomNodeInterfaces_0(this)
    class(DateRangeOrderHistoryView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this))
  end subroutine

  recursive function DateRangeOrderHistoryView_jm_view_0(this) result(jresult)
    class(DateRangeOrderHistoryView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function

  recursive function DateRangeOrderHistoryView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(DateRangeOrderHistoryView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(Node), pointer :: j_node
    class(BasicArrayList), pointer :: j_orderHistoryVector
    integer(4) :: j_size
    class(OrderHistory), pointer :: j_orderHistory
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(OrderHistoryEntity), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(OrderHistoryEntity), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(OrderHistoryEntity), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(OrderHistoryEntity), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(OrderHistoryEntity), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    logical :: jsc_N77130
    logical :: jsc_N77632
    logical :: jsc_N78130
    logical :: jsc_N78628
    logical :: jsc_N79126
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N76776 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76776%jm_contains_1(jtemp3%f_VIEW)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Attempt to View orders in (fromDate=')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_fromDate)
                jdiscardRef => j_stringBuffer%jm_append_1(',toDate=')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_toDate)
                jdiscardRef => j_stringBuffer%jm_append_1(') and status')
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'view')
            end if
            end associate
            j_node => j_document%jm_createElement_1(OrderData_jstatic_ORDERS())
            jsc_N77130 = .true.
            if (jsc_N77130) then
                jsc_N77130 = (JR_compareTo(this%f_preprocessing, this%f_ON) == 0)
            end if
            if (jsc_N77130) then
                associate (jstatic_N77211 => LogConfigTypes_jstatic_LOGGING())
                jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77211%jm_contains_1(jtemp4%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Adding Preprocessing Orders', this, 'toXmlNode')
                end if
                end associate
                jtemp5 => OrderHistoryEntityFactory_jm_getInstance_0()
                j_orderHistoryVector => jtemp5%jm_getOrders_3(OrderHistoryData_jstatic_PREPROCESSING(), this%f_fromDate, this%f_toDate)
                j_size = j_orderHistoryVector%jm_size_0()
                j_index = 0
                do while ((j_index < j_size))
                    j_orderHistory => OrderHistory_jcast(j_orderHistoryVector%jm_get_1(j_index))
                    call j_node%jm_appendChild_1(j_orderHistory%jm_toXmlNode_1(j_document))
                    j_index = j_index + 1
                end do
            end if
            jsc_N77632 = .true.
            if (jsc_N77632) then
                jsc_N77632 = (JR_compareTo(this%f_shipped, this%f_ON) == 0)
            end if
            if (jsc_N77632) then
                associate (jstatic_N77713 => LogConfigTypes_jstatic_LOGGING())
                jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77713%jm_contains_1(jtemp6%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Adding Shipped Orders', this, 'toXmlNode')
                end if
                end associate
                jtemp7 => OrderHistoryEntityFactory_jm_getInstance_0()
                j_orderHistoryVector => jtemp7%jm_getOrders_3(OrderHistoryData_jstatic_SHIPPED(), this%f_fromDate, this%f_toDate)
                j_size = j_orderHistoryVector%jm_size_0()
                j_index = 0
                do while ((j_index < j_size))
                    j_orderHistory => OrderHistory_jcast(j_orderHistoryVector%jm_get_1(j_index))
                    call j_node%jm_appendChild_1(j_orderHistory%jm_toXmlNode_1(j_document))
                    j_index = j_index + 1
                end do
            end if
            jsc_N78130 = .true.
            if (jsc_N78130) then
                jsc_N78130 = (JR_compareTo(this%f_partiallyShipped, this%f_ON) == 0)
            end if
            if (jsc_N78130) then
                associate (jstatic_N78211 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78211%jm_contains_1(jtemp8%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Adding Partially Shipped Orders', this, 'toDomNode')
                end if
                end associate
                jtemp9 => OrderHistoryEntityFactory_jm_getInstance_0()
                j_orderHistoryVector => jtemp9%jm_getOrders_3(OrderHistoryData_jstatic_PARTIALLYSHIPPED(), this%f_fromDate, this%f_toDate)
                j_size = j_orderHistoryVector%jm_size_0()
                j_index = 0
                do while ((j_index < j_size))
                    j_orderHistory => OrderHistory_jcast(j_orderHistoryVector%jm_get_1(j_index))
                    call j_node%jm_appendChild_1(j_orderHistory%jm_toXmlNode_1(j_document))
                    j_index = j_index + 1
                end do
            end if
            jsc_N78628 = .true.
            if (jsc_N78628) then
                jsc_N78628 = (JR_compareTo(this%f_processing, this%f_ON) == 0)
            end if
            if (jsc_N78628) then
                associate (jstatic_N78709 => LogConfigTypes_jstatic_LOGGING())
                jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78709%jm_contains_1(jtemp10%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Adding Processing Orders', this, 'toXmlNode')
                end if
                end associate
                jtemp11 => OrderHistoryEntityFactory_jm_getInstance_0()
                j_orderHistoryVector => jtemp11%jm_getOrders_3(OrderHistoryData_jstatic_PROCESSING(), this%f_fromDate, this%f_toDate)
                j_size = j_orderHistoryVector%jm_size_0()
                j_index = 0
                do while ((j_index < j_size))
                    j_orderHistory => OrderHistory_jcast(j_orderHistoryVector%jm_get_1(j_index))
                    call j_node%jm_appendChild_1(j_orderHistory%jm_toXmlNode_1(j_document))
                    j_index = j_index + 1
                end do
            end if
            jsc_N79126 = .true.
            if (jsc_N79126) then
                jsc_N79126 = (JR_compareTo(this%f_cancelled, this%f_ON) == 0)
            end if
            if (jsc_N79126) then
                associate (jstatic_N79207 => LogConfigTypes_jstatic_LOGGING())
                jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N79207%jm_contains_1(jtemp12%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Adding Cancelled Orders', this, 'view')
                end if
                end associate
                jtemp13 => OrderHistoryEntityFactory_jm_getInstance_0()
                j_orderHistoryVector => jtemp13%jm_getOrders_3(OrderHistoryData_jstatic_CANCELLED(), this%f_fromDate, this%f_toDate)
                j_size = j_orderHistoryVector%jm_size_0()
                j_index = 0
                do while ((j_index < j_size))
                    j_orderHistory => OrderHistory_jcast(j_orderHistoryVector%jm_get_1(j_index))
                    call j_node%jm_appendChild_1(j_orderHistory%jm_toXmlNode_1(j_document))
                    j_index = j_index + 1
                end do
            end if
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_PREPROCESSINGNAME(), OrderHistoryData_jstatic_PREPROCESSING()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_PROCESSINGNAME(), OrderHistoryData_jstatic_PROCESSING()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_CANCELLEDNAME(), OrderHistoryData_jstatic_CANCELLED()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_PARTIALLYSHIPPEDNAME(), OrderHistoryData_jstatic_PARTIALLYSHIPPED()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_SHIPPEDNAME(), OrderHistoryData_jstatic_SHIPPED()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, GLOBALS2_jstatic_VIEWNAME(), GLOBALS2_jstatic_VIEW()))
            jresult => j_node
            return
  end function

  recursive function DateRangeOrderHistoryView_jm_isValid_0(this) result(jresult)
    class(DateRangeOrderHistoryView), target :: this
    logical :: jresult
    logical :: j_isValid
    class(Calendar), pointer :: j_calendar
    integer(8) :: j_currentTime
    character(len=:), allocatable :: j_rangeDate
    integer(8) :: j_thirtyDays
    integer(8) :: j_oneWeek
    integer(8) :: j_oneDay
    integer(8) :: j_oneHour
    integer(8) :: j_rangeDateLong
    character(len=:), allocatable :: j_time
    class(StringMaker), pointer :: j_stringBuffer
    class(TimeUtil), pointer :: jtemp15
    integer(8) :: jtemp16
    class(TimeUtil), pointer :: jtemp17
    integer(8) :: jtemp18
    class(StringUtil), pointer :: jtemp19
    integer(8) :: jtemp20
    integer(8) :: jtemp21
    integer(8) :: jtemp22
    integer(8) :: jtemp23
    integer(8) :: jtemp24
    integer(8) :: jtemp25
    integer(8) :: jtemp26
    integer(8) :: jtemp27
    class(StringValidationUtil), pointer :: jtemp28
    class(StringValidationUtil), pointer :: jtemp29
    class(LogConfigTypeFactory), pointer :: jtemp30
    class(LogConfigTypeFactory), pointer :: jtemp31
    logical :: jsc_N80392
    logical :: jsc_N80418
    logical :: jsc_N82151
    logical :: jsc_N82273
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_isValid = .true.
            jsc_N80392 = .false.
            if (.not. jsc_N80392) then
                jsc_N80418 = (JR_compareTo(this%f_dateType, OrderHistoryData_jstatic_TYPELONG()) /= 0)
                if (jsc_N80418) then
                    jsc_N80418 = (JR_compareTo(this%f_dateType, OrderHistoryData_jstatic_TYPECAESAR()) /= 0)
                end if
                jsc_N80392 = (jsc_N80418)
            end if
            if (jsc_N80392) then
                j_isValid = .false.
            end if
            if (.true.) then
                if ((JR_compareTo(this%f_dateType, OrderHistoryData_jstatic_TYPELONG()) == 0)) then
                    j_calendar => Calendar_jm_getInstance_0()
                    j_currentTime = j_calendar%jm_getTimeInMillis_0()
                    jtemp19 => StringUtil_jm_getInstance_0()
                    j_rangeDate = jtemp19%f_EMPTY_STRING
                    if ((JR_compareTo(this%f_command, this%f_VIEWORDERSINLASTHOUR) == 0)) then
                        j_oneHour = ((60_8 * 60_8) * 1000_8)
                        jtemp24 = j_oneHour
                        j_rangeDate = jtemp24%jm_toString_0()
                    else if ((JR_compareTo(this%f_command, this%f_VIEWORDERSINLASTDAY) == 0)) then
                        j_oneDay = (((24_8 * 60_8) * 60_8) * 1000_8)
                        jtemp23 = j_oneDay
                        j_rangeDate = jtemp23%jm_toString_0()
                    else if ((JR_compareTo(this%f_command, this%f_VIEWORDERSINLASTWEEK) == 0)) then
                        j_oneWeek = ((((7_8 * 24_8) * 60_8) * 60_8) * 1000_8)
                        jtemp22 = j_oneWeek
                        j_rangeDate = jtemp22%jm_toString_0()
                    else if ((JR_compareTo(this%f_command, this%f_VIEWORDERSINLAST30DAYS) == 0)) then
                        j_thirtyDays = ((((30_8 * 24_8) * 60_8) * 60_8) * 1000_8)
                        jtemp21 = j_thirtyDays
                        j_rangeDate = jtemp21%jm_toString_0()
                    else if ((JR_compareTo(this%f_command, this%f_VIEWALLORDERS) == 0)) then
                        jtemp20 = j_currentTime
                        j_rangeDate = jtemp20%jm_toString_0()
                    end if
                    jtemp25 = j_rangeDate
                    j_rangeDateLong = jtemp25%jm_longValue_0()
                    jtemp26 = (j_currentTime - j_rangeDateLong)
                    this%f_fromDate = jtemp26%jm_toString_0()
                    jtemp27 = j_currentTime
                    j_time = jtemp27%jm_toString_0()
                    this%f_toDate = j_time
                else if ((JR_compareTo(this%f_dateType, OrderHistoryData_jstatic_TYPECAESAR()) == 0)) then
                    j_calendar => Calendar_jm_getInstance_0()
                    jtemp15 => TimeUtil_jm_getInstance_0()
                    call jtemp15%jm_setCalendar_5(j_calendar, this%f_fromYear, this%f_fromMonth, this%f_fromDay, this%f_fromHour)
                    jtemp16 = j_calendar%jm_getTimeInMillis_0()
                    this%f_fromDate = jtemp16%jm_toString_0()
                    jtemp17 => TimeUtil_jm_getInstance_0()
                    call jtemp17%jm_setCalendar_5(j_calendar, this%f_toYear, this%f_toMonth, this%f_toDay, this%f_toHour)
                    jtemp18 = j_calendar%jm_getTimeInMillis_0()
                    this%f_toDate = jtemp18%jm_toString_0()
                end if
                jtemp28 => StringValidationUtil_jm_getInstance_0()
                jsc_N82151 = jtemp28%jm_isEmpty_1(this%f_toDate)
                if (.not. jsc_N82151) then
                    jsc_N82151 = (len(this%f_toDate) > this%f_MAXLEN)
                end if
                if (jsc_N82151) then
                    j_isValid = .false.
                end if
                jtemp29 => StringValidationUtil_jm_getInstance_0()
                jsc_N82273 = jtemp29%jm_isEmpty_1(this%f_fromDate)
                if (.not. jsc_N82273) then
                    jsc_N82273 = (len(this%f_fromDate) > this%f_MAXLEN)
                end if
                if (jsc_N82273) then
                    j_isValid = .false.
                end if
            end if
            associate (jstatic_N82405 => LogConfigTypes_jstatic_LOGGING())
            jtemp30 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N82405%jm_contains_1(jtemp30%f_VIEW)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Attempt to View orders in (fromDate=')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_fromDate)
                jdiscardRef => j_stringBuffer%jm_append_1(',toDate=')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_toDate)
                jdiscardRef => j_stringBuffer%jm_append_1(')')
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_isValid
            return
  end function

  recursive function DateRangeOrderHistoryView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(DateRangeOrderHistoryView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DateRangeOrderHistoryView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(DateRangeOrderHistoryView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DateRangeOrderHistoryView_jm_validationInfo_0(this) result(jresult)
    class(DateRangeOrderHistoryView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_result
    class(StringValidationUtil), pointer :: jtemp32
    class(StringValidationUtil), pointer :: jtemp33
    class(LogConfigTypeFactory), pointer :: jtemp34
    logical :: jsc_N83071
    logical :: jsc_N83097
    logical :: jsc_N83236
    logical :: jsc_N83352
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_result => StringMaker_jnew_0()
            jsc_N83071 = .false.
            if (.not. jsc_N83071) then
                jsc_N83097 = (JR_compareTo(this%f_dateType, OrderHistoryData_jstatic_TYPELONG()) /= 0)
                if (jsc_N83097) then
                    jsc_N83097 = (JR_compareTo(this%f_dateType, OrderHistoryData_jstatic_TYPECAESAR()) /= 0)
                end if
                jsc_N83071 = (jsc_N83097)
            end if
            if (jsc_N83071) then
                jdiscardRef => j_result%jm_append_1('DATETYPE not recognized')
            end if
            jtemp32 => StringValidationUtil_jm_getInstance_0()
            jsc_N83236 = jtemp32%jm_isEmpty_1(this%f_toDate)
            if (.not. jsc_N83236) then
                jsc_N83236 = (len(this%f_toDate) > this%f_MAXLEN)
            end if
            if (jsc_N83236) then
                jdiscardRef => j_result%jm_append_1('Invalid To Date')
            end if
            jtemp33 => StringValidationUtil_jm_getInstance_0()
            jsc_N83352 = jtemp33%jm_isEmpty_1(this%f_fromDate)
            if (.not. jsc_N83352) then
                jsc_N83352 = (len(this%f_fromDate) > this%f_MAXLEN)
            end if
            if (jsc_N83352) then
                jdiscardRef => j_result%jm_append_1('Invalid From Date')
            end if
            jresult = j_result%jm_toString_0()
            return
  end function

  recursive function DateRangeOrderHistoryView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(DateRangeOrderHistoryView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%HttpStoreComponentView%jm_getTransformInfoInterface_0()
        return
  end function
end module DateRangeOrderHistoryView_m

