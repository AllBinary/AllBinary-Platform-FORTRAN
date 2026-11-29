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
! package views.admin.user
module DeleteValidationUserView_m
  use JR_m
  use HashMap_m
  use UserName_m
  use UserEntityFactory_m
  use RequestParams_m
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
  use UserEntity_m
  implicit none

  type, extends(UserView) :: DeleteValidationUserView
    character(len=:), allocatable :: f_userName
  contains
    procedure :: jm_isValid_0 => DeleteValidationUserView_jm_isValid_0
    procedure :: jm_validationInfo_0 => DeleteValidationUserView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => DeleteValidationUserView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => DeleteValidationUserView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => DeleteValidationUserView_jm_getTransformInfoInterface_0
  end type

  ! DeleteValidationUserView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: DeleteValidationUserView_jas_ValidationComponentInterface
    class(DeleteValidationUserView), pointer :: jtarget => null()
  end type


contains

  function DeleteValidationUserView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DeleteValidationUserView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DeleteValidationUserView)
      jresult => object
    class is (DeleteValidationUserView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function DeleteValidationUserView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(DeleteValidationUserView), target :: object
    class(DeleteValidationUserView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'DeleteValidationUserView'
    jresult%jtarget => object
  end function

  recursive function DeleteValidationUserView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(DeleteValidationUserView), pointer :: this
    class(HttpServletRequest), pointer :: j_httpServletRequest
    class(HashMap), pointer :: j_hashMap
    class(PageContext), pointer :: jtemp1
    class(RequestParams), pointer :: jtemp2
    class(UserName), pointer :: jtemp3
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
    this%jclass = 'DeleteValidationUserView'
    this%f_userName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        j_httpServletRequest => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
        jtemp2 => RequestParams_jnew_1(j_httpServletRequest)
        j_hashMap => jtemp2%jm_toHashMap_0()
        jtemp3 => UserName_jnew_1(j_hashMap)
        this%f_userName = jtemp3%jm_get_0()
        associate (jstatic_N71720 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71720%jm_contains_1(jtemp4%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('User Name: ' // this%f_userName), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function DeleteValidationUserView_jm_isValid_0(this) result(jresult)
    class(DeleteValidationUserView), target :: this
    logical :: jresult
    class(UserName), pointer :: jtemp5
    class(UserEntity), pointer :: jtemp6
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
            jtemp5 => UserName_jm_getInstance_0()
            if (JR_same(jtemp5%jm_isValid_1(this%f_userName), .true.)) then
                jtemp6 => UserEntityFactory_jm_getInstance_0()
                this%f_user => jtemp6%jm_getUser_1(this%f_userName)
                if ((.not. associated(this%f_user))) then
                    jresult = .false.
                    return
                end if
            else
                jresult = .false.
                return
            end if
            jresult = .true.
            return
  end function

  recursive function DeleteValidationUserView_jm_validationInfo_0(this) result(jresult)
    class(DeleteValidationUserView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(UserName), pointer :: jtemp8
    class(UserEntity), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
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
            jtemp8 => UserName_jm_getInstance_0()
            if (JR_same(jtemp8%jm_isValid_1(this%f_userName), .true.)) then
                jtemp9 => UserEntityFactory_jm_getInstance_0()
                this%f_user => jtemp9%jm_getUser_1(this%f_userName)
                if ((.not. associated(this%f_user))) then
                    jdiscardRef => j_stringBuffer%jm_append_1('User does not exist.<br />')
                end if
            else
                jdiscardRef => j_stringBuffer%jm_append_1('User Name is not valid.<br />')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function DeleteValidationUserView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(DeleteValidationUserView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DeleteValidationUserView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(DeleteValidationUserView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DeleteValidationUserView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(DeleteValidationUserView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%UserView%jm_getTransformInfoInterface_0()
        return
  end function
end module DeleteValidationUserView_m

