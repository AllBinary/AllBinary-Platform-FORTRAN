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
module WorkflowsValidationView_m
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
  use WorkFlowsView_m
  implicit none

  type, extends(WorkFlowsView) :: WorkflowsValidationView
  contains
    procedure :: jm_isValid_0 => WorkflowsValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => WorkflowsValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => WorkflowsValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => WorkflowsValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => WorkflowsValidationView_jm_getTransformInfoInterface_0
  end type

  ! WorkflowsValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: WorkflowsValidationView_jas_ValidationComponentInterface
    class(WorkflowsValidationView), pointer :: jtarget => null()
  end type


contains

  function WorkflowsValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkflowsValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkflowsValidationView)
      jresult => object
    class is (WorkflowsValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function WorkflowsValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(WorkflowsValidationView), target :: object
    class(WorkflowsValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'WorkflowsValidationView'
    jresult%jtarget => object
  end function

  recursive function WorkflowsValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(WorkflowsValidationView), pointer :: this
    allocate(this)
    this%jclass = 'WorkflowsValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function WorkflowsValidationView_jm_isValid_0(this) result(jresult)
    class(WorkflowsValidationView), target :: this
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

  recursive function WorkflowsValidationView_jm_validationInfo_0(this) result(jresult)
    class(WorkflowsValidationView), target :: this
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
            jdiscardRef => j_stringBuffer%jm_append_1('Please Contact Administrator')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function WorkflowsValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(WorkflowsValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function WorkflowsValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(WorkflowsValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function WorkflowsValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(WorkflowsValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%WorkFlowsView%jm_getTransformInfoInterface_0()
        return
  end function
end module WorkflowsValidationView_m

