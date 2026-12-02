Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0EF606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CbMrLDCi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF0B010FF3D;
	Wed,  2 Dec 2026 08:37:21 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E36910E00C;
 Wed,  2 Dec 2026 08:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796200633;
 bh=bvB3iStdbhdGBw+fnPU3Qq5Gxx3Dl3N5pwsSJnHjCgc=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=CbMrLDCi3QM6YFbOJr/zmgPC3CWHNrCz6xdnbmdIBM4py/bELLMX9KYCfgh+0MYAs
 5HcYiNC7+s508gEWoq8EiwaomQhKu3mTmiaEYhPWSrjQYiWFhnyvShgK6dBHye3s2O
 Ga2M8fK2JGzPn0My+wMHRE8Wi0xVYlHc95qtC7rXADkdCCZqDu1xJlN2HR8urlHH5G
 kMuRI8vyKKh0KkpOuGBbjA82xl/xL1BPf4jEI/YsxMoXYndcrjTcvSxwOm2NqHgK/W
 m9qb6b0fMy1AGXSm+tZPkMnWxSpsq7ImwWNka/5K6Ks18xW54ol9BF0vd47DINLlhv
 XC7MSaJvW9jcw==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id BC18B17E03F1;
 Wed, 02 Dec 2026 09:37:12 +0100 (CET)
Date: Wed, 2 Dec 2026 09:37:07 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: "Christian =?UTF-8?B?S8O2bmln?=" <ckoenig.leichtzumerken@gmail.com>
Cc: christian.koenig@amd.com, tursulin@ursulin.net, phasta@mailbox.org,
 dakr@kernel.org, erhan.bilgili@gmail.com, sumit.semwal@linaro.org,
 alessio.belle@imgtec.com, luigi.santivetti@imgtec.com,
 thierry.reding@kernel.org, mperttunen@nvidia.com, kraxel@redhat.com,
 gurchetansingh@chromium.org, dri-devel@lists.freedesktop.org,
 imagination@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 virtualization@lists.linux.dev
Subject: Re: [PATCH] dma-buf: improve robustness of dma_fence_unwrap_for_each
Message-ID: <20261202093707.6967cdc3@fedora1.home>
In-Reply-To: <20261201165600.9415-1-christian.koenig@amd.com>
References: <20261201165600.9415-1-christian.koenig@amd.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  1 Dec 2026 17:55:59 +0100
"Christian K=C3=B6nig" <ckoenig.leichtzumerken@gmail.com> wrote:

> The macro dma_fence_unwrap_for_each() is used to deep dive into fences in
> chain and array containers.
>=20
> To guarantee correct functionality it does this by keeping a reference to
> chain elements in the iterator structure. But so far there was no well
> defined cleanup procedure for the iterator when breaking out of the loop
> early.
>=20
> Some code implemented dropping the reference manually, but Erhan now found
> another issue in an error path in amdgpu.
>=20
> Fix this for good, provide a proper cleanup function which is
> automatically used with a guard and remove the workarounds spread around
> in the calling code.
>=20
> Signed-off-by: Christian K=C3=B6nig <christian.koenig@amd.com>

Thanks for pushing that through, I've rebased my panthor changes on top
and will post a new version shortly.

> Reported-by: Erhan Bilgili <erhan.bilgili@gmail.com>
> ---
>  drivers/dma-buf/dma-buf.c                     |  5 +-
>  drivers/dma-buf/dma-fence-unwrap.c            | 58 ++++++++++++-------
>  drivers/dma-buf/st-dma-fence-unwrap.c         | 27 +++------
>  drivers/dma-buf/sync_file.c                   |  5 +-
>  .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.c   |  6 +-
>  drivers/gpu/drm/imagination/pvr_sync.c        | 14 ++---
>  drivers/gpu/drm/tegra/submit.c                |  6 +-
>  drivers/gpu/drm/virtio/virtgpu_submit.c       |  7 +--
>  include/linux/dma-fence-unwrap.h              | 35 ++++++-----

The core changes are

Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>

just one comment below.


> +/**
> + * dma_fence_unwrap_cleanup - cleanup the cursor should we exit early
> + * @cursor: current position inside the containers
> + *
> + * Drop the fence reference inside the cursor should we exit the unwrap =
loop
> + * early.
> + */
> +void dma_fence_unwrap_cleanup(struct dma_fence_unwrap *cursor)
> +{
> +	dma_fence_put(cursor->chain);
> +}
> +EXPORT_SYMBOL_GPL(dma_fence_unwrap_cleanup);

This feels like a good candidate for a static inline declaration in
dma-fence-unwrap.h. This way, the compiler can see through it and
inline things. I guess LTO could to that too, but I tend to think it's
slightly better when this sort of inlining is done at compile time.
