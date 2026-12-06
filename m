Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D11606A326
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLCJTS5o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1F3310E3A7;
	Sun,  6 Dec 2026 11:45:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 302BC10E16D
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:45:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E4F6F40864;
 Sun,  6 Dec 2026 11:45:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63B71F0092B;
 Sun,  6 Dec 2026 11:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796557501;
 bh=1NorFOfQ4+NyfhdPfW8XJkGELDSfB5R3xDSaIArhy18=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gLCJTS5o/mxGn3bOxNg2H7XBzR7G8bZjllgfSKswHUfucPxnuIpGlcnnGnCNu9TmW
 UAeBzRjhGTs9FC93G/rSalETWnT7UxC30FDxgJ+gUGktdDLOK/ZVzqa3+VQ017LG89
 eCPZNAHpfObMahLlPLAYjzxp9FIlJfmt5gGQB+fKLYWOuN91d8+FQ1j9BVbQBr7RTv
 dKBtgOKw7ApCzC+hB2bjBVZbp9YT1kxkJ9AvnvxHWSJx2PgNMDXb68IZoRMVzkv83C
 BUkSDS+DfMbptte0zCS7+CmAWrDojAGEMcyX/Se68mINfe8xn07BUoKmBeyGQdY9Np
 iKSh3nJ9hjQig==
Message-ID: <sashiko-outbox-252384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/sched: Preserve entity->rq when no schedulers
 are ready
To: "Li Sheng" <wirsbf@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261206112958.929358-1-wirsbf@gmail.com>
References: <20261206112958.929358-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 11:45:01 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/sched: drm_sched_entity_select_rq() leaves sched NULL on
  in_list match
--

commit 12d307fa49b22b337add7264710f12a2091c4891
Author: Li Sheng <wirsbf@gmail.com>

drm/sched: Preserve entity->rq when no schedulers are ready

This commit updates drm_sched_entity_select_rq() so that when
drm_sched_pick_best() returns NULL, entity->rq is preserved if its
scheduler is still in entity->sched_list, or otherwise switched to
entity->sched_list[0] instead of being overwritten with NULL.

> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/s=
cheduler/sched_entity.c
> index 03e68b4102d50..de9e1e75fbb80 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -595,14 +595,33 @@ void drm_sched_entity_select_rq(struct drm_sched_en=
tity *entity)
>  	}
> =20
>  	sched =3D drm_sched_pick_best(entity->sched_list, entity->num_sched_lis=
t);
> -	rq =3D sched ? sched->sched_rq[entity->rq_priority] : NULL;
> -	if (rq !=3D entity->rq) {
> -		drm_sched_rq_remove_entity(entity->rq, entity);
> -		entity->rq =3D rq;
> +	if (!sched) {
> +		bool in_list =3D false;
> +		unsigned int i;
> +
> +		for (i =3D 0; i < entity->num_sched_list; ++i) {
> +			if (entity->rq &&
> +			    entity->sched_list[i] =3D=3D entity->rq->sched) {
> +				in_list =3D true;
> +				break;
> +			}
> +		}
> +
> +		if (!in_list && entity->num_sched_list &&
> +		    entity->sched_list[0] && entity->sched_list[0]->sched_rq)
> +			sched =3D entity->sched_list[0];
>  	}
> =20
> -	if (entity->num_sched_list =3D=3D 1)
> -		entity->sched_list =3D NULL;
> +	if (sched) {
> +		rq =3D sched->sched_rq[entity->rq_priority];
> +		if (rq !=3D entity->rq) {
> +			drm_sched_rq_remove_entity(entity->rq, entity);
> +			entity->rq =3D rq;
> +		}
> +
> +		if (entity->num_sched_list =3D=3D 1)
> +			entity->sched_list =3D NULL;
> +	}

[Severity: Medium]
When in_list is true, does leaving sched as NULL skip updating
entity->rq after a priority change?

Under FIFO and RR policies, drm_sched_entity_set_priority() only updates
entity->rq_priority and relies on drm_sched_entity_select_rq() to move
entity->rq.  If amdgpu_ctx_set_entity_priority() runs while all
schedulers are not ready, entity->rq stays on the stale run-queue.

Skipping the if (sched) block also leaves entity->sched_list non-NULL
when entity->num_sched_list =3D=3D 1, such as after vcn_v3_0_limit_sched().
Later idle submissions then miss the !entity->sched_list fast path and
repeat un-ratelimited DRM_WARN() messages in drm_sched_pick_best().

Assigning sched =3D entity->rq->sched on an in_list match (when sched_rq
is non-NULL) would handle both the priority run-queue update and the
single-scheduler cleanup consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206112958.9293=
58-1-wirsbf@gmail.com?part=3D1
