Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552DA606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaH1pP3f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE41F10F49D;
	Mon, 21 Dec 2026 09:30:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BD3110F49D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:30:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 408F861227;
 Mon, 21 Dec 2026 09:30:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D476C1F000DA;
 Mon, 21 Dec 2026 09:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797845406;
 bh=7TI+lVfvYjm+JmyXPu6QClfRppETy/PPFIt9ZUhElUo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NaH1pP3f3yAlFevZN2LgyfeecvDyO5rAxp1ZrY5qdQ4JlQnGpSfFmkKBIVbEC8yxh
 VBvnnLFuZjuHmcrlao/7JpXlSQba3DNP0xJWCoUMpU8ag4VgyKdMumyWp4SQFlGyh/
 1yjyXwQR0qfFOtkfLElHBmYyB7vy2KKLIOVTHLdNucEycY3fi9SFejGcapxTvK0Z9z
 mjhdaIB9Nw6StlDCCQxe3Lq6Py/DTBJf22Y7/9zDwvpAf+4apRv8KDPJaKWPCTBopi
 dGozK9u/IPB2eBTlR8PDZ8vdu33kixXK+R72W46z3MQHh7Tfk4j6lZGFeoXxUTPJgv
 AhIzUIuCe3gkQ==
Message-ID: <sashiko-outbox-281341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] drm/msm/a6xx: don't leak pwrup_reglist_bo
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-6-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-6-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:30:05 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm: a6xx_ucode_unload() frees pwrup_reglist_bo racing
  sel_worker()
--

commit 96c14fa1286180c6cb9b55efde9832588477b772
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/msm/a6xx: don't leak pwrup_reglist_bo

This commit frees pwrup_reglist_bo and clears pwrup_reglist_ptr and
pwrup_reglist_emitted in a6xx_ucode_unload() so they are released on load
failures and during GPU teardown.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index d419287c53f6b..6dc8a36d70487 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> @@ -1078,6 +1078,11 @@ static void a6xx_ucode_unload(struct msm_gpu *gpu)
>  	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
>  	a6xx_gpu->shadow_bo =3D NULL;
>  	a6xx_gpu->shadow =3D NULL;
> +
> +	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
> +	a6xx_gpu->pwrup_reglist_bo =3D NULL;
> +	a6xx_gpu->pwrup_reglist_ptr =3D NULL;
> +	a6xx_gpu->pwrup_reglist_emitted =3D false;
>  }
> =20
>  static int a6xx_ucode_load(struct msm_gpu *gpu)

[Severity: Medium]
Can freeing pwrup_reglist_bo here race with sel_worker() during GPU
unbind?

a6xx_destroy() calls a6xx_ucode_unload() without holding gpu->lock or
gpu->perfcntr_lock, and before adreno_gpu_cleanup() drains
ring->sched.submit_wq via msm_ringbuffer_destroy() -> drm_sched_fini().

CPU0 (unbind)                     CPU1 (submit_wq)
                                  sel_worker()
                                    pm_runtime_get_if_active()
msm_perfcntr_suspend_locked()
  cancel_work(&stream->sel_work)
a6xx_destroy()
  a6xx_ucode_unload()
    msm_gem_kernel_put(...)
    pwrup_reglist_ptr =3D NULL
                                    a6xx_perfcntr_configure()
                                      lock =3D pwrup_reglist_ptr
                                      lock->ifpc_list_len  <-- use-after-fr=
ee
  adreno_gpu_cleanup()
    ... -> drm_sched_fini()

Because msm_perfcntr_suspend_locked() uses asynchronous cancel_work() and
leaves perfcntrs->stream set, an already-running sel_worker() is not
waited on.  Since gpu->needs_hw_init remains false across suspend and
unbind, sel_worker() proceeds into a6xx_perfcntr_configure().

On A7xx and newer targets, a6xx_perfcntr_configure() then hits
WARN_ON(!a6xx_gpu->pwrup_reglist_emitted) and dereferences or writes
through pwrup_reglist_ptr, causing a NULL pointer dereference or
use-after-free on unmapped vmalloc memory.

Synchronously cancelling perfcntr work before a6xx_ucode_unload() runs in
a6xx_destroy() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-dpu_unbind=
_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=3D6
