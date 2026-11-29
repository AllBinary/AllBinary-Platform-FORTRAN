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
! package views.admin.workflow
module UpdateView_m
  use JR_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use WorkFlowView_m
  implicit none

  type, extends(WorkFlowView) :: UpdateView
  contains
    procedure :: jm_isValid_0 => UpdateView_jm_isValid_0
    procedure :: jm_validationInfo_0 => UpdateView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => UpdateView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => UpdateView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => UpdateView_jm_getTransformInfoInterface_0
  end type

  ! UpdateView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: UpdateView_jas_ValidationComponentInterface
    class(UpdateView), pointer :: jtarget => null()
  end type


contains

  function UpdateView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpdateView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpdateView)
      jresult => object
    class is (UpdateView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function UpdateView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(UpdateView), target :: object
    class(UpdateView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UpdateView'
    jresult%jtarget => object
  end function

  recursive function UpdateView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UpdateView), pointer :: this
    allocate(this)
    this%jclass = 'UpdateView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function UpdateView_jm_isValid_0(this) result(jresult)
    class(UpdateView), target :: this
    logical :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = .true.
            return
  end function

  recursive function UpdateView_jm_validationInfo_0(this) result(jresult)
    class(UpdateView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function UpdateView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(UpdateView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(UpdateView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(UpdateView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%WorkFlowView%jm_getTransformInfoInterface_0()
        return
  end function
end module UpdateView_m

