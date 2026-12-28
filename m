Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D743B606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gchs7dat
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 371CE10EB0E;
	Mon, 28 Dec 2026 06:04:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 969A510EB0E
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:04:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8846D60F1B;
 Mon, 28 Dec 2026 06:04:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17DD61F000D9;
 Mon, 28 Dec 2026 06:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437858;
 bh=UjvJdu41gMnAhBOUQ+qliH0uUs9ss7GeyeoxdqAfkqo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gchs7dat0FtMh2ucTbu6gjZhxln7fkmdSMMNvkoLkoCUjUbTrvxjRqcS74/cFSfr4
 ef5u8mCHsLQP0Hu7iqZ/CNk9GVLgbD1DYrxAJDQPbpWZUz5J49me40SZWFxZjFzVGy
 ILneVesmfy+in1w507weYedOTGCcYgI1cMx4krn67zL1PkqItaU58nzOOYqmCSJEd/
 aL89cFvJ7TIqsi/UWGwgQ3BoyCW4VySUMfc8jSsKnYAUFrWBmGvY5vg5QHWgd6T1/D
 Q2Dvfn31SRog2PXvPO/DAI2TSHskLaF0u1OWuFsTp5hqoDwd2lm7oXmeHL2i9tLJV+
 gzQ8BjP7BXJsg==
Message-ID: <sashiko-outbox-290035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 20/26] accel/qda: Add remote attach to root and
 sensors protection domains
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-20-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-20-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:04:17 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] accel/qda: default QDA_ROOT_PD allows unprivileged invoke/mmap
  without attach
- [High] accel/qda: post-unplug qda_postclose() UAFs freed
  qdev->iommu_mgr
- [High] accel/qda: failed INIT_CREATE leaves pd at QDA_ROOT_PD for
  INIT_RELEASE
- [High] accel/qda: unconditional init_mem swap drops live heap and
  poisons attach
- [Medium] accel/qda: signal during INIT_ATTACH leaks DSP session and
  desyncs state
- [Medium] accel/qda: TOCTOU race between concurrent attach and
  init_create ioctls
- [Low] accel/qda: stale kernel-doc contract on
  qda_session_init_create()
- [Low] accel/qda: drm_qda_remote_attach name[64] narrows 128-byte
  FastRPC PD limit
--

commit ebc3a3e40ab63b0ce8bedf26bd09680d9f266d03
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add remote attach to root and sensors protection domains

This commit adds the DRM_IOCTL_QDA_REMOTE_SESSION_ATTACH ioctl to attach a
QDA session to the existing Root or Sensors protection domains on the DSP,
gated by CAP_SYS_ADMIN.  It tracks attached sessions so the close path
issues INIT_RELEASE and prevents attaching a session that already owns a
process.

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index eb8cca523284a..a26a63bcbf124 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c
> @@ -216,15 +216,15 @@ static void qda_postclose(struct drm_device *dev, s=
truct drm_file *file)
>  	 * memory that has been freed. What the session still holds is released
>  	 * with it, by qda_session_mappings_destroy().
>  	 *
> -	 * Only a session that created a process has one to release. The
> -	 * release is attempted whether or not the device is still plugged:
> -	 * the init memory is the process heap, which the DSP uses for as long
> -	 * as the process exists, so it must not be dropped while the DSP may
> -	 * still be writing into it. If the transport is gone the request
> -	 * fails, which is the one case where the DSP is known not to be using
> -	 * it any more.
> +	 * Only a session that created a process or attached to a DSP-resident
> +	 * domain has something to release. The release is attempted whether or
> +	 * not the device is still plugged: the init memory is the process
> +	 * heap, which the DSP uses for as long as the process exists, so it
> +	 * must not be dropped while the DSP may still be writing into it. If
> +	 * the transport is gone the request fails, which is the one case where
> +	 * the DSP is known not to be using it any more.
>  	 */
> -	if (READ_ONCE(session->init_mem_gem_obj))
> +	if (qda_session_needs_release(session))
>  		qda_release_dsp_process(session);
> =20
>  	qda_session_put(session);

[Severity: High]
Can calling qda_release_dsp_process() after drm_dev_unplug() trigger a
use-after-free on qdev->iommu_mgr?

