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
module NewView_m
  use JR_m
  use DynamicObjectData_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use NewWorkFlowFactory_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use WorkFlowView_m
  implicit none

  type, extends(WorkFlowView) :: NewView
  contains
    procedure :: jm_isValid_0 => NewView_jm_isValid_0
    procedure :: jm_validationInfo_0 => NewView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => NewView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => NewView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => NewView_jm_getTransformInfoInterface_0
  end type

  ! NewView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: NewView_jas_ValidationComponentInterface
    class(NewView), pointer :: jtarget => null()
  end type


contains

  function NewView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewView)
      jresult => object
    class is (NewView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function NewView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(NewView), target :: object
    class(NewView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NewView'
    jresult%jtarget => object
  end function

  recursive function NewView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(NewView), pointer :: this
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(NewWorkFlowFactory), pointer :: jtemp1
    class(HashMap), pointer :: jtemp2
    allocate(this)
    this%jclass = 'NewView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
        continue ! super()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
        jtemp2 => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
        jtemp1 => NewWorkFlowFactory_jm_getInstance_0()
        this%f_workFlowInterface => jtemp1%jm_getInstance_2(this%f_abeClientInformation, JR_toString(jtemp2%jm_get_1(DynamicObjectData_jstatic_NAME())))
  end function

  recursive function NewView_jm_isValid_0(this) result(jresult)
    class(NewView), target :: this
    logical :: jresult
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
            jresult = .true.
            return
  end function

  recursive function NewView_jm_validationInfo_0(this) result(jresult)
    class(NewView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Please Contact Administrator')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function NewView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(NewView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(NewView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(NewView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%WorkFlowView%jm_getTransformInfoInterface_0()
        return
  end function
end module NewView_m

