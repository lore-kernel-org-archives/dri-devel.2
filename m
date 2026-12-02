Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99161606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=mw/9yUdU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AB3110E550;
	Wed,  2 Dec 2026 12:37:47 +0000 (UTC)
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA1C510E550
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:37:40 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfcjF0KpGz8spL;
 Wed, 02 Dec 2026 13:37:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796215057; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Keh4kQgWF6KCXfEc2ob3sZTKlCaJlxrDImk9U3JCVHY=;
 b=mw/9yUdU4UpTDLpPFpGC8l2bL0rr3n2PnkgAwlmKzAKYd2mHwQE3yzG1YM1eBxc+xhFfrU
 bb8ZBG6zAlR6laPoTgJvlmEMexqdihi5PINrLI3Zi3ZX3ou9IWAzuozLi5vEGFXzcahs1K
 94cihEp4lFB6oG6ffbK7wkCZd8xvvtTvY8SDMsQRWN9G55FQcV6KYjIAuV1dc/SyjHyFN0
 fVst0iUmQZ8YpfXDEYEkEtgHvTSUC4tVN2Cm2nCrvz0Oy7l07JheUaSwZr7oh9HxByV0TH
 CfFSQ9/V5Dy9JotydJNNMr2pAgxtZAEBhfJ+k13WyOQpjK1hIW8A0gH5DL65Rw==
Message-ID: <132576bb9d5bac3f5a51f739436d2d2db4106341.camel@mailbox.org>
Subject: Re: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at
 insertion time
From: Philipp Stanner <phasta@mailbox.org>
To: Boris Brezillon <boris.brezillon@collabora.com>, Steven Price	
 <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, Akash Goel	
 <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, Lukas
 Zapolskas	 <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Sumit Semwal	
 <sumit.semwal@linaro.org>, Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, Xianzhong Li	
 <xianzhong.li@nxp.com>
Date: Wed, 02 Dec 2026 13:37:34 +0100
In-Reply-To: <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
 <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: mj3fceyn1irhqp4ub1ce9xbtciktbq75
X-MBO-RS-ID: 1367a62cab68618b21f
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Yo Boris,

On Wed, 2026-12-02 at 12:34 +0100, Boris Brezillon wrote:
> All dependencies get added through drm_sched_job_add_dependency() or
> variants that call drm_sched_job_add_dependency() internally. At this
> point, the job is already attached an entity, and we can do the

typo, attached *to* an entity

[=E2=80=A6]

> =C2=A0	}
> diff --git a/drivers/gpu/drm/scheduler/sched_internal.h b/drivers/gpu/drm=
/scheduler/sched_internal.h
> index 32d3ddb820be..b7afed36b915 100644
> --- a/drivers/gpu/drm/scheduler/sched_internal.h
> +++ b/drivers/gpu/drm/scheduler/sched_internal.h

Personally, I'm not a huge fan of code in headers anymore since it
makes finding things more bothersome than when it'd be concentrated in
sched_entity.c; but I'm not sure whether the kernel has a policy on
that.

> @@ -122,6 +122,26 @@ drm_sched_entity_is_ready(struct drm_sched_entity *e=
ntity)
> =C2=A0	return true;
> =C2=A0}
> =C2=A0
> +/**
> + * drm_sched_entity_can_skip_dependency() - Check if a dependency can be=
 skipped.
> + * @entity: entity the dependency will be waited on

This reads confusing.

"entity for whose job the dependency will be set"?

> + * @fence: fence representing the dependency

Maybe call it dependency, or dep_fence?

> + *
> + * Returns true if the dependency can be skipped, false if it can't.

nit: Official kernel doc style says that the return statement should be
marked with "Return: "

> + */
> +static inline bool
> +drm_sched_entity_can_skip_dependency(struct drm_sched_entity *entity,
> +				=C2=A0=C2=A0=C2=A0=C2=A0 struct dma_fence *fence)
> +{
> +	/*
> +	 * Fence is a scheduled/finished fence from a job
> +	 * which belongs to the same entity, we can ignore
> +	 * fences from ourself
> +	 */

nit:
since you're already touching it, maybe wrapp the comment to 80 chars?

> +	return fence->context =3D=3D entity->fence_context ||
> +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fence->context =3D=3D entity->fenc=
e_context + 1;
> +}
> +
> =C2=A0void drm_sched_entity_stats_release(struct kref *kref);
> =C2=A0
> =C2=A0/**
> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/sch=
eduler/sched_main.c
> index 85a49e219837..5f123a5e39ff 100644
> --- a/drivers/gpu/drm/scheduler/sched_main.c
> +++ b/drivers/gpu/drm/scheduler/sched_main.c
> @@ -678,6 +678,11 @@ int drm_sched_job_add_dependency(struct drm_sched_jo=
b *job,
> =C2=A0	if (!fence)
> =C2=A0		return 0;
> =C2=A0
> +	if (drm_sched_entity_can_skip_dependency(job->entity, fence)) {
> +		dma_fence_put(fence);
> +		return 0;
> +	}


But otherwise cool patch. Just the other day I had been wondering why
we do that check so late currently.


Philipp
