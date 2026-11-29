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
! package org.allbinary.logic.visual.transform.template.customizer.widgets.title
module TitleView_m
  use JR_m
  use HashMap_m
  use DomData_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use StringValidationUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TitleData_m
  implicit none

  type, extends(DomNodeInterface) :: TitleView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_title
  contains
    procedure :: jm_getTitle_0 => TitleView_jm_getTitle_0
    procedure :: jm_getFormData_1 => TitleView_jm_getFormData_1
    procedure :: jm_toHashMap_0 => TitleView_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => TitleView_jm_toXmlNode_1
  end type

  character(len=:), allocatable, save :: TitleView_jcell_NAME
  logical, save :: TitleView_jset_NAME = .false.

contains

  function TitleView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TitleView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TitleView)
      jresult => object
    end select
  end function

  function TitleView_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TitleView_jset_NAME) then
      TitleView_jset_NAME = .true.
      TitleView_jcell_NAME = 'None'
    end if
    jresult = TitleView_jcell_NAME
  end function

  subroutine TitleView_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TitleView_jset_NAME = .true.
    TitleView_jcell_NAME = jvalue
  end subroutine

  recursive function TitleView_jnew_0() result(this)
    class(TitleView), pointer :: this
    allocate(this)
    this%jclass = 'TitleView'
    this%f_title = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_title = TitleView_jstatic_NAME()
  end function

  recursive function TitleView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(TitleView), pointer :: this
    class(Node), pointer :: j_titleTextNode
    class(Node), pointer :: j_valueNode
    class(TitleData), pointer :: jtemp1
    class(StringValidationUtil), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TitleView'
    this%f_title = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        jtemp1 => TitleData_jm_getInstance_0()
        j_titleTextNode => DomSearchHelper_jm_getNode_2(jtemp1%f_TEXT, j_node%jm_getChildNodes_0())
        j_valueNode => DomSearchHelper_jm_getNode_2(DomData_jstatic_VALUE(), j_titleTextNode%jm_getChildNodes_0())
        this%f_title = DomNodeHelper_jm_getTextNodeValue_1(j_valueNode)
        jtemp2 => StringValidationUtil_jm_getInstance_0()
        if (jtemp2%jm_isEmpty_1(this%f_title)) then
            this%f_title = TitleView_jstatic_NAME()
        end if
        associate (jstatic_N70961 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70961%jm_contains_1(jtemp3%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Title: ' // JR_toString(this%jm_getTitle_0())), this, 'Consructor()')
        end if
        end associate
  end function

  recursive function TitleView_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(TitleView), pointer :: this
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
    this%jclass = 'TitleView'
    this%f_title = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        associate (jstatic_N71129 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71129%jm_contains_1(jtemp4%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_getFormData_1(j_hashMap)
  end function

  recursive function TitleView_jm_getTitle_0(this) result(jresult)
    class(TitleView), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_title
        return
  end function

  recursive subroutine TitleView_jm_getFormData_1(this, j_hashMap)
    class(TitleView), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(TitleData), pointer :: jtemp5
    class(StringValidationUtil), pointer :: jtemp6
        jtemp5 => TitleData_jm_getInstance_0()
        this%f_title = JR_toString(j_hashMap%jm_get_1(jtemp5%f_TEXT))
        jtemp6 => StringValidationUtil_jm_getInstance_0()
        if (jtemp6%jm_isEmpty_1(this%f_title)) then
            this%f_title = TitleView_jstatic_NAME()
        end if
  end subroutine

  recursive function TitleView_jm_toHashMap_0(this) result(jresult)
    class(TitleView), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp7
    class(TitleData), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp7%jm_createHashMap_0()
        jtemp8 => TitleData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp8%f_TEXT, this%jm_getTitle_0())
        jresult => j_hashMap
        return
  end function

  recursive function TitleView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TitleView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(TitleData), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashMap => this%jm_toHashMap_0()
        associate (jstatic_N71771 => LogConfigTypes_jstatic_LOGGING())
        jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71771%jm_contains_1(jtemp9%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('TitleView HashMap: ' // j_hashMap%jm_toString_0()), this, 'toXmlNode()')
        end if
        end associate
        jtemp10 => TitleData_jm_getInstance_0()
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp10%f_NAME, j_hashMap)
        return
  end function
end module TitleView_m

