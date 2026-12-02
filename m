Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE602606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRr2DaOg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2188D10EA85;
	Wed,  2 Dec 2026 14:42:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EECA411224C
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 14:42:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EE08161CE9;
 Wed,  2 Dec 2026 14:42:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04B791F00919;
 Wed,  2 Dec 2026 14:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796222564;
 bh=Krb9tE2NswxnCCGNsIo7qaBrvfBugcmcA1wfCDsxwJ0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kRr2DaOgTEwD2rWkFpQqeNuZTtn3EEpEzp0Bp2U44uruVH5BrSfAk/ZxYHQurEkYu
 T+IIZ1yoelvl3V2Xp1wik0EGYILNk2Rkc44BduG6S21VOG1Uoz/ZkDLRpbZqbHNhIb
 AhBNfDAcQ7oDU1WGwX/OSteyU34ldC02bgtW86IEFUAeKxJqGgOBubmu+74UNcJpmV
 NBY6Tdtu3P1i5VrjkAkvTYb3GQORuxsAYOM0/WtBwB4VMXgS5NMcnq3n+tB3/y79Yj
 1Q87zAyo639dfFmijVWOt15ExIGE5Z6MuXynsxjEjT7Pxs6R6NHjIWyfdXHP4sGz5z
 9K8HhKV0sAJ4w==
Message-ID: <sashiko-outbox-245984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dma-buf: improve robustness of
 dma_fence_unwrap_for_each v2
To: =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <ckoenig.leichtzumerken@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261202143509.6903-1-christian.koenig@amd.com>
References: <20261202143509.6903-1-christian.koenig@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:42:43 +0000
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
- [High] drm/xe: build failure in xe_sync_entry_add_deps() from
  unupdated unwrap macro
--

commit 146e2d47d9ca285371ff56e4898f49f8978c4427
Author: Christian K=C3=B6nig <ckoenig.leichtzumerken@gmail.com>

dma-buf: improve robustness of dma_fence_unwrap_for_each v2

This commit reworks dma_fence_unwrap_for_each() to manage its cursor
internally with a __cleanup(dma_fence_unwrap_cleanup) attribute and
updates callers to drop the explicit cursor argument.

> diff --git a/include/linux/dma-fence-unwrap.h b/include/linux/dma-fence-u=
nwrap.h
> index 7bfacdf79de21..31f9fdeddf286 100644
> --- a/include/linux/dma-fence-unwrap.h
> +++ b/include/linux/dma-fence-unwrap.h
[ ... ]
> @@ -32,27 +31,49 @@ struct dma_fence_unwrap {
[ ... ]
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
> + *
> + * Keeps a reference to the current chain node to ensure that the data s=
tructure
> + * can't be freed while iterating over the fences in it. This reference =
is
> + * automatically dropped when breaking out of the loop which will eventu=
ally
> + * free up the current fence element.
>   */
> -#define dma_fence_unwrap_for_each(fence, cursor, head)			\
> -	for (fence =3D dma_fence_unwrap_first(head, cursor); fence;	\
> -	     fence =3D dma_fence_unwrap_next(cursor))
> +#define dma_fence_unwrap_for_each(fence, head) \
> +	__dma_fence_unwrap_for_each(fence, __UNIQUE_ID(cursor), head)

[Severity: High]
Does changing dma_fence_unwrap_for_each() to take two arguments break
the build when CONFIG_DRM_XE is enabled?

Although the commit message notes that a conflict with drm-xe-next will
be resolved later, this tree already includes 3b8860fe2581 ("drm/xe:
Unwrap sync fences before adding them as job dependencies"), which still
passes three arguments:

drivers/gpu/drm/xe/xe_sync.c:xe_sync_entry_add_deps() {
	struct dma_fence_unwrap iter;
    ...
	dma_fence_unwrap_for_each(fence, &iter, sync->fence) {
    ...
}

Compiling drivers/gpu/drm/xe/xe_sync.c fails with a preprocessor error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202143509.6903=
-1-christian.koenig@amd.com?part=3D1
