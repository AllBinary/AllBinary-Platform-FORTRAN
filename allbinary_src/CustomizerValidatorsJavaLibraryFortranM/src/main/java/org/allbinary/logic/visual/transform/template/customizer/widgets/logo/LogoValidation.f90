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
! package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
module LogoValidation_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use StdUtil_m
  use HttpRequestUtil_m
  use LogUtil_m
  use Validation_m
  use FileData_m
  use AbPath_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use FileItem_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use LogoData_m
  use LogoImageFileUtil_m
  implicit none

  type, extends(Validation) :: LogoValidation
    class(LogUtil), pointer :: f_logUtil => null()
    class(FileItem), pointer :: f_logoFileItem => null()
    class(AbPath), pointer :: f_logoAbPath => null()
    character(len=:), allocatable :: f_logoFile
    logical :: f_isFile = .false.
  contains
    procedure :: jm_getFormData_1 => LogoValidation_jm_getFormData_1
    procedure :: jm_isValid_0 => LogoValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => LogoValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => LogoValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => LogoValidation_jm_toValidationInfoNode_1
    procedure :: jm_toHashMap_0 => LogoValidation_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => LogoValidation_jm_toXmlNode_1
    procedure :: jm_processLogoFile_0 => LogoValidation_jm_processLogoFile_0
  end type

  ! LogoValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: LogoValidation_jas_DomNodeInterface
    class(LogoValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => LogoValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function LogoValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogoValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogoValidation)
      jresult => object
    class is (LogoValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function LogoValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(LogoValidation), target :: object
    class(LogoValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'LogoValidation'
    jresult%jtarget => object
  end function

  recursive function LogoValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(LogoValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function LogoValidation_jnew_0() result(this)
    class(LogoValidation), pointer :: this
    allocate(this)
    this%jclass = 'LogoValidation'
    this%f_logoFile = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
        this%f_isFile = .false.
        this%f_logoAbPath => null()
        this%f_logoFile = null()
  end function

  recursive function LogoValidation_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(LogoValidation), pointer :: this
    class(Node), pointer :: jtemp1
    class(LogoData), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(Node), pointer :: jtemp4
    class(LogoData), pointer :: jtemp5
    allocate(this)
    this%jclass = 'LogoValidation'
    this%f_logoFile = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
        this%f_isFile = .false.
        jtemp2 => LogoData_jm_getInstance_0()
        jtemp1 => DomSearchHelper_jm_getNode_2(jtemp2%f_IMAGEPATH, j_node%jm_getChildNodes_0())
        jtemp3 => StringUtil_jm_getInstance_0()
        this%f_logoAbPath => AbPath_jnew_2(jtemp1%jm_getNodeValue_0(), jtemp3%f_EMPTY_STRING)
        jtemp5 => LogoData_jm_getInstance_0()
        jtemp4 => DomSearchHelper_jm_getNode_2(jtemp5%f_IMAGEFILENAME, j_node%jm_getChildNodes_0())
        this%f_logoFile = jtemp4%jm_getNodeValue_0()
  end function

  recursive function LogoValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(LogoValidation), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LogoValidation'
    this%f_logoFile = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
        this%f_isFile = .true.
        call this%jm_getFormData_1(j_hashMap)
  end function

  recursive subroutine LogoValidation_jm_getFormData_1(this, j_hashMap)
    class(LogoValidation), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(StringMaker), pointer :: j_stringBuffer
    class(LogoData), pointer :: jtemp6
    class(LogoData), pointer :: jtemp7
    class(StringUtil), pointer :: jtemp8
    class(HttpRequestUtil), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => LogoData_jm_getInstance_0()
        this%f_logoFileItem => FileItem_jcast(j_hashMap%jm_get_1(jtemp6%f_IMAGE))
        jtemp7 => LogoData_jm_getInstance_0()
        jtemp8 => StringUtil_jm_getInstance_0()
        this%f_logoAbPath => AbPath_jnew_2(JR_toString(j_hashMap%jm_get_1(jtemp7%f_IMAGEPATH)), jtemp8%f_EMPTY_STRING)
        if (associated(this%f_logoFileItem)) then
            jtemp9 => HttpRequestUtil_jm_getInstance_0()
            this%f_logoFile = jtemp9%jm_generateFileName_1(this%f_logoFileItem%jm_getName_0())
        end if
        associate (jstatic_N72160 => LogConfigTypes_jstatic_LOGGING())
        jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72160%jm_contains_1(jtemp10%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('HashMap: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_hashMap%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nLogoFileName: '))
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_logoFile)
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'getFormData()')
        end if
        end associate
  end subroutine

  recursive function LogoValidation_jm_isValid_0(this) result(jresult)
    class(LogoValidation), target :: this
    logical :: jresult
    logical :: j_valid
    class(FileData), pointer :: j_fileData
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(StringValidationUtil), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(StringValidationUtil), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    logical :: jsc_N73227
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_valid = .true.
            j_fileData => FileData_jm_getInstance_0()
            associate (jstatic_N72587 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72587%jm_contains_1(jtemp11%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('LogoValidation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jtemp12 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp12%jm_isValidRequired_3(this%f_logoAbPath%jm_toString_0(), 0, 512))) then
                associate (jstatic_N72768 => LogConfigTypes_jstatic_LOGGING())
                jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72768%jm_contains_1(jtemp13%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(('logoPath is invalid: ' // this%f_logoAbPath%jm_toString_0()), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp14 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp14%jm_isValidRequired_3(this%f_logoFile, j_fileData%f_MINLEN, j_fileData%f_MAXLEN))) then
                associate (jstatic_N73012 => LogConfigTypes_jstatic_LOGGING())
                jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73012%jm_contains_1(jtemp15%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(('logoFile is invalid: ' // this%f_logoFile), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            if (this%f_isFile) then
                if ((.not. associated(this%f_logoFileItem))) then
                    jresult = .false.
                    return
                end if
                jsc_N73227 = (this%f_logoFileItem%jm_getSize_0() > j_fileData%f_MAXIMAGEFILESIZE)
                if (.not. jsc_N73227) then
                    jsc_N73227 = (this%f_logoFileItem%jm_getSize_0() < j_fileData%f_MINIMAGEFILESIZE)
                end if
                if (jsc_N73227) then
                    associate (jstatic_N73327 => LogConfigTypes_jstatic_LOGGING())
                    jtemp16 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N73327%jm_contains_1(jtemp16%f_VIEW)) then
                        call this%f_logUtil%jm_putF_3(((('Image File Is Not The Right Size. ' // JR_intString(j_fileData%f_MINIMAGEFILESIZE)) // '< > ') // JR_intString(j_fileData%f_MAXIMAGEFILESIZE)), this, this%f_commonStrings%f_IS_VALID)
                    end if
                    end associate
                    jresult = .false.
                    return
                end if
            end if
            associate (jstatic_N73522 => LogConfigTypes_jstatic_LOGGING())
            jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73522%jm_contains_1(jtemp17%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Logo Validation: ' // JR_toString(j_valid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_valid
            return
  end function

  recursive function LogoValidation_jm_validationInfo_0(this) result(jresult)
    class(LogoValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp19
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
            jdiscardRef => j_stringBuffer%jm_append_1('Logo is not valid.')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function LogoValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(LogoValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function LogoValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(LogoValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function LogoValidation_jm_toHashMap_0(this) result(jresult)
    class(LogoValidation), target :: this
    class(HashMap), pointer :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp20
    class(LogoData), pointer :: jtemp21
    class(LogoData), pointer :: jtemp22
    class(LogoData), pointer :: jtemp23
    class(LogoData), pointer :: jtemp24
    class(LogoData), pointer :: jtemp25
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringUtil => StringUtil_jm_getInstance_0()
        jtemp20 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp20%jm_createHashMap_0()
        jtemp21 => LogoData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp21%f_IMAGE, j_stringUtil%f_EMPTY_STRING)
        if (.true.) then
            jtemp24 => LogoData_jm_getInstance_0()
            jdiscardRef => j_hashMap%jm_put_2(jtemp24%f_IMAGEPATH, this%f_logoAbPath%jm_toString_0())
            jtemp25 => LogoData_jm_getInstance_0()
            jdiscardRef => j_hashMap%jm_put_2(jtemp25%f_IMAGEFILENAME, this%f_logoFile)
        else
            jtemp22 => LogoData_jm_getInstance_0()
            jdiscardRef => j_hashMap%jm_put_2(jtemp22%f_IMAGEPATH, null())
            jtemp23 => LogoData_jm_getInstance_0()
            jdiscardRef => j_hashMap%jm_put_2(jtemp23%f_IMAGEFILENAME, this%f_logoFile)
        end if
        jresult => j_hashMap
        return
  end function

  recursive function LogoValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(LogoValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(LogoData), pointer :: jtemp26
        j_hashMap => this%jm_toHashMap_0()
        jtemp26 => LogoData_jm_getInstance_0()
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp26%f_NAME, j_hashMap)
        return
  end function

  recursive subroutine LogoValidation_jm_processLogoFile_0(this)
    class(LogoValidation), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp27
    class(LogoImageFileUtil), pointer :: jtemp28
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N74878 => LogConfigTypes_jstatic_LOGGING())
        jtemp27 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74878%jm_contains_1(jtemp27%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Processing logoFile: ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_logoAbPath%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_logoFile)
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'processLogoFile()')
        end if
        end associate
        jtemp28 => LogoImageFileUtil_jnew_2(this%f_logoAbPath, this%f_logoFile)
        call jtemp28%jm_saveFiles_1(this%f_logoFileItem)
  end subroutine
end module LogoValidation_m

function LogoValidation_jnew_0_jext() result(this)
  use LogoValidation_m, only: JObject, LogoValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => LogoValidation_jnew_0()
end function

