Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C298606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5CQbuqh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0424210ECFF;
	Mon, 28 Dec 2026 06:07:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A64EF10ECFF
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:07:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 853F44348D;
 Mon, 28 Dec 2026 06:07:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43D651F000DA;
 Mon, 28 Dec 2026 06:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798438043;
 bh=BjB5Ez7UzRxOSTJ72zD4yK8GqISJ/hDOYK+yFbqoyog=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n5CQbuqhR1S+7xc2HYfLdJ/gm+3xdV56hoZmIDEBf2wPRRlEsI7bjmNmxq8o9E8Wc
 Ue9wBiiWF9SfIOD4Cd20CXxNTRf7h5s0IAdZxG86wlt/cExXaCkQ5sJp5FxKQCuGU5
 IkMDikfwWJWrgBDGaoqVV459iEap7mo01uKlNLxEmpOq+MJX5S9eug9TKVaH8rIfAd
 j3vUbpObfIK/aRuSTJE0xXYjElGZ9f3g7sFjBRATF5qxkZsHrLlgfgi0vw2j1rV3/b
 NistlA2rLXZyqgEPb+zTyPbq8vUIOfFdOCy1B/np96lUQ3ir61vl0REgaK/C5pFOuT
 AiuaO1GRE+JCg==
Message-ID: <sashiko-outbox-290043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 21/26] accel/qda: Add Audio protection domain attach
 and its remote heap
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-21-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-21-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:07:22 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] accel/qda: use-after-free of iommu_mgr and ctx_xa on close
  after rpmsg remove
- [High] accel/qda: remote heap accepts non-ADSP domains and reusable
  CMA regions
- [High] accel/qda: remote heap omits remoteproc IOMMU mapping on EL2
  platforms
- [High] accel/qda: qda_rpmsg_remove() UAF via unflushed ctx->put_work
- [Medium] accel/qda: remote_heap_lock destroyed while
  qda_attach_static_pd() uses it
- [Medium] accel/qda: signal during static PD attach desyncs
  audio_init_mem and session
- [Medium] accel/qda: TOCTOU on qda_session_needs_release() allows
  duplicate attach
- [Medium] accel/qda: 32-bit BIT() overflow and unchecked VMIDs in
  remote heap setup
- [Medium] accel/qda: qda_attach_static_pd() holds uninterruptible lock
  across RPC
- [Low] accel/qda: qda_init_remote_heap() swallows non-ENODEV
  reserved-mem errors
--

commit e21932c6ea20b65a8584f4c7304d1fe09b016b02
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add Audio protection domain attach and its remote heap

This commit adds Audio PD static attach support via
QDA_FASTRPC_RMID_INIT_CREATE_STATIC and parses qcom,vmids and the
reserved-memory region at probe time to assign the remote heap to the DSP
via qcom_scm_assign_mem().

[ ... ]

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index a26a63bcbf124..7d787db631b40 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c

[ ... ]

> @@ -294,6 +295,7 @@ void qda_deinit_device(struct qda_dev *qdev)
>  {
>  	qda_memory_manager_exit(qdev->iommu_mgr);
>  	xa_destroy(&qdev->ctx_xa);

[Severity: High]
Can closing an open DRM or legacy FastRPC file after qda_rpmsg_remove()
trigger a use-after-free on qdev->iommu_mgr and access the destroyed
qdev->ctx_xa?

Open files hold a drm_dev reference that keeps qdev alive past
qda_rpmsg_remove(), while qda_deinit_device() destroys qdev->iommu_mgr
(including assignment_lock) and qdev->ctx_xa, and devres_release_all() frees
the devm_kzalloc()'d qdev->iommu_mgr as soon as remove returns.  When a file
with an active process or attached PD is later closed, qda_postclose() or
legacy_release() calls qda_release_dsp_process() ->
qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_RELEASE, ...), which inserts into
the destroyed ctx_xa and unconditionally locks mem_mgr->assignment_lock
inside freed memory in qda_memory_manager_assign_device().

Tying iommu_mgr and ctx_xa teardown to drm_device release and skipping
INIT_RELEASE once unplugged would prevent this.

> +	mutex_destroy(&qdev->remote_heap_lock);
>  	mutex_destroy(&qdev->import_lock);
>  }

[Severity: Medium]
Can qda_rpmsg_remove() destroy qdev->remote_heap_lock while
qda_attach_static_pd() still holds it or is queued waiting on it?

