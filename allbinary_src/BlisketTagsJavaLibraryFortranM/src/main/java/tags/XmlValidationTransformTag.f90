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
! package tags
module XmlValidationTransformTag_m
  use JR_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use TransformTag_m
  implicit none

  type, extends(TransformTag) :: XmlValidationTransformTag
  contains
    procedure :: jm_isValid_0 => XmlValidationTransformTag_jm_isValid_0
    procedure :: jm_doStartTag_0 => XmlValidationTransformTag_jm_doStartTag_0
  end type


contains

  function XmlValidationTransformTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlValidationTransformTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlValidationTransformTag)
      jresult => object
    end select
  end function

  recursive function XmlValidationTransformTag_jnew_0() result(this)
    class(XmlValidationTransformTag), pointer :: this
    allocate(this)
    this%jclass = 'XmlValidationTransformTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function XmlValidationTransformTag_jm_isValid_0(this) result(jresult)
    class(XmlValidationTransformTag), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    logical :: j_result
    class(JObject), pointer :: jtemp1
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
            jtemp1 => this%jm_getHelper_0()
            j_helperClass = JR_className(jtemp1)
            j_method => j_helperClass%jm_getMethod_2(this%f_commonStrings%f_IS_VALID, null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(this%jm_getHelper_0(), null()))
            jresult = j_result
            return
  end function

  recursive function XmlValidationTransformTag_jm_doStartTag_0(this) result(jresult)
    class(XmlValidationTransformTag), target :: this
    integer(4) :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_setHelper_0()
            if (this%jm_isValid_0()) then
                jdiscardInt = this%TransformTag%jm_doStartTag_0()
                jresult = this%f_EVAL_BODY_INCLUDE
                return
            else
                jdiscardInt = this%TransformTag%jm_doStartTag_0()
                jresult = this%f_SKIP_BODY
                return
            end if
  end function
end module XmlValidationTransformTag_m

function XmlValidationTransformTag_jnew_0_jext() result(this)
  use XmlValidationTransformTag_m, only: JObject, XmlValidationTransformTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => XmlValidationTransformTag_jnew_0()
end function

