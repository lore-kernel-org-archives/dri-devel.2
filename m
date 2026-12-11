Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82511606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAZuabzW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6E8510EE87;
	Fri, 11 Dec 2026 18:49:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8C8310EE8F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:49:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 473B0400D5;
 Fri, 11 Dec 2026 18:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76441F01562;
 Fri, 11 Dec 2026 18:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797014941;
 bh=cpvhZ64790dsKjVlXa8Zag68QKIaCpmXayaX3K45er4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nAZuabzWWmKddEIHroYDWHYzY6iI6gFcwEs8jtmXigJ2Nyb+JyUwcA8VBF8vg/Qgn
 Jtzj1BiSrt62D6qKsP8fRXRzK8ylb/ye/GNuaig5pFrnO6pLxaUx04gMmQnyWwHAan
 A0nEnhLfDqpenKWj0WGUU6ULCR3XxqRVfk0i85jk05NW37amlwWXYZFHrlroQkZrbR
 SGKlfvsgiHZYhR7KnvYDODNPVlR9f53iI98MI52VSc6xaD6AeqBMmsOCa2dKepdtAe
 Hn1KeBjUyrhpcNapeIm/eytRfOZHb45MZ3Qj0QZG6Xeg8TTQr0imoHRiJsucgVQPR7
 KmzO7AGL8aJsw==
Message-ID: <sashiko-outbox-264322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/3] drm/panthor: Expose performance counter queries
 and ioctls
To: "Lukas Zapolskas" <lukas.zapolskas@arm.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261211-panthor-performance-counters-v9-3-7d063d245dc3@arm.com>
References: <20261211-panthor-performance-counters-v9-0-7d063d245dc3@arm.com>
 <20261211-panthor-performance-counters-v9-3-7d063d245dc3@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:49:00 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/panthor: PERF_SESSION ioctls race with GPU reset
- [Medium] drm/panthor: DEV_QUERY_PERF_INFO succeeds when perf is
  disabled
- [Medium] drm/panthor: perf start/stop ioctls hold SRCU and op_lock
  across 1s FW waits
- [Medium] drm/panthor: GLB_PERFCNT_EN omitted from ack_irq_mask causing
  100ms stalls
- [Medium] drm/panthor: perf sessions leak runtime PM refs on
  panthor_perf_unplug()
- [Medium] drm/panthor: perf START/STOP/SAMPLE race with prior automatic
  FW samples
- [Medium] drm/panthor: missing DMA memory barriers on perf FW
  ringbuffer and config
- [Medium] drm/panthor: perf ringbuffer BO left write-combine on
  non-coherent GPUs
- [Low] drm/panthor: session_try_start() user_data is dead and
  misdocumented
- [Low] drm/panthor: PANTHOR_UOBJ_DECL omits pad1 for
  drm_panthor_perf_info
- [Low] drm/panthor: missing distinct-BO check in
  panthor_perf_session_create()
--

commit ae51cbbeddc9586aebf830a872f037091ccb2f67
Author: Lukas Zapolskas <lukas.zapolskas@arm.com>

drm/panthor: Expose performance counter queries and ioctls

This commit exposes DRM_PANTHOR_DEV_QUERY_PERF_INFO and the five
performance counter session ioctls, adds UAPI documentation, bumps the
driver minor version to 1.10, and introduces a scope-based wrapper around
drm_dev_enter() and drm_dev_exit().

> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/pant=
hor/panthor_drv.c
> index 09cc3f699154a..844fa1955f54a 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c

[ ... ]

> @@ -182,7 +183,8 @@ panthor_get_uobj_array(const struct drm_panthor_obj_a=
rray *in, u32 min_stride,
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_queue_submit, syncs), \
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_queue_create, ringbuf_size), \
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_vm_bind_op, syncs), \
> -		 PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size))
> +		 PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size), \
> +		 PANTHOR_UOBJ_DECL(struct drm_panthor_perf_info, shader_blocks))

[Severity: Low]
Should PANTHOR_UOBJ_DECL() for struct drm_panthor_perf_info use pad1
instead of shader_blocks?

struct drm_panthor_perf_info ends with __u32 pad1 (40 bytes total), and
sibling structs like drm_panthor_csif_info specify their trailing pad
field.  Using shader_blocks sets min_size to 36 bytes, so
panthor_set_uobj() accepts truncated 36-to-39-byte buffers instead of
returning -EINVAL.

[ ... ]