qda_init_device() allocates qdev->iommu_mgr with devm_kzalloc(qdev->dev,
...), binding its lifetime to the rpmsg device rather than the DRM device.
On rpmsg unbind or DSP restart, qda_rpmsg_remove() destroys the context-bank
platform devices and calls qda_deinit_device(), which destroys
mem_mgr->assignment_lock and qdev->ctx_xa before devres frees
qdev->iommu_mgr.

When an open session is later closed, qda_postclose() runs
qda_release_dsp_process() -> qda_fastrpc_prepare_args_session() ->
alloc_kernel_gem() -> qda_memory_manager_assign_device(), locking the freed
assignment_lock and calling dma_alloc_coherent() on a destroyed device
before qda_rpmsg_send_msg() ever checks drm_dev_enter().

[ ... ]

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index 4dbc05fbe9809..84af8ae0e7bef 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c

[ ... ]

> @@ -135,6 +136,15 @@ static int qda_fastrpc_invoke_obj(u32 type, void *da=
ta, struct qda_session *sess
>  		qda_session_set_init_mem(session, ctx->init_mem_gem_obj);
>  		if (!err)
>  			WRITE_ONCE(session->pd, QDA_USER_PD);

[Severity: High]
When QDA_FASTRPC_RMID_INIT_CREATE fails after being sent to the DSP, does
leaving session->pd at QDA_ROOT_PD misdirect the close-time INIT_RELEASE?

qda_session_alloc() zero-initializes session->pd to QDA_ROOT_PD, while
INIT_CREATE targets QDA_USER_PD.  If a signal interrupts
wait_for_completion_interruptible() and returns -ERESTARTSYS,
init_mem_gem_obj is still installed so close will run
qda_release_dsp_process(), but session->pd remains QDA_ROOT_PD.

On close, INIT_RELEASE is then sent to QDA_ROOT_PD instead of QDA_USER_PD,
and qda_session_release() frees the 4 MiB process heap DMA buffer while the
user PD process on the DSP was never released.

[Severity: High]
Can this unconditional qda_session_set_init_mem() call free a running DSP
process's heap buffer if a second INIT_CREATE fails?

qda_session_init_create() does not reject a session that already has
session->init_mem_gem_obj set, and an invalid filehandle fails in
qda_fastrpc_invoke_pack() before any RPMsg is sent.
qda_session_set_init_mem() still swaps session->init_mem_gem_obj and drops
the last reference on the previous 4 MiB heap GEM object, freeing and
IOMMU-unmapping live DMA memory while the active DSP process still uses it.

On a fresh session, a pre-send failure in qda_fastrpc_invoke_pack() also
installs the unused heap buffer, causing qda_session_needs_release() to
reject a later attach with -EBUSY and issuing a spurious INIT_RELEASE on
close.

> +	} else if (!err && type =3D=3D QDA_FASTRPC_RMID_INIT_ATTACH) {
> +		/*
> +		 * The session only moves to the attached domain once the DSP
> +		 * has accepted it; a failed attach leaves it where it was.
> +		 * @attached is published after @pd so that anything seeing the
> +		 * flag also sees the domain it belongs to.
> +		 */
> +		WRITE_ONCE(session->pd, ctx->pd);
> +		smp_store_release(&session->attached, true);
>  	}

[Severity: Medium]
If a signal arrives while waiting for the DSP's reply to INIT_ATTACH, can
this leak the DSP-side attach and desynchronize session state?

QDA_FASTRPC_RMID_INIT_ATTACH leaves ctx->is_teardown false, so
qda_rpmsg_wait_for_rsp() sleeps in wait_for_completion_interruptible().  If
a signal arrives after rpmsg_send(), err is -ERESTARTSYS and this branch is
skipped even though the DSP may accept the attach.

On close, qda_session_needs_release() returns false and skips INIT_RELEASE,
leaking the DSP-side attachment until DSP restart; on a non-fatal signal,
-ERESTARTSYS can also allow a retried attach or a later create to bypass the
-EBUSY checks.

[ ... ]

