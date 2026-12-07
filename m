Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C59606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WD8snmd/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3A0810E073;
	Mon,  7 Dec 2026 11:53:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5145910E073
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 11:53:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6DD126200E;
 Mon,  7 Dec 2026 11:53:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 136541F00936;
 Mon,  7 Dec 2026 11:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796644413;
 bh=sx9XXS8vHb+HxmnLIdmw1N9tGonLZhJ7YDRc7whE41k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WD8snmd/e5o1jyRflik0cmQantJWZQ3huNoFt1nONZz0EztqRlCDK755xWHvJPgSM
 iBh4YRjzc5Qc4aasNSTMlyK3leelWcxuFPFCW0VHL6XHdd4dge31qhzP01WAqMrEcL
 efsxWEPk5V23BIH3ojR/qd6EO971b23XBz8ceJ0kmoWR2ml2EOcNIuaFjDBxoh9Tl1
 z3m1VdZAy0EopMOus49OCZBxNk5PQll7EANzsDPZWLIJILE9k0obsWFEdhYmfxJR52
 N+E2D3xgkMu5kLCPG+E4udZTIv+y9hCbAqAfYSruUBxoN+VSsmG/K856iyaXQjainA
 w7nN5IUo/urSA==
Message-ID: <sashiko-outbox-253945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/sched: Preserve entity->rq when no schedulers
 are ready
To: "Li Sheng" <wirsbf@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207112959.1981265-1-wirsbf@gmail.com>
References: <20261207112959.1981265-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:53:32 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/sched: drm_sched_entity_select_rq() keeps stale rq after
  modify_sched
--

commit f7cb43e84924386619c2131202e527dbf6d0a669
Author: Li Sheng <wirsbf@gmail.com>

drm/sched: Preserve entity->rq when no schedulers are ready

This commit updates drm_sched_entity_select_rq() to leave entity->rq and
entity->sched_list unchanged when drm_sched_pick_best() returns NULL.

> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/s=
cheduler/sched_entity.c
> index 03e68b4102d50..326f6a4cdc545 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -596,13 +596,15 @@ void drm_sched_entity_select_rq(struct drm_sched_en=
tity *entity)
> =20
>  	sched =3D drm_sched_pick_best(entity->sched_list, entity->num_sched_lis=
t);
>  	rq =3D sched ? sched->sched_rq[entity->rq_priority] : NULL;
> -	if (rq !=3D entity->rq) {
> -		drm_sched_rq_remove_entity(entity->rq, entity);
> -		entity->rq =3D rq;
> -	}
> +	if (rq) {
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

[Severity: Medium]
Can skipping the entity->rq update leave entity->rq pointing to a stale
scheduler outside entity->sched_list after drm_sched_entity_modify_sched()?

On multi-VCN AMD GPUs, if VCN0 is not ready while VCN1 is, an entity binds
to VCN1. When userspace submits an AV1 job, vcn_v4_0_limit_sched() calls
drm_sched_entity_modify_sched() to restrict entity->sched_list to VCN0,
followed by drm_sched_job_arm() -> drm_sched_entity_select_rq().

Because drm_sched_pick_best() returns NULL for unready VCN0, entity->rq
stays on ready VCN1. drm_sched_job_arm() then dispatches the VCN0-only AV1
job to VCN1 hardware (which lacks AV1 support), bypassing the ready check
in amdgpu_ib_schedule() and causing VCN1 hangs and GPU resets.

Falling back to an initialized scheduler from entity->sched_list when
drm_sched_pick_best() returns NULL would switch entity->rq to VCN0 so
amdgpu_ib_schedule() rejects the job with -EINVAL instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207112959.1981=
265-1-wirsbf@gmail.com?part=3D1