> @@ -959,6 +961,10 @@ static int panthor_ioctl_dev_query(struct drm_device=
 *ddev, void *data, struct d
>  			args->size =3D sizeof(ptdev->mmu_info);
>  			return 0;
> =20
> +		case DRM_PANTHOR_DEV_QUERY_PERF_INFO:
> +			args->size =3D sizeof(ptdev->perf_info);
> +			return 0;
> +
>  		default:
>  			return -EINVAL;
>  		}
> @@ -992,6 +998,9 @@ static int panthor_ioctl_dev_query(struct drm_device =
*ddev, void *data, struct d
>  	case DRM_PANTHOR_DEV_QUERY_MMU_INFO:
>  		return PANTHOR_UOBJ_SET(args->pointer, args->size, ptdev->mmu_info);
> =20
> +	case DRM_PANTHOR_DEV_QUERY_PERF_INFO:
> +		return PANTHOR_UOBJ_SET(args->pointer, args->size, ptdev->perf_info);
> +
>  	default:
>  		return -EINVAL;
>  	}

[Severity: Medium]
Should DRM_PANTHOR_DEV_QUERY_PERF_INFO return -EOPNOTSUPP when
ptdev->perf is NULL?

panthor_perf_init() populates ptdev->perf_info before calling
panthor_perf_setup_fw_buffer().  If firmware layout validation fails,
panthor_perf_init() frees perf, leaves ptdev->perf NULL, and returns 0.
Without a ptdev->perf check here, both the size query and the data copy
succeed with unvalidated metadata, causing userspace to allocate and mmap
the ring and control BOs before failing at PERF_SESSION_CREATE.

[ ... ]

> +static int panthor_ioctl_perf_session_create(struct drm_device *ddev, vo=
id *data,
> +					     struct drm_file *file)
> +{
> +	struct drm_panthor_perf_session_create *args =3D data;
> +
> +	CLASS(panthor_drm_dev, cookie)(ddev);
> +	if (cookie < 0)
> +		return cookie;
> +
> +	return panthor_perf_session_create(file, args);
> +}

[Severity: High]
Can the five PERF_SESSION ioctls race with panthor_device_reset_work()
between panthor_perf_pre_reset() and panthor_perf_post_reset()?

panthor_perf_pre_reset() sets perf->fw_events_paused =3D true and drops
perf->op_lock before the GPU, MMU, and firmware reset run.  Unlike
panthor_perf_pool_destroy(), none of the five session ioctls check
perf->fw_events_paused under perf->op_lock:

CPU0 (reset work)                 CPU1 (perf ioctl)
panthor_perf_pre_reset()
  lock(&perf->op_lock)
  perf_disable()
  perf->fw_events_paused =3D true
  unlock(&perf->op_lock)
panthor_mmu_post_reset()
  fw->vm->as.id =3D -1
                                  panthor_perf_session_create()
                                    panthor_perf_session_add()
                                      lock(&perf->op_lock)
                                      perf_enable()
                                        perfcnt_as =3D -1  <-- invalid AS
                                        req |=3D GLB_PERFCNT_EN
                                        ring doorbell during reset
panthor_fw_post_reset()
panthor_perf_post_reset()
  perf_enable()  <-- -EAGAIN, fw_events_paused stays true

If GLB_PERFCNT_EN is left pending in glb_iface->input->req,
panthor_perf_post_reset() skips perf_resume_fw_events(), permanently
wedging performance counter events.  panthor_perf_session_destroy() has
the same missing check, and a racing session_sample() can ring the
doorbell while the MCU is halted and leave pending_sample stuck true so
later SAMPLE and STOP calls fail with -EBUSY.

[Severity: Medium]
Can panthor_perf_fw_start_sampling() and panthor_perf_fw_stop_sampling()
stall for 100 ms on every enable or disable handshake?

Both functions wait on GLB_PERFCNT_EN via panthor_fw_glb_wait_acks(),
which busy-polls for 10 us and then sleeps in wait_event_timeout() on
ptdev->fw->req_waitqueue.  However, panthor_fw_init_global_iface() omits
GLB_PERFCNT_EN from glb_iface->input->ack_irq_mask, so firmware does not
raise a global IRQ when acknowledging it.  Whenever the MCU takes longer
than 10 us, the caller stalls for the full 100 ms under perf->op_lock.

> +
> +static int panthor_ioctl_perf_session_start(struct drm_device *ddev, voi=
d *data,
> +					    struct drm_file *file)
> +{
> +	struct panthor_file *pfile =3D file->driver_priv;
> +	struct drm_panthor_perf_session_start *args =3D data;
> +
> +	CLASS(panthor_drm_dev, cookie)(ddev);
> +	if (cookie < 0)
> +		return cookie;
> +
> +	if (args->pad0)
> +		return -EINVAL;
> +
> +	return panthor_perf_session_start(pfile, args->handle, args->user_data);
> +}

