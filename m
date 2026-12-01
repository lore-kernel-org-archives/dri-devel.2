Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9512F606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2onsw6r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E2D510FB0A;
	Tue,  1 Dec 2026 17:03:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57F4D10FB0A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 17:03:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 732FA625F4;
 Tue,  1 Dec 2026 17:03:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 011B71F000C1;
 Tue,  1 Dec 2026 17:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796144609;
 bh=QR5jdpH2xCuBXQ279x4bjdFwwBbmmUpMklmvKEFRXMI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q2onsw6rW7ptvalKhTW+oswUNZFZ38JYv2IzwW46kT08gt6j4jYBgXHgj4JHhZRpK
 0iUbJiH33YtdogUHDfZjCy+FhYk1vTop8WMkx/VeOASFWvgV+T5pUm8zoWyIVg0aEe
 pBozfcQrqNvesQidSvYMkY6l35SYH83+8vIeqXunl+7JRxnMFdQXfJA+I0iyZbpdqP
 Aeontu3lfH52HRm/mkhCKOkqqwUpCdCeHY+6G6dSu3nSYdf7RqGCdMvFuaz6xc/KG0
 ijOnTtpJ2y1B6IRLxGaEdvD1ADqtZxsUQEmFa9LpoFo4jFaJeBLh74deQ4WV6dQE8s
 aAdBcNb0k6t9Q==
Message-ID: <sashiko-outbox-243781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dma-buf: improve robustness of dma_fence_unwrap_for_each
To: =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <ckoenig.leichtzumerken@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261201165600.9415-1-christian.koenig@amd.com>
References: <20261201165600.9415-1-christian.koenig@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:03:28 +0000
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
- [High] dma-buf: build failure in xe_sync_entry_add_deps() after unwrap
  macro change
--

commit aec8a67605f7a8aa3f0d24386ca64c094e746176
Author: Christian K=C3=B6nig <ckoenig.leichtzumerken@gmail.com>

dma-buf: improve robustness of dma_fence_unwrap_for_each

This commit adds a cleanup function for struct dma_fence_unwrap, embeds
the cursor inside dma_fence_unwrap_for_each() with __cleanup(), and
updates callers to pass two arguments instead of three.

> diff --git a/include/linux/dma-fence-unwrap.h b/include/linux/dma-fence-u=
nwrap.h
> index 7bfacdf79de21..1829e2a655b95 100644
> --- a/include/linux/dma-fence-unwrap.h
> +++ b/include/linux/dma-fence-unwrap.h
> @@ -32,27 +32,33 @@ struct dma_fence_unwrap {
>  	unsigned int index;
>  };
> =20
> -struct dma_fence *dma_fence_unwrap_first(struct dma_fence *head,
> -					 struct dma_fence_unwrap *cursor);
> -struct dma_fence *dma_fence_unwrap_next(struct dma_fence_unwrap *cursor);
> +struct dma_fence_unwrap dma_fence_unwrap_first(struct dma_fence *head,
> +					       struct dma_fence **fence);
> +void dma_fence_unwrap_next(struct dma_fence_unwrap *cursor,
> +			   struct dma_fence **fence);
> +void dma_fence_unwrap_cleanup(struct dma_fence_unwrap *cursor);
> +
> +/* Helper for dma_fence_unwrap_for_each(). Internal use only. */
> +#define __dma_fence_unwrap_for_each(fence, cursor, head)	\
> +	for (struct dma_fence_unwrap cursor			\
> +	     __cleanup(dma_fence_unwrap_cleanup)		\
> +	     =3D dma_fence_unwrap_first(head, &(fence)); fence;	\
> +	     dma_fence_unwrap_next(&cursor, &(fence)))
> =20
>  /**
>   * dma_fence_unwrap_for_each - iterate over all fences in containers
>   * @fence: current fence
> - * @cursor: current position inside the containers
>   * @head: starting point for the iterator
>   *
>   * Unwrap dma_fence_chain and dma_fence_array containers and deep dive i=
nto all
>   * potential fences in them. If @head is just a normal fence only that o=
ne is
>   * returned.
>   */
> -#define dma_fence_unwrap_for_each(fence, cursor, head)			\
> -	for (fence =3D dma_fence_unwrap_first(head, cursor); fence;	\
> -	     fence =3D dma_fence_unwrap_next(cursor))
> +#define dma_fence_unwrap_for_each(fence, head) \
> +	__dma_fence_unwrap_for_each(fence, __UNIQUE_ID(cursor), head)

[Severity: High]
Does changing dma_fence_unwrap_for_each() to take two arguments break the
build in xe_sync_entry_add_deps() when CONFIG_DRM_XE is enabled?

drivers/gpu/drm/xe/xe_sync.c:xe_sync_entry_add_deps() {
	struct dma_fence_unwrap iter;
    ...
	dma_fence_unwrap_for_each(fence, &iter, sync->fence) {
		/*
		 * There is no dma_fence_unwrap_stop() helper to drop the
		 * reference the iterator holds, so keep iterating without
		 * doing anything once an error has occurred.
		 */
		if (err || dma_fence_is_signaled(fence))
			continue;

		err =3D drm_sched_job_add_dependency(&job->drm,
						   dma_fence_get(fence));
	}
    ...
}

xe_sync_entry_add_deps() still passes three arguments to
dma_fence_unwrap_for_each() and retains the manual error-continuation
workaround.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201165600.9415=
-1-christian.koenig@amd.com?part=3D1