CPU0                                CPU1
qda_attach_static_pd()
  mutex_lock(&remote_heap_lock)
  qda_fastrpc_invoke()
    qda_rpmsg_wait_for_rsp()
      wait_for_completion_...()
                                    qda_rpmsg_remove()
                                      drm_dev_unplug(&qdev->drm_dev)
                                      qda_fastrpc_flush_pending(qdev)
                                      qda_deinit_device(qdev)
                                        mutex_destroy(&remote_heap_lock)
  mutex_unlock(&remote_heap_lock)
    <-- destroyed mutex

drm_ioctl_kernel() does not hold drm_dev_enter() across ioctl handlers, and
qda_rpmsg_wait_for_rsp() sleeps outside drm_dev_enter(), so drm_dev_unplug()
returns without waiting for qda_attach_static_pd() to unwind.  A second
thread queued on remote_heap_lock can also wake after qda_deinit_device()
and proceed into qda_fastrpc_invoke() against destroyed ctx_xa and
iommu_mgr.

[ ... ]

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index 84af8ae0e7bef..ccb7dfc34aa61 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c

[ ... ]

> +	/* A session reaches one domain, so it may neither own a process nor at=
tach twice */
> +	if (qda_session_needs_release(session))
> +		return -EBUSY;

[Severity: Medium]
Can concurrent ioctls on the same session bypass qda_session_needs_release()
and attach or create a process twice?

qda_attach_static_pd() checks qda_session_needs_release(session) before
acquiring remote_heap_lock and never rechecks it under the lock, and
qda_ioctl_attach() and qda_session_init_create() share no per-session lock
with it.  Because session->pd and session->attached are only updated after
the RPC returns in qda_fastrpc_invoke_obj(), two concurrent callers on one
fd can both pass the check, overwrite session->pd with the later completion,
and leave one DSP-side attachment or process unreleased on close.

> +	/* A DSP with no reserved region has no heap to give the domain */
> +	if (!qdev->remote_heap_size)
> +		return -ENODEV;
> +
> +	guard(mutex)(&qdev->remote_heap_lock);

[Severity: Medium]
Does holding remote_heap_lock uninterruptibly across qda_fastrpc_invoke()
leave concurrent Audio PD attaches unkillable if the DSP stalls?

qda_rpmsg_wait_for_rsp() uses wait_for_completion_interruptible() with no
timeout for non-teardown calls so a stuck DSP cannot make processes
unkillable, but a second caller waiting on remote_heap_lock blocks in
TASK_UNINTERRUPTIBLE.  This also serializes all static PD attaches even
after qdev->audio_init_mem is already true; checking
smp_load_acquire(&qdev->audio_init_mem) before locking and using
mutex_lock_interruptible() on the initial handoff avoids both.

> +	if (!qdev->audio_init_mem) {
> +		sargs.heap.addr =3D qdev->remote_heap_addr;
> +		sargs.heap.size =3D qdev->remote_heap_size;
> +	}
> +
> +	err =3D qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE_STATIC, &sargs,=
 session);
> +	if (!err)
> +		qdev->audio_init_mem =3D true;

[Severity: Medium]
If a signal interrupts qda_fastrpc_invoke(), can qdev->audio_init_mem and
session->attached get out of sync with the DSP?

QDA_FASTRPC_RMID_INIT_CREATE_STATIC leaves ctx->is_teardown false, so
qda_rpmsg_wait_for_rsp() returns -ERESTARTSYS on a signal even though the
request carrying the remote heap was already sent to the DSP.  Because err
is non-zero, qdev->audio_init_mem stays false, causing a retry or later
attach to send the remote heap a second time; session->attached also stays
false, so if the process exits qda_postclose() skips INIT_RELEASE and leaks
the DSP-side session.

[ ... ]

> diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
> index 17ff981bc229a..326013899f031 100644
> --- a/drivers/accel/qda/qda_rpmsg.c
> +++ b/drivers/accel/qda/qda_rpmsg.c

[ ... ]

> +static int qda_init_remote_heap(struct qda_dev *qdev)
> +{
> +	u64 src_perms =3D BIT(QCOM_SCM_VMID_HLOS);
> +	struct resource res;
> +	int ret;
> +
> +	if (of_reserved_mem_region_to_resource(qdev->dev->of_node, 0, &res))
> +		return 0;

[Severity: Low]
Should this check specifically for -ENODEV from
of_reserved_mem_region_to_resource()?

of_reserved_mem_region_to_resource() returns -ENODEV when memory-region is
absent or disabled, and -EINVAL when an enabled region fails
of_reserved_mem_lookup().  Returning 0 on all errors silently hides a broken
reserved-memory lookup until Audio PD attach fails later with -ENODEV.

> +	if (qdev->vmcount) {
> +		ret =3D qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
> +					  qdev->vmperms, qdev->vmcount);
> +		if (ret)
> +			return ret;
> +	}