[Severity: Medium]
Can panthor_ioctl_perf_session_start() and
panthor_ioctl_perf_session_stop() stall GPU reset and DRM unplug across
their 1000 ms firmware waits?

Both handlers hold drm_unplug_srcu via CLASS(panthor_drm_dev, cookie)
while session_start() and session_stop() hold perf->op_lock across the
uninterruptible wait_event_timeout() in panthor_perf_request_sync().  If
firmware is unresponsive, holding perf->op_lock blocks
panthor_perf_pre_reset() and holding drm_unplug_srcu blocks
drm_dev_unplug() on any DRM device.  Because session_try_start() and
session_try_stop() return 1 while already starting or stopping, N
concurrent callers serialize into N * 1000 ms of stalls.

Releasing perf->op_lock and drm_unplug_srcu before wait_event_timeout()
would avoid holding either across the sleep.

> +
> +static int panthor_ioctl_perf_session_sample(struct drm_device *ddev, vo=
id *data,
> +					     struct drm_file *file)
> +{
> +	struct panthor_file *pfile =3D file->driver_priv;
> +	struct drm_panthor_perf_session_sample *args =3D data;
> +
> +	CLASS(panthor_drm_dev, cookie)(ddev);
> +	if (cookie < 0)
> +		return cookie;
> +
> +	if (args->pad0)
> +		return -EINVAL;
> +
> +	return panthor_perf_session_sample(pfile, args->handle, args->user_data=
);
> +}

[Severity: Medium]
Are DMA memory barriers missing when consuming firmware perf samples and
publishing perf configuration?

Both glb_iface and perf->rb->kmap are mapped as weakly ordered Normal
memory on ARM64.  panthor_perf_handle_fw_events() reads sample blocks
after reading glb_iface->output->perfcnt_insert without a dma_rmb(), then
clears PRFCNT_EN and SAMPLE_REASON and advances perfcnt_extract without a
dma_mb().  On ARM64, speculative reads can observe stale counter data,
and perfcnt_extract can become visible to the MCU before counter reads or
acknowledgement clears complete.

Similarly, panthor_perf_fw_start_sampling() writes perfcnt config and
perfcnt_extract before setting GLB_PERFCNT_EN in glb_iface->input->req
without a dma_wmb(), allowing an awake MCU to observe GLB_PERFCNT_EN
before the config writes are visible.

[ ... ]

> +static int panthor_ioctl_perf_session_destroy(struct drm_device *ddev, v=
oid *data,
> +					      struct drm_file *file)
> +{
> +	struct panthor_file *pfile =3D file->driver_priv;
> +	struct drm_panthor_perf_session_destroy *args =3D data;
> +
> +	CLASS(panthor_drm_dev, cookie)(ddev);
> +	if (cookie < 0)
> +		return cookie;
> +
> +	if (args->pad0)
> +		return -EINVAL;
> +
> +	return panthor_perf_session_destroy(pfile, args->handle);
> +}

[Severity: Medium]
Do open perf sessions leak their runtime PM references on
panthor_perf_unplug()?

panthor_perf_session_create() takes a runtime PM reference via
panthor_device_resume_and_get(), normally dropped on PERF_SESSION_DESTROY.
Once drm_dev_unplug() runs, DESTROY returns -ENODEV, and
panthor_perf_unplug() detaches sessions from perf->session_list without
dropping their runtime PM references (unlike panthor_sched_unplug()).  As
a result, pm_runtime_put_sync_suspend() in panthor_device_unplug() sees
usage_count > 0 and skips panthor_device_suspend(), leaving clocks enabled
on driver removal.

When the stale fd is later closed, panthor_perf_pool_destroy() still calls
pm_runtime_put_noidle() and pm_runtime_put_autosuspend() after
drm_dev_enter() fails, corrupting usage_count if the driver has been
re-bound.

> diff --git a/include/uapi/drm/panthor_drm.h b/include/uapi/drm/panthor_dr=
m.h
> index 314ad00dd4c6e..99d5e79274885 100644
> --- a/include/uapi/drm/panthor_drm.h
> +++ b/include/uapi/drm/panthor_drm.h

[ ... ]

> + * 2. Use DRM_IOCTL_PANTHOR_BO_CREATE to create two BOs: a ring buffer o=
f at
> + *    least ``sample_slots * sample_size`` bytes and a control buffer for
> + *    &struct drm_panthor_perf_ringbuf_control. Set DRM_PANTHOR_BO_WB_MM=
AP on the
> + *    control BO so both CPU mappings support atomic index accesses. Bot=
h buffers
> + *    start at BO offset zero. Obtain their offsets with
> + *    DRM_IOCTL_PANTHOR_BO_MMAP_OFFSET and mmap() them with MAP_SHARED.

