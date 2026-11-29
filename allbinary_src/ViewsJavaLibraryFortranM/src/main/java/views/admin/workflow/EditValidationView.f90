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
module EditValidationView_m
  use JR_m
  use WorkFlowEntityFactory_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use WorkFlowData_m
  use StringMaker_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use WorkFlowView_m
  use WorkFlowEntity_m
  implicit none

  type, extends(WorkFlowView) :: EditValidationView
    character(len=:), allocatable :: f_workFlowName
  contains
    procedure :: jm_isValid_0 => EditValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => EditValidationView_jm_getTransformInfoInterface_0
  end type

  ! EditValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditValidationView_jas_ValidationComponentInterface
    class(EditValidationView), pointer :: jtarget => null()
  end type


contains

  function EditValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditValidationView)
      jresult => object
    class is (EditValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(EditValidationView), target :: object
    class(EditValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditValidationView'
    jresult%jtarget => object
  end function

  recursive function EditValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditValidationView), pointer :: this
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(JObject), pointer :: jtemp1
    class(PageContext), pointer :: jtemp2
    class(WorkFlowData), pointer :: jtemp3
    allocate(this)
    this%jclass = 'EditValidationView'
    this%f_workFlowName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
        jtemp3 => WorkFlowData_jm_getInstance_0()
        jtemp2 => j_httpTransformInfoInterface%jm_getPageContext_0()
        jtemp1 => jtemp2%jm_getRequest_0()
        this%f_workFlowName = jtemp1%jm_getParameter_1(jtemp3%f_NAME)
  end function

  recursive function EditValidationView_jm_isValid_0(this) result(jresult)
    class(EditValidationView), target :: this
    logical :: jresult
    class(WorkFlowEntity), pointer :: jtemp4
    class(WorkFlowEntityFactory), pointer :: jtemp5
    class(TransformInfoInterface), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (.false.) then
                jresult = .false.
                return
            end if
            jtemp6 => this%jm_getTransformInfoInterface_0()
            jtemp5 => WorkFlowEntityFactory_jm_getInstance_0()
            jtemp4 => jtemp5%jm_create2_0()
            if ((.not. associated(jtemp4%jm_get_2(this%f_workFlowName, jtemp6%jm_getStoreName_0())))) then
                associate (jstatic_N72127 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72127%jm_contains_1(jtemp7%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('WorkFlow does not exist.', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jresult = .true.
            return
  end function

  recursive function EditValidationView_jm_validationInfo_0(this) result(jresult)
    class(EditValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(WorkFlowEntity), pointer :: jtemp9
    class(WorkFlowEntityFactory), pointer :: jtemp10
    class(TransformInfoInterface), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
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
            if (.false.) then
                jdiscardRef => j_stringBuffer%jm_append_1('WorkFlow name is invalid<br />')
            end if
            jtemp11 => this%jm_getTransformInfoInterface_0()
            jtemp10 => WorkFlowEntityFactory_jm_getInstance_0()
            jtemp9 => jtemp10%jm_create2_0()
            if ((.not. associated(jtemp9%jm_get_2(this%f_workFlowName, jtemp11%jm_getStoreName_0())))) then
                associate (jstatic_N72675 => LogConfigTypes_jstatic_LOGGING())
                jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72675%jm_contains_1(jtemp12%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('WorkFlow does not exist.', this, 'validationInfo()')
                end if
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1('WorkFlow does not exist<br />')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function EditValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%WorkFlowView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditValidationView_m

