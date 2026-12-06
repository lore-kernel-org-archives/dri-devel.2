Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4D3606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 09:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR1K102o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FA8E10E093;
	Sun,  6 Dec 2026 09:55:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E38510E093
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 09:55:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F011E414D7;
 Sun,  6 Dec 2026 09:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0BC31F0092B;
 Sun,  6 Dec 2026 09:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796550946;
 bh=tkjcLb/x5+9iUgo2+ik/htWTr2kCcEl/LIwXmG0u4Wk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GR1K102o2xrm+5T9zRsXNAXK/ABxVAsGazRn0nfEWQPrOto3ntCkbkVbim66snS1p
 P89Az8tseFy1MotIkiXvwqseS8c6gC35wPKI1AyU8ifEd+Ci3qLy+PykZ7RVEYZUBR
 Jd4ouL0Hz+8bOa5IZPRCSSCgXLn747WesBRp707d75FrgH5PCT8nKpgRfotba870t5
 zg8KIG/sS8DOa7Fc1AfIrWJS6/dyRdTPpFiprN7JEJK5lF15sr0lugqJApnpAsCmJY
 CmBmaf+Fv2wOi0wPQm5Sy9s6cr+cX1wg8ocKRNShbwIKP/5XGzu0Xit2MV6oUfUwwb
 KfmfBhSYSyAcg==
Message-ID: <sashiko-outbox-252323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/sched: Preserve entity->rq when no schedulers are
 ready
To: "Li Sheng" <wirsbf@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261206094023.852192-1-wirsbf@gmail.com>
References: <20261206094023.852192-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 09:55:46 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/sched: drm_sched_entity_select_rq() keeps stale rq after
  modify_sched()
- [Low] drm/sched: Fixes tag omits commit 6d602e031103 causing job_arm()
  NULL deref
--

commit b8d58e95ebd7d6e73372c0375a79af277cf8b3a9
Author: Li Sheng <wirsbf@gmail.com>

> drm/sched: Preserve entity->rq when no schedulers are ready
>
> Commit 2df5efb45425 ("drm/sched: Remove redundant entity->rq
> initialization and checks") removed the !entity->rq checks from
> drm_sched_entity_kill(), drm_sched_entity_flush(), and
> drm_sched_job_init() under the assumption that entity->rq can never be
> NULL once an entity is initialized.
>
> However, when a multi-scheduler entity calls
> drm_sched_entity_select_rq() and all schedulers in entity->sched_list
> have !sched->ready (for example when amdgpu marks rings not ready
> during reset or teardown), drm_sched_pick_best() returns NULL and
> drm_sched_entity_select_rq() overwrites entity->rq with NULL.
> Immediately afterwards, drm_sched_job_arm() dereferences
> entity->rq->sched unconditionally, and drm_sched_entity_push_job(),
> drm_sched_entity_kill(), drm_sched_entity_flush(), and
> drm_sched_entity_wakeup() likewise assume entity->rq is non-NULL.
>
> Keep the existing entity->rq (and entity->sched_list) when
> drm_sched_pick_best() returns NULL, matching single-scheduler entities
> and preserving the entity->rq !=3D NULL invariant. Also drop the stale
> -ENOENT warning from the drm_sched_job_init() kernel-doc comment left
> behind by commit 2df5efb45425.
>
> Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initializati=
on and checks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>

[Severity: Low]
Should this also cite 6d602e031103 ("drm/sched: move calling
drm_sched_entity_select_rq") in a Fixes tag?

That commit moved drm_sched_entity_select_rq() out of drm_sched_job_init()
and into drm_sched_job_arm() right before the unconditional entity->rq->sch=
ed
dereference, so stable trees predating 2df5efb45425 ("drm/sched: Remove
redundant entity->rq initialization and checks") already hit the crash.
Citing only the later commit will keep the fix out of those LTS branches.

It may also be cleaner to split the drm_sched_job_init() comment removal in=
to
a separate patch, since those older stable kernels still return -ENOENT the=
re.

> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/s=
cheduler/sched_entity.c
> index 03e68b4102d50..2fc6802e7c547 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -595,14 +595,16 @@ void drm_sched_entity_select_rq(struct drm_sched_en=
tity *entity)
>  	}
> =20
>  	sched =3D drm_sched_pick_best(entity->sched_list, entity->num_sched_lis=
t);
> -	rq =3D sched ? sched->sched_rq[entity->rq_priority] : NULL;
> -	if (rq !=3D entity->rq) {
> -		drm_sched_rq_remove_entity(entity->rq, entity);
> -		entity->rq =3D rq;
> -	}
> +	if (sched) {
> +		rq =3D sched->sched_rq[entity->rq_priority];
> +		if (rq !=3D entity->rq) {
> +			drm_sched_rq_remove_entity(entity->rq, entity);
> +			entity->rq =3D rq;
> +		}
> =20
> -	if (entity->num_sched_list =3D=3D 1)
> -		entity->sched_list =3D NULL;
> +		if (entity->num_sched_list =3D=3D 1)
> +			entity->sched_list =3D NULL;
> +	}
> =20
>  	spin_unlock(&entity->lock);
>  }

[Severity: Medium]
Can keeping the existing entity->rq here leave it pointing to a scheduler
that is no longer in entity->sched_list after drm_sched_entity_modify_sched=
()?

drm_sched_entity_modify_sched() replaces entity->sched_list without updating
entity->rq, relying on drm_sched_entity_select_rq() to migrate the entity.
In amdgpu, vcn_v4_0_limit_sched() uses this to restrict AV1 jobs to VCN0 on
dual-instance GPUs.

If entity->rq was on VCN1 and VCN0 has !sched->ready (for example after a
failed ring test or via amdgpu_debugfs_vcn_sched_mask_set()), entity->rq
stays on VCN1 and drm_sched_job_arm() dispatches the AV1 job to VCN1 hardwa=
re
that does not support it, risking GPU hangs or misexecution.

When drm_sched_pick_best() returns NULL and entity->rq->sched is no longer =
in
entity->sched_list, moving entity->rq to
entity->sched_list[0]->sched_rq[entity->rq_priority] (when sched_rq is
non-NULL, matching drm_sched_entity_init()) would preserve both invariants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206094023.8521=
92-1-wirsbf@gmail.com?part=3D1
