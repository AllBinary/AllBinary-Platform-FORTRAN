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
! package org.allbinary.input.automation.module.game
module MagicGameObject_m
  use JR_m
  use BufferedImage_m
  use StringMaker_m
  use CommonSeps_m
  use Integer_m
  use MeteredGameObject_m
  use MagicGameObjectInterface_m
  implicit none

  type, extends(MeteredGameObject) :: MagicGameObject
    character(len=:), allocatable :: f_MP_LABEL
  contains
    procedure :: jm_toString_0 => MagicGameObject_jm_toString_0
  end type

  ! MagicGameObject used as a MagicGameObjectInterface
  type, extends(MagicGameObjectInterface) :: MagicGameObject_jas_MagicGameObjectInterface
    class(MagicGameObject), pointer :: jtarget => null()
  end type


contains

  function MagicGameObject_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MagicGameObject), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MagicGameObject)
      jresult => object
    class is (MagicGameObject_jas_MagicGameObjectInterface)
      jresult => object%jtarget
    end select
  end function

  function MagicGameObject_jas_MagicGameObjectInterface_jnew(object) result(jresult)
    class(MagicGameObject), target :: object
    class(MagicGameObject_jas_MagicGameObjectInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MagicGameObject'
    jresult%jtarget => object
  end function

  recursive function MagicGameObject_jnew_4(j_bufferedImage, j_minX, j_maxX, j_y) result(this)
    type(JRef) :: j_bufferedImage(:)
    integer(4), value :: j_minX
    integer(4), value :: j_maxX
    integer(4), value :: j_y
    class(MagicGameObject), pointer :: this
    allocate(this)
    this%jclass = 'MagicGameObject'
    this%f_MP_LABEL = ''
    this%f_MP_LABEL = 'MP:'
        continue ! super()
  end function

  recursive function MagicGameObject_jm_toString_0(this) result(jresult)
    class(MagicGameObject), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonSeps), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp1 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_MP_LABEL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%MeteredGameObject%jm_toString_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module MagicGameObject_m

