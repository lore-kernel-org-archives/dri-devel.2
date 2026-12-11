Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80923606A339
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCb6XDUA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED38810E521;
	Fri, 11 Dec 2026 16:27:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4238E10E521
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:27:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EFECC43687;
 Fri, 11 Dec 2026 16:27:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12331F01563;
 Fri, 11 Dec 2026 16:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797006427;
 bh=snDWjDdfdF1IXC4/p1BpXz+7giM8seKQUIRqsorXZCQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XCb6XDUACemQJrNzQwqFojjwQW0Qen429qQCamIBRF8Kyu2WLu5PVRmAUD74olWEx
 v5XuTQqTxAsPQd4+hwiKqK5LM1kOCx5p+IIWz9h5fbTU4F9mRm4cEIrW0corGiq6ZH
 IcDCZjh0wJcLvSEb4cKwyl1AchpRZKJKZp25J0ZL7aZskljkeHj+E+PgZfxrHv7fLp
 +vO3DlWS9enyjdmdXmqGadu4WiQg4EkKGOC/E0Ghuzl96Crhiok3oAsLXnUdItSWJK
 1hrb6w4ant9olgdKtpHea9GYIxCy+0Awh9E/kE/YQ+CKXP40zfUNcN1EeBeMFBnc9P
 5BdQb5OMudASg==
Message-ID: <sashiko-outbox-263948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/4] drm/msm: Keep the objects of queued VM_BIND
 unmaps pinned
To: "Jiwoo Kim" <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211154649.1780-4-arpe1618@gmail.com>
References: <20261211154649.1780-1-arpe1618@gmail.com>
 <20261211154649.1780-4-arpe1618@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:27:07 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm: per-op dev->gem_lru_mutex locking in vm_op_enqueue()
--

commit 3d665e71d826258e3e2252ad02aa566fcd9928e9
Author: Jiwoo Kim <arpe1618@gmail.com>

drm/msm: Keep the objects of queued VM_BIND unmaps pinned

This commit pins GEM objects when their VM_BIND unmap operations are queued
in vm_op_enqueue() and unpins them once the unmaps are applied in
msm_vma_job_run() or msm_vma_job_free(), keeping the shrinker from evicting
or purging pages while they are still mapped.

> diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_=
gem_vma.c
> index 46f91a426882c..5849e19741d44 100644
> --- a/drivers/gpu/drm/msm/msm_gem_vma.c
> +++ b/drivers/gpu/drm/msm/msm_gem_vma.c
> @@ -496,6 +496,22 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _=
op)
>  	if (op->obj)
>  		drm_gem_object_get(op->obj);
> =20
> +	/*
> +	 * The VMA of an unmapped object is closed right after this, so the
> +	 * shrinker can no longer remove these pages from the pgtables.  The
> +	 * job's fence keeps the object busy until the job runs, but the
> +	 * scheduler signals the fence of a killed job before the job is freed
> +	 * and its unmaps are applied.  So keep the object pinned until its
> +	 * unmap is applied, see vm_bind_job_apply_ops().
> +	 */
> +	if (op->op =3D=3D MSM_VM_OP_UNMAP && op->obj) {
> +		struct drm_device *dev =3D arg->job->vm->drm;
> +
> +		mutex_lock(&dev->gem_lru_mutex);
> +		msm_gem_pin_obj_locked(op->obj);
> +		mutex_unlock(&dev->gem_lru_mutex);
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Can taking dev->gem_lru_mutex inside vm_op_enqueue() cause avoidable lock
contention on VM_BIND ioctls with many unmaps?

Unmapping or overwriting a sparse range with many VMAs calls vm_op_enqueue()
once per VMA, turning one global lock acquisition into one per op and
contending with concurrent submissions in submit_pin_objects() and
msm_job_run().

Since exec in msm_ioctl_vm_bind() holds each unmapped object's dma_resv lock
across vm_bind_job_prepare() (blocking drm_gem_lru_scan()), pinning could be
batched under one dev->gem_lru_mutex lock over job->vm_ops after
vm_bind_job_prepare(), matching vm_bind_job_pin_objects().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211154649.1780=
-1-arpe1618@gmail.com?part=3D3
