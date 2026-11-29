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
! package admin.tags
module QuoteRequestTag_m
  use JR_m
  use QuoteHelperFactory_m
  use QuoteRequestHelperFactory_m
  use StoreFrontData_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TableTag_m
  use String_m
  implicit none

  type, extends(TableTag) :: QuoteRequestTag
    character(len=:), allocatable :: f_storeName
  contains
    procedure :: jm_setStoreName_1 => QuoteRequestTag_jm_setStoreName_1
    procedure :: jm_email_0 => QuoteRequestTag_jm_email_0
    procedure :: jm_doStartTag_0 => QuoteRequestTag_jm_doStartTag_0
  end type


contains

  function QuoteRequestTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteRequestTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteRequestTag)
      jresult => object
    end select
  end function

  recursive function QuoteRequestTag_jnew_0() result(this)
    class(QuoteRequestTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'QuoteRequestTag'
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setTagHelperFactory_1(QuoteHelperFactory_jas_TagHelperFactoryInterface_jnew(QuoteHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(QuoteRequestHelperFactory_jas_TagHelperFactoryInterface_jnew(QuoteRequestHelperFactory_jnew_0()))
  end function

  recursive subroutine QuoteRequestTag_jm_setStoreName_1(this, j_storeName)
    class(QuoteRequestTag), target :: this
    character(len=*), intent(in) :: j_storeName
        this%f_storeName = j_storeName
  end subroutine

  recursive function QuoteRequestTag_jm_email_0(this) result(jresult)
    class(QuoteRequestTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(QuoteHelperFactory), pointer :: jtemp1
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
            jtemp1 => QuoteHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2('email', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function QuoteRequestTag_jm_doStartTag_0(this) result(jresult)
    class(QuoteRequestTag), target :: this
    integer(4) :: jresult
    class(HashMap), pointer :: jtemp3
    class(StoreFrontData), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (associated(this%jm_getCommand_0())) then
                jtemp4 => StoreFrontData_jm_getInstance_0()
                jtemp3 => this%jm_getPropertiesHashMap_0()
                jdiscardRef => jtemp3%jm_put_2(jtemp4%f_NAME, this%f_storeName)
                jtemp5 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp5, 'EMAIL') == 0)) then
                    jdiscardString = this%jm_email_0()
                    jresult = this%f_EVAL_BODY_INCLUDE
                    return
                else
                    jresult = this%TableTag%jm_doStartTag_0()
                    return
                end if
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module QuoteRequestTag_m

function QuoteRequestTag_jnew_0_jext() result(this)
  use QuoteRequestTag_m, only: JObject, QuoteRequestTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => QuoteRequestTag_jnew_0()
end function