[Severity: High]
Does this break Qualcomm platforms running Linux at EL2 where the DSP uses a
Linux-managed SMMU rather than a hypervisor?

On platforms whose parent remoteproc DT node specifies iommus (such as
remoteproc_adsp in arch/arm64/boot/dts/qcom/glymur.dtsi, matched via
qcom,kaanapali-fastrpc), calling qcom_scm_assign_mem() either fails probe or
leaves the remote heap unmapped in the remoteproc SMMU domain, causing DSP
translation faults on Audio PD attach.  As in
drivers/misc/fastrpc.c:fastrpc_init_reserved_mem(), these platforms need the
remote heap identity-mapped via iommu_map() (and unmapped on teardown)
instead of qcom_scm_assign_mem().

> +	qdev->remote_heap_addr =3D res.start;
> +	qdev->remote_heap_size =3D resource_size(&res);
> +
> +	return 0;
> +}

[Severity: High]
Can qda_init_remote_heap() hand a live reusable CMA pool or a non-ADSP
domain's memory-region to the DSP as an exclusive static PD heap?

Unlike drivers/misc/fastrpc.c:fastrpc_init_reserved_mem(), neither
qda_init_remote_heap() nor qda_attach_static_pd() restricts this to
QDA_DOMAIN_ADSP or verifies that the reserved-memory node is a no-map
carveout rather than a reusable CMA pool.  In-tree DTs bound by qcom,fastrpc
attach reusable shared-dma-pool regions to sdsp (sdm845.dtsi, fastrpc_mem)
and adsp (sdm630.dtsi, adsp_mem with qcom,vmids omitting HLOS), so this
either strips HLOS permissions from live mapped CMA pages at probe time or
lets an Audio PD attach overwrite active Linux memory.

[ ... ]

> +	for (i =3D 0; i < qdev->vmcount; i++)
> +		src_perms |=3D BIT(qdev->vmperms[i].vmid);

[Severity: Medium]
Can BIT(qdev->vmperms[i].vmid) overflow on 32-bit builds?

In-tree Qualcomm DTs use VMIDs above 31 such as QCOM_SCM_VMID_ADSP_HEAP
(0x25) and QCOM_SCM_VMID_CP_ADSP_SHARED (0x21), so 32-bit BIT() invokes
shift undefined behavior and passes a corrupted src_perms mask to
qcom_scm_assign_mem(), breaking teardown back to HLOS.  qda_init_vmperms()
also stores vmids[i] without checking vmids[i] < BITS_PER_TYPE(u64), which
allows undefined shifts here and in qcom_scm_assign_mem().  Using BIT_ULL()
(including in qda_init_remote_heap()) and bounds-checking vmids[i] fixes
both.

[ ... ]

> @@ -210,6 +287,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpd=
ev)
>  	qda_fastrpc_flush_pending(qdev);
>  	qda_cb_unpopulate(qdev);
>  	qda_deinit_device(qdev);
> +	qda_deinit_remote_heap(qdev);
>  }

[Severity: High]
Can an unflushed ctx->put_work trigger a use-after-free on qdev and
qdev->ctx_xa during qda_rpmsg_remove()?

CPU0                     CPU1                        kworker
qda_rpmsg_cb()
  ...claim_response()
  complete(&ctx->work)
  schedule_work(put_work)
  drm_dev_exit(idx)
                         (caller wakes & closes fd)
                         qda_rpmsg_remove()
                           drm_dev_unplug()
                           qda_fastrpc_flush_pending()
                           qda_deinit_device()
                             xa_destroy(&ctx_xa)
                         (devres frees qdev)
                                                     ...context_put_wq()
                                                       ...context_free()
                                                         xa_erase(&ctx_xa)
                                                           <-- use-after-fr=
ee

qda_rpmsg_cb() exits drm_dev_enter() immediately after scheduling
ctx->put_work on system_wq, and neither qda_fastrpc_invoke_ctx nor
ctx->put_work holds a drm_dev reference.  Because send_ref_held is already
false, qda_fastrpc_flush_pending() skips ctx, so qda_deinit_device()
destroys ctx_xa and devres can free qdev before qda_fastrpc_context_put_wq()
runs xa_erase() and drm_gem_object_put().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D21
