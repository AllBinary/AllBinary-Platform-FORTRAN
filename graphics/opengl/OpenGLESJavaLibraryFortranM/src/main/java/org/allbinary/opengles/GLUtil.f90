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
! package org.allbinary.opengles
module GLUtil_m
  use JR_m
  use Buffer_m
  use ByteBuffer_m
  use ByteOrder_m
  use FloatBuffer_m
  implicit none

  type, extends(JObject) :: GLUtil
    integer(4) :: f_BYTES_PER_FLOAT = 0
    class(FloatBuffer), pointer :: f_NULL_FLOAT_BUFFER => null()
  contains
    procedure :: jm_makeFloatBuffer3_3 => GLUtil_jm_makeFloatBuffer3_3
    procedure :: jm_makeFloatBuffer4_4 => GLUtil_jm_makeFloatBuffer4_4
    procedure :: jm_makeFloatBuffer_1 => GLUtil_jm_makeFloatBuffer_1
    procedure :: jm_position_2 => GLUtil_jm_position_2
    procedure :: jm_rotateUVs_4 => GLUtil_jm_rotateUVs_4
  end type

  class(GLUtil), pointer, save :: GLUtil_jcell_instance => null()
  logical, save :: GLUtil_jset_instance = .false.

contains

  function GLUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GLUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GLUtil)
      jresult => object
    end select
  end function

  function GLUtil_jstatic_instance() result(jresult)
    class(GLUtil), pointer :: jresult
    if (.not. GLUtil_jset_instance) then
      GLUtil_jset_instance = .true.
      GLUtil_jcell_instance => GLUtil_jnew_0()
    end if
    jresult => GLUtil_jcell_instance
  end function

  subroutine GLUtil_jsetstatic_instance(jvalue)
    class(GLUtil), target, optional :: jvalue
    GLUtil_jset_instance = .true.
    if (present(jvalue)) then
      GLUtil_jcell_instance => jvalue
    else
      GLUtil_jcell_instance => null()
    end if
  end subroutine

  function GLUtil_jnew_0() result(this)
    class(GLUtil), pointer :: this
    class(JObject), pointer :: jtemp1
    allocate(this)
    this%jclass = 'GLUtil'
    this%f_BYTES_PER_FLOAT = 4
    jtemp1 => ByteBuffer_jm_allocateDirect_1(0)
    this%f_NULL_FLOAT_BUFFER => jtemp1%jm_asFloatBuffer_0()
  end function

  recursive function GLUtil_jm_getInstance_0() result(jresult)
    class(GLUtil), pointer :: jresult
        jresult => GLUtil_jstatic_instance()
        return
  end function

  recursive function GLUtil_jm_makeFloatBuffer3_3(this, j_p_a, j_p_b, j_p_c) result(jresult)
    class(GLUtil), target :: this
    real(4), value :: j_p_a
    real(4), value :: j_p_b
    real(4), value :: j_p_c
    class(FloatBuffer), pointer :: jresult
    class(ByteBuffer), pointer :: j_b
    class(FloatBuffer), pointer :: j_buffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_b => ByteBuffer_jm_allocateDirect_1((3 * this%f_BYTES_PER_FLOAT))
        call j_b%jm_order_1(ByteOrder_jm_nativeOrder_0())
        j_buffer => j_b%jm_asFloatBuffer_0()
        jdiscardRef => j_buffer%jm_put_1(j_p_a)
        jdiscardRef => j_buffer%jm_put_1(j_p_b)
        jdiscardRef => j_buffer%jm_put_1(j_p_c)
        jdiscardRef => this%jm_position_2(j_buffer, 0)
        jresult => j_buffer
        return
  end function

  recursive function GLUtil_jm_makeFloatBuffer4_4(this, j_p_a, j_p_b, j_p_c, j_p_d) result(jresult)
    class(GLUtil), target :: this
    real(4), value :: j_p_a
    real(4), value :: j_p_b
    real(4), value :: j_p_c
    real(4), value :: j_p_d
    class(FloatBuffer), pointer :: jresult
    class(ByteBuffer), pointer :: j_b
    class(FloatBuffer), pointer :: j_buffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_b => ByteBuffer_jm_allocateDirect_1((4 * this%f_BYTES_PER_FLOAT))
        call j_b%jm_order_1(ByteOrder_jm_nativeOrder_0())
        j_buffer => j_b%jm_asFloatBuffer_0()
        jdiscardRef => j_buffer%jm_put_1(j_p_a)
        jdiscardRef => j_buffer%jm_put_1(j_p_b)
        jdiscardRef => j_buffer%jm_put_1(j_p_c)
        jdiscardRef => j_buffer%jm_put_1(j_p_d)
        jdiscardRef => this%jm_position_2(j_buffer, 0)
        jresult => j_buffer
        return
  end function

  recursive function GLUtil_jm_makeFloatBuffer_1(this, j_byteBuffer) result(jresult)
    class(GLUtil), target :: this
    class(ByteBuffer), target, optional :: j_byteBuffer
    class(FloatBuffer), pointer :: jresult
    class(ByteBuffer), pointer :: j_b
    class(FloatBuffer), pointer :: j_buffer
    integer(4) :: j_unsigned
    real(4) :: j_v
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_b => ByteBuffer_jm_allocateDirect_1((j_byteBuffer%jm_limit_0() * this%f_BYTES_PER_FLOAT))
        call j_b%jm_order_1(ByteOrder_jm_nativeOrder_0())
        j_buffer => j_b%jm_asFloatBuffer_0()
        continue
        continue
        do while (j_byteBuffer%jm_hasRemaining_0())
            j_unsigned = iand((j_byteBuffer%jm_get_0()), int(z'FF', 4))
            j_v = ((real(j_unsigned, 4)) / 255.0)
            jdiscardRef => j_buffer%jm_put_1(j_v)
        end do
        jdiscardRef => this%jm_position_2(j_buffer, 0)
        jresult => j_buffer
        return
  end function

  recursive function GLUtil_jm_position_2(this, j_buffer, j_newPosition) result(jresult)
    class(GLUtil), target :: this
    class(Buffer), target, optional :: j_buffer
    integer(4), value :: j_newPosition
    class(Buffer), pointer :: jresult
        jresult => j_buffer%jm_position_1(j_newPosition)
        return
  end function

  recursive subroutine GLUtil_jm_rotateUVs_4(this, j_uvs, j_angleDegrees, j_pivotU, j_pivotV)
    class(GLUtil), target :: this
    real(4) :: j_uvs(:)
    real(4), value :: j_angleDegrees
    real(4), value :: j_pivotU
    real(4), value :: j_pivotV
    real(8) :: j_angleRad
    real(8) :: j_cosA
    real(8) :: j_sinA
    real(4) :: j_u
    real(4) :: j_v
    real(4) :: j_du
    real(4) :: j_dv
    real(4) :: j_ru
    real(4) :: j_rv
    integer(4) :: j_i
        j_angleRad = toRadians(real(j_angleDegrees, 8))
        j_cosA = cos(j_angleRad)
        j_sinA = sin(j_angleRad)
        j_i = 0
        do while ((j_i < size(j_uvs, 1)))
            j_u = j_uvs((j_i) + 1)
            j_v = j_uvs(((j_i + 1)) + 1)
            j_du = (j_u - j_pivotU)
            j_dv = (j_v - j_pivotV)
            j_ru = (real((((real(j_du, 8) * j_cosA) - (real(j_dv, 8) * j_sinA))), 4) + j_pivotU)
            j_rv = (real((((real(j_du, 8) * j_sinA) + (real(j_dv, 8) * j_cosA))), 4) + j_pivotV)
            j_uvs((j_i) + 1) = j_ru
            j_uvs(((j_i + 1)) + 1) = j_rv
            j_i = (j_i + 2)
        end do
  end subroutine
end module GLUtil_m

