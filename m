Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC645606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 22:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqkAmCXx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34D2910E068;
	Thu, 24 Dec 2026 22:25:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D59C10E068
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 22:24:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4F82D60126;
 Thu, 24 Dec 2026 22:24:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94401F000DA;
 Thu, 24 Dec 2026 22:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798151093;
 bh=Zn+qMUV7/2NMA6fPaE1jnGWA38Bs5gtQILn7Edzvzx8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LqkAmCXxQOGRMhuEM9HWsC70ga2ZpfiLklHiGiNu3te6UWd0qy926GSNpjaFM/hIS
 wGYp9Jx0bVjdWsXoPdimYDHnc69Zj8jRxzILQOlHHvHpHtKk4wvcPK8d7deIQD8m2J
 TbeUjFaNoOBnmQA62uf1dXM2/m5X3sjre89M78I1HbrowLqcsSkYFzxBoKczXFZpfJ
 1cpSctsUie8rI+ksMr8LNH9KYUgtLzNNtWCrjLwQiwn+qLrnrv7HhXm17Gl6U8yDai
 Nh4YDcEGGGfnrjJSS8Z2kllePDIiUoRwS0zm9gBLTaEIz8/Wvl4ggj/+2+V5QqUXxs
 9WZ4gzNVLMYdA==
Message-ID: <sashiko-outbox-287720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] misc: fastrpc: do not use the DMA API after the channel
 is removed
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
References: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 22:24:52 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] misc: fastrpc: fastrpc_buf_free() permanently leaks coherent
  DMA/CMA buffers
- [High] misc: fastrpc: fastrpc_free_map() skips unmap but still calls
  dma_buf_detach()
- [Medium] misc: fastrpc: dma_sem contention and false sharing in
  fastrpc_channel_ctx
--

commit 71328333e432f485a93d415b5294c299ecbe10bd
Author: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

misc: fastrpc: do not use the DMA API after the channel is removed

This commit adds a rwsem (dma_sem) and a dma_dead flag to
fastrpc_channel_ctx to gate DMA API calls on session and rpmsg devices,
marking the channel dead before those devices are removed.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 283521a70ecfa..dca90e442de98 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -336,6 +337,13 @@ struct fastrpc_channel_ctx {
>  	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
>  	struct fastrpc_device *secure_fdevice;
>  	struct fastrpc_device *fdevice;
> +	/*
> +	 * Read side: DMA API calls on the session devices and on the rpmsg
> +	 * device. Write side: fastrpc_dma_kill(), which sets dma_dead before
> +	 * those devices go away.
> +	 */
> +	struct rw_semaphore dma_sem;
> +	bool dma_dead;
>  	bool secure;
>  	bool unsigned_support;
>  	bool poll_mode_supported;

[Severity: Medium]
Does taking a channel-wide rw_semaphore on dma_sem introduce unnecessary
cacheline contention on every FastRPC invocation?

Every fastrpc_internal_invoke() acquires and releases dma_sem in
__fastrpc_buf_alloc() and again in fastrpc_buf_free(), even though the write
side fastrpc_dma_kill() only runs once during teardown.

In struct fastrpc_channel_ctx, dma_sem also shares a 64-byte cacheline with
the read-mostly flags and atomic_t ctx_seq, which fastrpc_context_alloc()
increments on every invoke.  This causes cacheline bouncing across CPUs and
sessions sharing a DSP channel.

A per-CPU read-side primitive such as percpu_rw_semaphore or SRCU would
avoid shared-cacheline bouncing on the invoke path.

[ ... ]

> @@ -417,8 +466,11 @@ static void fastrpc_free_map(struct kref *ref)
>  				return;
>  			}
>  		}
> -		dma_buf_unmap_sgt_unlocked(map->attach, map->table,
> -					   DMA_BIDIRECTIONAL);
> +		if (fastrpc_dma_get(map->fl->cctx)) {
> +			dma_buf_unmap_sgt_unlocked(map->attach, map->table,
> +						   DMA_BIDIRECTIONAL);
> +			fastrpc_dma_put(map->fl->cctx);
> +		}
>  		dma_buf_detach(map->buf, map->attach);
>  		dma_buf_put(map->buf);
>  	}

[Severity: High]
Can skipping dma_buf_unmap_sgt_unlocked() leak exporter pins and sg_tables,
while the following dma_buf_detach() triggers a use-after-free on sess->dev?

When an imported dma-buf is freed after fastrpc_dma_kill(), bypassing
dma_buf_unmap_sgt_unlocked() skips ops->unmap_dma_buf() and ops->unpin().
For static attachments to exporters such as DRM GEM, this leaves the backing
memory permanently pinned and leaks the exporter's sg_table.

The dma_buf_detach() call immediately afterward still passes the freed
session device (map->attach->dev) to dmabuf->ops->detach() and
trace_dma_buf_detach() (which calls dev_name()), causing a use-after-free.

[ ... ]

> @@ -486,8 +538,15 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
>  	if (!buf)
>  		return;
> =20
> -	dma_free_coherent(buf->dev, buf->size, buf->virt,
> -			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
> +	if (fastrpc_dma_get(buf->fl->cctx)) {
> +		dma_free_coherent(buf->dev, buf->size, buf->virt,
> +				  fastrpc_ipa_to_dma_addr(buf->fl->cctx,
> +							  buf->dma_addr));
> +		fastrpc_dma_put(buf->fl->cctx);
> +	} else {
> +		pr_warn_ratelimited("fastrpc: channel removed, leaking a %llu byte buf=
fer\n",
> +				    buf->size);
> +	}
>  	kfree(buf);
>  }

[Severity: High]
Does skipping dma_free_coherent() here cause an unbounded leak of coherent
DMA/CMA memory across suspend/resume or DSP restart cycles?

Whenever a daemon such as cdsprpcd holds /dev/fastrpc-* open across
fastrpc_rpmsg_remove(), every buffer freed afterward loses its backing pages
permanently, eventually exhausting finite CMA or reserved DMA pools.

Although the commit message notes that userspace may still have buffers
mapped, fastrpc_fops has no .mmap callback.  Kernel-only buffers such as
fl->init_mem (at least 2 MiB per user PD) and fl->mmaps cannot be mmapped by
userspace, yet fastrpc_user_free() leaks them along with exported dma-bufs.

Releasing kernel-only buffers before destroying the CB devices and
decoupling exported dma-buf backing storage from those transient devices
would allow the pages to be freed instead of leaked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224220647.2890=
33-1-ramonjesusmiranda@gmail.com?part=3D1
