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
module ShippingTag_m
  use JR_m
  use HashMap_m
  use ShippingHelperFactory_m
  use StoreFrontData_m
  use StdUtil_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use CustomTagSupport_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(CustomTagSupport) :: ShippingTag
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_command
    character(len=:), allocatable :: f_storeName
    class(HashMap), pointer :: f_propertiesHashMap => null()
  contains
    procedure :: jm_setCommand_1 => ShippingTag_jm_setCommand_1
    procedure :: jm_setStoreName_1 => ShippingTag_jm_setStoreName_1
    procedure :: jm_setShippingType_0 => ShippingTag_jm_setShippingType_0
    procedure :: jm_doStartTag_0 => ShippingTag_jm_doStartTag_0
  end type


contains

  function ShippingTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingTag)
      jresult => object
    end select
  end function

  recursive function ShippingTag_jnew_0() result(this)
    class(ShippingTag), pointer :: this
    allocate(this)
    this%jclass = 'ShippingTag'
    this%f_command = ''
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        continue
  end function

  recursive subroutine ShippingTag_jm_setCommand_1(this, j_command)
    class(ShippingTag), target :: this
    character(len=*), intent(in) :: j_command
        this%f_command = j_command
  end subroutine

  recursive subroutine ShippingTag_jm_setStoreName_1(this, j_value)
    class(ShippingTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeName = j_value
  end subroutine

  recursive function ShippingTag_jm_setShippingType_0(this) result(jresult)
    class(ShippingTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(ShippingHelperFactory), pointer :: jtemp1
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
            jtemp1 => ShippingHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('setShippingType', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function ShippingTag_jm_doStartTag_0(this) result(jresult)
    class(ShippingTag), target :: this
    integer(4) :: jresult
    class(StdUtil), pointer :: jtemp3
    class(StoreFrontData), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (.true.) then
                jtemp3 => StdUtil_jm_getInstance_0()
                this%f_propertiesHashMap => jtemp3%jm_createHashMap_0()
                jtemp4 => StoreFrontData_jm_getInstance_0()
                jdiscardRef => this%f_propertiesHashMap%jm_put_2(jtemp4%f_NAME, this%f_storeName)
                if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_SETSHIPPINGTYPE()) == 0)) then
                    jdiscardString = this%jm_setShippingType_0()
                end if
            end if
            jresult = CustomTagSupport_jstatic_SKIP_BODY()
            return
  end function
end module ShippingTag_m

function ShippingTag_jnew_0_jext() result(this)
  use ShippingTag_m, only: JObject, ShippingTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ShippingTag_jnew_0()
end function