[Severity: Medium]
Should the documentation and panthor_perf_session_create() also use
DRM_PANTHOR_BO_WB_MMAP for the sample ringbuffer BO?

Without DRM_PANTHOR_BO_WB_MMAP, should_map_wc() maps the ringbuffer BO as
write-combine on non-coherent GPUs and DMA-maps an sg_table for it even
though the GPU never accesses session->ring_buf.  When multiple firmware
samples accumulate before publication, session_accumulate_sample() does
64-bit read-modify-writes directly on session->samples inside the
high-priority sample worker, hitting uncached DRAM reads on every counter.

> + * 3. Pass an eventfd, the BO handles, counter set, enable masks and
> + *    slot count to DRM_IOCTL_PANTHOR_PERF_SESSION_CREATE. On success, t=
he ioctl
> + *    writes the session handle to &drm_panthor_perf_session_create.hand=
le.
> + *    The session starts stopped, with both control indices initialized =
to zero.
> + * 4. Call DRM_IOCTL_PANTHOR_PERF_SESSION_START. It waits for and discar=
ds a
> + *    clearing sample to exclude counter data from before the start comm=
and. Then
> + *    use DRM_IOCTL_PANTHOR_PERF_SESSION_SAMPLE to request samples async=
hronously.

[Severity: Medium]
Can an earlier automatic firmware sample prematurely complete a START,
STOP, or SAMPLE request?

panthor_perf_handle_fw_events() runs without perf->op_lock and invokes
session_emit_sample() for any non-empty firmware ringbuffer without
verifying that the sample post-dates the session's request:

CPU0 (sample_work)                CPU1 (PERF_SESSION_START)
automatic sample queued
panthor_perf_handle_fw_events()
  extract_idx !=3D insert_idx
                                  session_start()
                                    session_try_start()
                                      state =3D STARTING
                                    perf_fw_request_sample()
                                    wait_event_timeout(...)
  session_emit_sample()
    session_is_starting() -> true
    state =3D ACTIVE  <-- completed by pre-start sample
    wake_up(&session->state_wq)
                                  returns 0; real clearing sample
                                  later accumulates pre-start counters

The same race lets an earlier automatic sample complete STOP (dropping
the final interval's counters) or satisfy a manual SAMPLE request with the
new user_data and an older timestamp.

[ ... ]

>  	/**
> -	 * @control_handle: Handle to the BO containing a contiguous 16 byte ra=
nge, used for the
> -	 * insert and extract indices for the ringbuffer. The BO must be create=
d with
> -	 * DRM_IOCTL_PANTHOR_BO_CREATE and DRM_PANTHOR_BO_WB_MMAP.
> +	 * @control_handle: Handle to a separate BO containing
> +	 * &struct drm_panthor_perf_ringbuf_control at offset zero. The BO must=
 be
> +	 * created with DRM_IOCTL_PANTHOR_BO_CREATE and DRM_PANTHOR_BO_WB_MMAP.
>  	 */
>  	__u32 control_handle;

[Severity: Low]
Does panthor_perf_session_create() verify that ringbuf_handle and
control_handle refer to different BOs?

The UAPI requires a separate control BO at offset zero, but
panthor_perf_session_create() never checks ringbuffer.obj =3D=3D control.ob=
j.
If userspace passes the same WB-mapped BO for both handles, publishing
slot 0 overwrites control->extract_idx with timestamp_start_ns and
hdr->timestamp_end_ns with insert_idx, causing later SAMPLE calls to fail
with -ENOSPC and STOP calls to fail with -EBUSY.

[ ... ]

> +struct drm_panthor_perf_session_start {
> +	/** @handle: Performance counter session handle. */
> +	__u32 handle;
> +
> +	/** @pad0: MBZ. */
> +	__u32 pad0;
> +
> +	/** @user_data: User provided data for automatic samples. */
> +	__u64 user_data;
> +};

[Severity: Low]
Is user_data in struct drm_panthor_perf_session_start ever observable by
userspace?

session_try_start() stores user_data in session->user_data, but
session_emit_sample() discards the clearing sample and only publishes on
manual SAMPLE or STOP requests, both of which overwrite session->user_data
first.  Automatic samples are never emitted, so this field is dead and the
documentation does not match the implementation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-panthor-pe=
rformance-counters-v9-0-7d063d245dc3@arm.com?part=3D3
