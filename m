Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852CA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ym/yCHRs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7104113501;
	Fri, 11 Dec 2026 16:10:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04732113501
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:10:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4E33B6277F;
 Fri, 11 Dec 2026 16:10:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5E851F01566;
 Fri, 11 Dec 2026 16:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797005415;
 bh=J/g3ZSCsmkFtWyU/3ajga9FRe6mt1gmMgp0yGLpORc0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ym/yCHRszrF/muXpJsanVHFDqZ/avrIkzyJEIUd+Nvj78haEsdNJsJZ95YDuzt1dA
 yCOiJReMCQkTQWu0N8TNp/4xH6/OdSG0duvndKqa1d4PBwXxCze8fxCVUrP20nIgEo
 4koMrxCrwDTQKUxhhReU1LiXHNIqpYrcODt+d+ynu9J2GPtG3pdvy6f6xSQccN/aae
 iMKDMo2efj4A0+aPEYgQZTEE02fvPzbOIuQ8kysGcRM5IHJKDS7DmKZhKoCJZrpBOZ
 5wp5I6flzWnNcPuOP0tpvKQKB4CVAfpImX3+O5b7Vi4Z1s4hvfiYmZwfK6bpwgF3YO
 gk5PESzh2mrhg==
Message-ID: <sashiko-outbox-263917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/4] drm/msm: Release the pins and ops of a killed
 VM_BIND job
To: "Jiwoo Kim" <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211154649.1780-3-arpe1618@gmail.com>
References: <20261211154649.1780-1-arpe1618@gmail.com>
 <20261211154649.1780-3-arpe1618@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:10:14 +0000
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
- [Low] drm/msm: redundant msm_gem_vm_unusable() call in
  msm_vma_job_free()
--

commit 6c8f8ba963686c805857aba96ba4d853c98a1f1c
Author: Jiwoo Kim <arpe1618@gmail.com>

drm/msm: Release the pins and ops of a killed VM_BIND job

This commit applies queued unmap ops, marks the VM unusable, and unpins
the BOs when the scheduler frees a killed VM_BIND job, while splitting
out vm_bind_job_free() for the msm_ioctl_vm_bind() error path.

> diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_=
gem_vma.c
> index 9b641fae5f1ef..46f91a426882c 100644
> --- a/drivers/gpu/drm/msm/msm_gem_vma.c
> +++ b/drivers/gpu/drm/msm/msm_gem_vma.c

[ ... ]

> @@ -832,6 +869,34 @@ msm_vma_job_free(struct drm_sched_job *_job)
>  	kfree(job);
>  }
> =20
> +static void
> +msm_vma_job_free(struct drm_sched_job *_job)
> +{
> +	struct msm_vm_bind_job *job =3D to_msm_vm_bind_job(_job);

[ ... ]

> +	if (!list_empty(&job->vm_ops)) {
> +		vm_bind_job_apply_ops(job, -ECANCELED);
> +		msm_gem_vm_unusable(job->vm);
> +	}

[Severity: Low]
Is the msm_gem_vm_unusable() call needed here?

vm_bind_job_apply_ops(job, -ECANCELED) already sets vm->unusable under
vm->mmu_lock.  Calling msm_gem_vm_unusable() afterward takes
vm->mmu_lock again and, when vm_log_shift is non-zero, dumps the whole
VM log ring buffer without checking if vm->unusable was already set.

When SIGKILL tears down an entity with pending VM_BIND jobs,
drm_sched_entity_kill() calls msm_vma_job_free() for each job.  This
adds an extra vm->mmu_lock round-trip per killed job and, with
vm_log_shift enabled, floods the kernel log while holding vm->mmu_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211154649.1780=
-1-arpe1618@gmail.com?part=3D2
