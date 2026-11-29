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
module QuoteRequestHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use QuoteRequest_m
  use QuoteRequestEntityFactory_m
  use WeblisketSession_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use ModifyTable_m
  use QuoteRequestEntity_m
  implicit none

  type, extends(ModifyTable) :: QuoteRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(QuoteRequest), pointer :: f_quoteRequest => null()
  contains
    procedure :: jm_isValid_0 => QuoteRequestHelper_jm_isValid_0
    procedure :: jm_validationInfo_0 => QuoteRequestHelper_jm_validationInfo_0
    procedure :: jm_insert_0 => QuoteRequestHelper_jm_insert_0
    procedure :: jm_update_0 => QuoteRequestHelper_jm_update_0
    procedure :: jm_delete_0 => QuoteRequestHelper_jm_delete_0
  end type


contains

  function QuoteRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteRequestHelper)
      jresult => object
    end select
  end function

  recursive function QuoteRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(QuoteRequestHelper), pointer :: this
    class(HttpServletRequest), pointer :: j_request
    character(len=:), allocatable :: j_storeName
    class(StoreFrontData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'QuoteRequestHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        j_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
        this%f_quoteRequest => QuoteRequest_jnew_2(this%f_weblisketSession%jm_getUserName_0(), j_request)
        jtemp1 => StoreFrontData_jm_getInstance_0()
        j_storeName = JR_toString(j_hashMap%jm_get_1(jtemp1%f_NAME))
        if (.true.) then
            this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
        end if
  end function

  recursive function QuoteRequestHelper_jm_isValid_0(this) result(jresult)
    class(QuoteRequestHelper), target :: this
    logical :: jresult
        jresult = this%f_quoteRequest%jm_isValid_0()
        return
  end function

  recursive function QuoteRequestHelper_jm_validationInfo_0(this) result(jresult)
    class(QuoteRequestHelper), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_quoteRequest%jm_validationInfo_0()
        return
  end function

  recursive function QuoteRequestHelper_jm_insert_0(this) result(jresult)
    class(QuoteRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(BasicArrayList), pointer :: j_values
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(QuoteRequestEntity), pointer :: jtemp2
    class(QuoteRequestEntityFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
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
            j_values => this%f_quoteRequest%jm_toVector_0()
            jtemp3 => QuoteRequestEntityFactory_jm_getInstance_0()
            jtemp2 => jtemp3%jm_getQuoteRequestEntityInstance_0()
            call jtemp2%jm_insert_1(j_values)
            j_success = 'New QuoteRequest Successfully added to the QuoteRequest Table'
            associate (jstatic_N72347 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72347%jm_contains_1(jtemp4%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'add()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function QuoteRequestHelper_jm_update_0(this) result(jresult)
    class(QuoteRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(HashMap), pointer :: j_values
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(QuoteRequestEntity), pointer :: jtemp6
    class(QuoteRequestEntityFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_values => this%f_quoteRequest%jm_toHashMap_0()
            jtemp7 => QuoteRequestEntityFactory_jm_getInstance_0()
            jtemp6 => jtemp7%jm_getQuoteRequestEntityInstance_0()
            call jtemp6%jm_update_2(this%f_quoteRequest%jm_getUserName_0(), j_values)
            j_success = 'New QuoteRequest Successfully updated'
            associate (jstatic_N72842 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72842%jm_contains_1(jtemp8%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function QuoteRequestHelper_jm_delete_0(this) result(jresult)
    class(QuoteRequestHelper), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_NOT_IMPLEMENTED
        return
  end function
end module QuoteRequestHelper_m

