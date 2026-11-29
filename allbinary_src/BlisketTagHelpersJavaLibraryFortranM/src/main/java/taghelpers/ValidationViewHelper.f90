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
! package taghelpers
module ValidationViewHelper_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use ViewHelper_m
  implicit none

  type, extends(ViewHelper) :: ValidationViewHelper
    class(ValidationComponentInterface), pointer :: f_viewInterface => null()
  contains
    procedure :: jm_isValid_0 => ValidationViewHelper_jm_isValid_0
    procedure :: jm_validationInfo_0 => ValidationViewHelper_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => ValidationViewHelper_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => ValidationViewHelper_jm_toValidationInfoNode_1
  end type

  ! ValidationViewHelper used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: ValidationViewHelper_jas_ValidationComponentInterface
    class(ValidationViewHelper), pointer :: jtarget => null()
  end type


contains

  function ValidationViewHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ValidationViewHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ValidationViewHelper)
      jresult => object
    class is (ValidationViewHelper_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function ValidationViewHelper_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(ValidationViewHelper), target :: object
    class(ValidationViewHelper_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ValidationViewHelper'
    jresult%jtarget => object
  end function

  recursive function ValidationViewHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(ValidationViewHelper), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ValidationViewHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_viewInterface => ValidationComponentInterface_jcast(this%jm_getViewObject_0())
        associate (jstatic_N69458 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69458%jm_contains_1(jtemp1%f_TAGHELPER)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function ValidationViewHelper_jm_isValid_0(this) result(jresult)
    class(ValidationViewHelper), target :: this
    logical :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp2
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
            associate (jstatic_N69665 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69665%jm_contains_1(jtemp2%f_TAGHELPER)) then
                call this%f_logUtil%jm_putF_3('Started', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = this%f_viewInterface%jm_isValid_0()
            return
  end function

  recursive function ValidationViewHelper_jm_validationInfo_0(this) result(jresult)
    class(ValidationViewHelper), target :: this
    character(len=:), allocatable :: jresult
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
            jresult = this%f_viewInterface%jm_validationInfo_0()
            return
  end function

  recursive function ValidationViewHelper_jm_toValidationInfoDoc_0(this) result(jresult)
    class(ValidationViewHelper), target :: this
    class(Document), pointer :: jresult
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
            jresult => this%f_viewInterface%jm_toValidationInfoDoc_0()
            return
  end function

  recursive function ValidationViewHelper_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(ValidationViewHelper), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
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
            jresult => this%f_viewInterface%jm_toValidationInfoNode_1(j_document)
            return
  end function
end module ValidationViewHelper_m

