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
! package views.generic.user
module EditValidationView_m
  use JR_m
  use UserName_m
  use UserEntityFactory_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use UserView_m
  use WeblisketSession_m
  use UserEntity_m
  implicit none

  type, extends(UserView) :: EditValidationView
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
    allocate(this)
    this%jclass = 'EditValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function EditValidationView_jm_isValid_0(this) result(jresult)
    class(EditValidationView), target :: this
    logical :: jresult
    class(UserName), pointer :: jtemp1
    class(WeblisketSession), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(UserEntity), pointer :: jtemp4
    class(WeblisketSession), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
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
            jtemp2 => this%jm_getWeblisketSession_0()
            jtemp1 => UserName_jm_getInstance_0()
            if (JR_same(jtemp1%jm_isValid_1(jtemp2%jm_getUserName_0()), .false.)) then
                associate (jstatic_N72249 => LogConfigTypes_jstatic_LOGGING())
                jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72249%jm_contains_1(jtemp3%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Failed to validate username', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp5 => this%jm_getWeblisketSession_0()
            jtemp4 => UserEntityFactory_jm_getInstance_0()
            this%f_user => jtemp4%jm_getUser_1(jtemp5%jm_getUserName_0())
            if ((.not. associated(this%f_user))) then
                associate (jstatic_N72479 => LogConfigTypes_jstatic_LOGGING())
                jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72479%jm_contains_1(jtemp6%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('User does not exist', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            if (JR_same(this%f_user%jm_isValid_0(), .false.)) then
                associate (jstatic_N72664 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72664%jm_contains_1(jtemp7%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('User exists but is invalid - Probably manually modified', this, this%f_commonStrings%f_IS_VALID)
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
    class(UserName), pointer :: jtemp9
    class(WeblisketSession), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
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
            jtemp10 => this%jm_getWeblisketSession_0()
            jtemp9 => UserName_jm_getInstance_0()
            if (JR_same(jtemp9%jm_isValid_1(jtemp10%jm_getUserName_0()), .false.)) then
                associate (jstatic_N73149 => LogConfigTypes_jstatic_LOGGING())
                jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73149%jm_contains_1(jtemp11%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Failed to validate username', this, 'validationInfo()')
                end if
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1('Session User Name is not valid - Your session data has been logged!')
            end if
            if ((.not. associated(this%f_user))) then
                associate (jstatic_N73305 => LogConfigTypes_jstatic_LOGGING())
                jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73305%jm_contains_1(jtemp12%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('User does not exist', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1('User profile does not exist - Your session data has been logged!')
            end if
            if (JR_same(this%f_user%jm_isValid_0(), .false.)) then
                associate (jstatic_N73497 => LogConfigTypes_jstatic_LOGGING())
                jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73497%jm_contains_1(jtemp13%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('User exists but is invalid - Probably manually modified', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_user%jm_validationInfo_0())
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
        jresult => this%UserView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditValidationView_m