> @@ -180,7 +190,7 @@ int qda_ioctl_init_create(struct drm_device *dev, voi=
d *data, struct drm_file *f
>  		.init =3D *(struct drm_qda_init_create *)data,
>  	};
> =20
> -	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, &create, file_p=
riv->driver_priv);
> +	return qda_session_init_create(file_priv->driver_priv, &create);
>  }
> =20
>  /**
> @@ -192,10 +202,19 @@ int qda_ioctl_init_create(struct drm_device *dev, v=
oid *data, struct drm_file *f
>   * For sessions with no handle table to name the ELF buffer by, such as =
those
>   * of the legacy shim.
>   *
> - * Return: 0 on success, negative error code on failure
> + * Return: 0 on success, -EBUSY if the session has attached to a DSP-res=
ident
> + * domain, negative error code on failure
>   */

[Severity: Low]
Now that qda_ioctl_init_create() calls qda_session_init_create() with a
userspace GEM handle in create.init.filehandle and a NULL create.elf_obj,
the kernel-doc above qda_session_init_create() is out of date: its summary,
@create description, and body still state that @create->init.filehandle must
be zero and that it is for sessions with no handle table.

[ ... ]

> +int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file=
 *file_priv)
> +{
> +	struct drm_qda_remote_attach *args =3D data;
> +	struct qda_session *session =3D file_priv->driver_priv;
> +	int pd;
> +
> +	if (!capable(CAP_SYS_ADMIN))
> +		return -EPERM;

[Severity: High]
Can an unprivileged caller bypass this CAP_SYS_ADMIN gate and send
invocations or memory mappings to QDA_ROOT_PD by simply skipping attach?

qda_session_alloc() zero-initializes session->pd to 0, which equals
QDA_ROOT_PD.  Neither qda_ioctl_invoke() nor qda_session_mem_map() verifies
that the session has created a process or attached to a domain, and
qda_fastrpc_prepare_args() copies session->pd directly into ctx->pd while
qda_fastrpc_prepare_args_invoke() only blocks QDA_FASTRPC_INIT_HANDLE.

An unprivileged user can therefore reach the shared Root PD without
CAP_SYS_ADMIN.  In addition, if the DSP accepts a mapping on an unattached
session, qda_postclose() sees qda_session_needs_release() return false,
skips INIT_RELEASE, and frees the mapped buffers in
qda_session_mappings_destroy() while the DSP still holds the mapping.

[ ... ]

> +	/* A session reaches one domain, so it may neither own a process nor at=
tach twice */
> +	if (qda_session_needs_release(session))
> +		return -EBUSY;
> +
> +	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_ATTACH, &pd, session);
> +}

[Severity: Medium]
Can concurrent DRM_IOCTL_QDA_REMOTE_SESSION_ATTACH and
DRM_IOCTL_QDA_REMOTE_SESSION_CREATE ioctls on the same file race past the
-EBUSY checks and overwrite session->pd?

CPU0                              CPU1
qda_ioctl_attach(SENSORS_PD)      qda_session_init_create()
  qda_session_needs_release()       smp_load_acquire(&session->attached)
  -> false                          -> false
  qda_fastrpc_invoke(...)           qda_fastrpc_invoke(...)
                                      qda_session_set_init_mem(...)
                                      session->pd =3D QDA_USER_PD
    session->pd =3D QDA_SENSORS_PD  <-- overwrites QDA_USER_PD
    session->attached =3D true

DRM ioctls on the same file are not serialized, and
smp_store_release()/smp_load_acquire() only order publication without
providing mutual exclusion across the invoke.  On close, qda_postclose()
sends a single INIT_RELEASE to QDA_SENSORS_PD, never releasing the user PD
process while qda_session_release() frees init_mem_gem_obj and releases
assigned_iommu_dev (DMA use-after-free).

Two concurrent attach calls to different domains can similarly overwrite
session->pd and leak the first attachment.

[ ... ]

> diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
> index 8b48bf9a3ea22..31a6426898520 100644
> --- a/include/uapi/drm/qda_accel.h
> +++ b/include/uapi/drm/qda_accel.h

[ ... ]

> +struct drm_qda_remote_attach {
> +	__u32 pd_type;
> +	__u32 namelen;
> +	__u8 name[64];
> +};

[Severity: Low]
Should name be sized to 128 bytes instead of 64 to match
INIT_FILE_NAMELEN_MAX in drivers/misc/fastrpc.c?

Sizing this array to 64 bytes freezes the DRM_IOW() ioctl size at half the
128-byte limit that fastrpc_init_create_static_process() currently accepts,
and would also narrow the legacy FastRPC static PD path if it reuses this
field size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D20
