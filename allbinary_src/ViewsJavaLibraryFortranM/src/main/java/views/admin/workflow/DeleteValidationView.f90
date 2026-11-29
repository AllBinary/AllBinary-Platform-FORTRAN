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
module DeleteValidationView_m
  use JR_m
  use WorkFlowEntityFactory_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use WorkFlowData_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use WorkFlowView_m
  use WorkFlowEntity_m
  use WeblisketSession_m
  implicit none

  type, extends(WorkFlowView) :: DeleteValidationView
    character(len=:), allocatable :: f_workFlowName
  contains
    procedure :: jm_isValid_0 => DeleteValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => DeleteValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => DeleteValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => DeleteValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => DeleteValidationView_jm_getTransformInfoInterface_0
  end type

  ! DeleteValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: DeleteValidationView_jas_ValidationComponentInterface
    class(DeleteValidationView), pointer :: jtarget => null()
  end type


contains

  function DeleteValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DeleteValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DeleteValidationView)
      jresult => object
    class is (DeleteValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function DeleteValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(DeleteValidationView), target :: object
    class(DeleteValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'DeleteValidationView'
    jresult%jtarget => object
  end function

  recursive function DeleteValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(DeleteValidationView), pointer :: this
    class(JObject), pointer :: jtemp1
    class(PageContext), pointer :: jtemp2
    class(WorkFlowData), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'DeleteValidationView'
    this%f_workFlowName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp3 => WorkFlowData_jm_getInstance_0()
        jtemp2 => this%jm_getPageContext_0()
        jtemp1 => jtemp2%jm_getRequest_0()
        this%f_workFlowName = jtemp1%jm_getParameter_1(jtemp3%f_NAME)
        associate (jstatic_N71029 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71029%jm_contains_1(jtemp4%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Name: ' // this%f_workFlowName), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function DeleteValidationView_jm_isValid_0(this) result(jresult)
    class(DeleteValidationView), target :: this
    logical :: jresult
    class(WorkFlowEntity), pointer :: jtemp5
    class(WorkFlowEntityFactory), pointer :: jtemp6
    class(WeblisketSession), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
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
            jtemp7 => this%jm_getWeblisketSession_0()
            jtemp6 => WorkFlowEntityFactory_jm_getInstance_0()
            jtemp5 => jtemp6%jm_create2_0()
            if ((.not. associated(jtemp5%jm_get_2(this%f_workFlowName, jtemp7%jm_getStoreName_0())))) then
                associate (jstatic_N71351 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N71351%jm_contains_1(jtemp8%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('WorkFlow does not exist.', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jresult = .true.
            return
  end function

  recursive function DeleteValidationView_jm_validationInfo_0(this) result(jresult)
    class(DeleteValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(WorkFlowEntity), pointer :: jtemp10
    class(WorkFlowEntityFactory), pointer :: jtemp11
    class(WeblisketSession), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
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
            jtemp12 => this%jm_getWeblisketSession_0()
            jtemp11 => WorkFlowEntityFactory_jm_getInstance_0()
            jtemp10 => jtemp11%jm_create2_0()
            if ((.not. associated(jtemp10%jm_get_2(this%f_workFlowName, jtemp12%jm_getStoreName_0())))) then
                associate (jstatic_N71899 => LogConfigTypes_jstatic_LOGGING())
                jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N71899%jm_contains_1(jtemp13%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('WorkFlow does not exist.', this, 'validationInfo()')
                end if
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1('WorkFlow does not exist<br />')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function DeleteValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(DeleteValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DeleteValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(DeleteValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DeleteValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(DeleteValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%WorkFlowView%jm_getTransformInfoInterface_0()
        return
  end function
end module DeleteValidationView_m

