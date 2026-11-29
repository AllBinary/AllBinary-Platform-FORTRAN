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
module AddValidationView_m
  use JR_m
  use WorkFlowEntityFactory_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use NewWorkFlowFactory_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use WorkFlowView_m
  use WorkFlowEntity_m
  implicit none

  type, extends(WorkFlowView) :: AddValidationView
  contains
    procedure :: jm_isValid_0 => AddValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => AddValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => AddValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => AddValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => AddValidationView_jm_getTransformInfoInterface_0
  end type

  ! AddValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: AddValidationView_jas_ValidationComponentInterface
    class(AddValidationView), pointer :: jtarget => null()
  end type


contains

  function AddValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AddValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AddValidationView)
      jresult => object
    class is (AddValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function AddValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(AddValidationView), target :: object
    class(AddValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AddValidationView'
    jresult%jtarget => object
  end function

  recursive function AddValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AddValidationView), pointer :: this
    class(NewWorkFlowFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'AddValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
        continue ! super()
        jtemp1 => NewWorkFlowFactory_jm_getInstance_0()
        this%f_workFlowInterface => jtemp1%jm_getInstance_3(this%f_abeClientInformation, this%jm_getPropertiesHashMap_0(), this%jm_getPageContext_0())
  end function

  recursive function AddValidationView_jm_isValid_0(this) result(jresult)
    class(AddValidationView), target :: this
    logical :: jresult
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
            jresult = .true.
            return
  end function

  recursive function AddValidationView_jm_validationInfo_0(this) result(jresult)
    class(AddValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(WorkFlowEntity), pointer :: jtemp3
    class(WorkFlowEntityFactory), pointer :: jtemp4
    class(TransformInfoInterface), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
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
            jtemp5 => this%jm_getTransformInfoInterface_0()
            jtemp4 => WorkFlowEntityFactory_jm_getInstance_0()
            jtemp3 => jtemp4%jm_create2_0()
            if (associated(jtemp3%jm_get_2(this%f_workFlowInterface%jm_getName_0(), jtemp5%jm_getStoreName_0()))) then
                associate (jstatic_N72287 => LogConfigTypes_jstatic_LOGGING())
                jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72287%jm_contains_1(jtemp6%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Workflow already exist', this, 'validationInfo()')
                end if
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1('The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function AddValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(AddValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(AddValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(AddValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%WorkFlowView%jm_getTransformInfoInterface_0()
        return
  end function
end module AddValidationView_m

