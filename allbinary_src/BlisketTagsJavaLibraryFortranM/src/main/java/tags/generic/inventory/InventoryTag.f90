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
! package tags.generic.inventory
module InventoryTag_m
  use JR_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use InventoryHelperFactory_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: InventoryTag
  contains
    procedure :: jm_search_0 => InventoryTag_jm_search_0
    procedure :: jm_viewSummary_0 => InventoryTag_jm_viewSummary_0
    procedure :: jm_doStartTag_0 => InventoryTag_jm_doStartTag_0
  end type


contains

  function InventoryTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryTag)
      jresult => object
    end select
  end function

  recursive function InventoryTag_jnew_0() result(this)
    class(InventoryTag), pointer :: this
    allocate(this)
    this%jclass = 'InventoryTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive subroutine InventoryTag_jm_search_0(this)
    class(InventoryTag), target :: this
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(InventoryHelperFactory), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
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
            jtemp1 => InventoryHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('search', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jtemp2 => this%f_pageContext%jm_getOut_0()
            call jtemp2%jm_print_1(j_result)
  end subroutine

  recursive subroutine InventoryTag_jm_viewSummary_0(this)
    class(InventoryTag), target :: this
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(InventoryHelperFactory), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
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
            jtemp7 => InventoryHelperFactory_jnew_0()
            j_anyType => jtemp7%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2('viewSummary', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jtemp8 => this%f_pageContext%jm_getOut_0()
            call jtemp8%jm_print_1(j_result)
  end subroutine

  recursive function InventoryTag_jm_doStartTag_0(this) result(jresult)
    class(InventoryTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp13
    character(len=:), allocatable :: jtemp14
    character(len=:), allocatable :: jtemp15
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
                jtemp13 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp13, GLOBALS2_jstatic_SEARCH()) == 0)) then
                    call this%jm_setName_1('Basic Search Inventory View')
                    call this%jm_setObjectFile_1('views.generic.inventory.AutoSearchValidationInventoryView')
                    call this%jm_search_0()
                    jresult = StoreValidationTransformTag_jstatic_EVAL_BODY_INCLUDE()
                    return
                else
                    jtemp14 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp14, GLOBALS2_jstatic_VIEWSUMMARY()) == 0)) then
                    call this%jm_setName_1('Basic Inventory View')
                    call this%jm_setObjectFile_1('views.generic.inventory.AutoValidationInventoryView')
                    call this%jm_viewSummary_0()
                    jresult = StoreValidationTransformTag_jstatic_EVAL_BODY_INCLUDE()
                    return
                else
                    jtemp15 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp15, GLOBALS2_jstatic_VIEW()) == 0)) then
                    call this%jm_setName_1('Basic Inventory View')
                    call this%jm_setObjectFile_1('views.generic.inventory.AutoValidationInventoryView')
                    jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                    return
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                end if
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module InventoryTag_m

function InventoryTag_jnew_0_jext() result(this)
  use InventoryTag_m, only: JObject, InventoryTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InventoryTag_jnew_0()
end function

