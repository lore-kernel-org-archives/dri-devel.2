Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982F0606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGiLUha1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8D32112150;
	Wed,  2 Dec 2026 11:44:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81BA5112152
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 11:44:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9732E620EE;
 Wed,  2 Dec 2026 11:44:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34A4F1F00893;
 Wed,  2 Dec 2026 11:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796211878;
 bh=lXKCJuLzPz1V8Gt5f0FqFO4YZPlIrX6vHx+aq3PVo30=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dGiLUha15E46klke+5Ocd7m1q7YkQ6mC5s5sLhFfKwZJTR7MaCjtqG+HU9NM9PjBz
 MlnUxZKA99yFrX71xn55J5bUAzEZyV2TWDWbeOOQnRH5sJaYxECtAck/AG+Wt6+Z5a
 sIZf9pHf/8J0lJUOWQ/OxLHJfu7Ni5Cyr52lqUwOLphm/0sY+GQmnXSNQNJUnCfKNb
 LMvlng3QktdWirPlK8h2hAz0Gjftndo4Bv+7jf3Yta22h6xsQOoxPXPr24etC7EBBc
 REc5QKfI9kKS3qzC5g31ff6Sn5AobjJDZbJf/tK+tQkMOOcEA+TcAwg8V60r6co6wJ
 BTXQKqQ1VDnFQ==
Message-ID: <sashiko-outbox-245629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] drm/sched: Add a
 drm_sched_job_add_dependency_unwrapped() helper
To: "Boris Brezillon" <boris.brezillon@collabora.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261202-panhtor-dep-skip-v4-2-f84482d7a49c@collabora.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
 <20261202-panhtor-dep-skip-v4-2-f84482d7a49c@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 11:44:37 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/sched: uninitialized ret in
  drm_sched_job_add_dependency_unwrapped()
--

commit dc051a66949e820e818fce4b58132d8dd22aa6c7
Author: Boris Brezillon <boris.brezillon@collabora.com>

drm/sched: Add a drm_sched_job_add_dependency_unwrapped() helper

This commit adds a helper that unwraps fence containers and registers each
contained dma_fence as an individual job dependency.

> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/sch=
eduler/sched_main.c
> index 5f123a5e39ff4..6449d74b5218d 100644
> --- a/drivers/gpu/drm/scheduler/sched_main.c
> +++ b/drivers/gpu/drm/scheduler/sched_main.c

[ ... ]

> @@ -708,6 +709,34 @@ int drm_sched_job_add_dependency(struct drm_sched_jo=
b *job,
>  }
>  EXPORT_SYMBOL(drm_sched_job_add_dependency);
> =20
> +/**
> + * drm_sched_job_add_dependency_unwrapped - unwrap the fence (if this is=
 a
> + * container) and add the resulting fences as job dependencies
> + * @job: scheduler job to add the dependencies to
> + * @fence: the dma_fence to add to the list of dependencies.
> + *
> + * Note that @fence is consumed in both the success and error cases.
> + *
> + * Returns:
> + * 0 on success, or an error on failing to expand the array.
> + */
> +int drm_sched_job_add_dependency_unwrapped(struct drm_sched_job *job,
> +					   struct dma_fence *fence)
> +{
> +	struct dma_fence *inner_fence;
> +	int ret;
> +
> +	dma_fence_unwrap_for_each(inner_fence, fence) {
> +		ret =3D drm_sched_job_add_dependency(job, dma_fence_get(inner_fence));
> +		if (ret)
> +			break;
> +	}
> +
> +	dma_fence_put(fence);
> +	return ret;
> +}

[Severity: High]
Should ret be initialized to 0 here?

dma_fence_unwrap_for_each() calls the out-of-line function
dma_fence_unwrap_first() and checks inner_fence before entering the loop
body.  If fence is NULL or a container yields no unsignaled inner fences,
the loop body does not run and ret is returned uninitialized, which also
triggers an uninitialized variable compiler warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-panhtor-de=
p-skip-v4-0-f84482d7a49c@collabora.com?part=3D2
