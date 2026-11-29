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
module StoreFrontTag_m
  use JR_m
  use HashMap_m
  use StoreFrontHelperFactory_m
  use StoreFrontData_m
  use StdUtil_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use CustomTagSupport_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Class_m
  implicit none

  type, extends(CustomTagSupport) :: StoreFrontTag
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_command
    character(len=:), allocatable :: f_storeName
    class(HashMap), pointer :: f_propertiesHashMap => null()
  contains
    procedure :: jm_setCommand_1 => StoreFrontTag_jm_setCommand_1
    procedure :: jm_setStoreName_1 => StoreFrontTag_jm_setStoreName_1
    procedure :: jm_getCurrentLocation_0 => StoreFrontTag_jm_getCurrentLocation_0
    procedure :: jm_getCurrentHomeLocation_0 => StoreFrontTag_jm_getCurrentHomeLocation_0
    procedure :: jm_doStartTag_0 => StoreFrontTag_jm_doStartTag_0
  end type


contains

  function StoreFrontTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontTag)
      jresult => object
    end select
  end function

  recursive function StoreFrontTag_jnew_0() result(this)
    class(StoreFrontTag), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontTag'
    this%f_command = ''
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        continue
  end function

  recursive subroutine StoreFrontTag_jm_setCommand_1(this, j_command)
    class(StoreFrontTag), target :: this
    character(len=*), intent(in) :: j_command
        this%f_command = j_command
  end subroutine

  recursive subroutine StoreFrontTag_jm_setStoreName_1(this, j_value)
    class(StoreFrontTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeName = j_value
  end subroutine

  recursive function StoreFrontTag_jm_getCurrentLocation_0(this) result(jresult)
    class(StoreFrontTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(StoreFrontHelperFactory), pointer :: jtemp1
    character(len=:), allocatable :: jtemp2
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
            jtemp1 => StoreFrontHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            jtemp2 = JR_className(j_anyType)
            j_method => jtemp2%jm_getMethod_2('getCurrentLocation', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function StoreFrontTag_jm_getCurrentHomeLocation_0(this) result(jresult)
    class(StoreFrontTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(StoreFrontHelperFactory), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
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
            jtemp4 => StoreFrontHelperFactory_jnew_0()
            j_anyType => jtemp4%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            jtemp5 = JR_className(j_anyType)
            j_method => jtemp5%jm_getMethod_2('getCurrentHomeLocation', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function StoreFrontTag_jm_doStartTag_0(this) result(jresult)
    class(StoreFrontTag), target :: this
    integer(4) :: jresult
    class(StdUtil), pointer :: jtemp7
    class(StoreFrontData), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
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
                jtemp7 => StdUtil_jm_getInstance_0()
                this%f_propertiesHashMap => jtemp7%jm_createHashMap_0()
                jtemp8 => StoreFrontData_jm_getInstance_0()
                jdiscardRef => this%f_propertiesHashMap%jm_put_2(jtemp8%f_NAME, this%f_storeName)
                if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_GETCURRENTLOCATION()) == 0)) then
                    jtemp10 => this%f_pageContext%jm_getOut_0()
                    call jtemp10%jm_print_1(this%jm_getCurrentLocation_0())
                else if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_GETCURRENTHOMELOCATION()) == 0)) then
                    jtemp9 => this%f_pageContext%jm_getOut_0()
                    call jtemp9%jm_print_1(this%jm_getCurrentHomeLocation_0())
                end if
            end if
            jresult = CustomTagSupport_jstatic_SKIP_BODY()
            return
  end function
end module StoreFrontTag_m

function StoreFrontTag_jnew_0_jext() result(this)
  use StoreFrontTag_m, only: JObject, StoreFrontTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StoreFrontTag_jnew_0()
end function

