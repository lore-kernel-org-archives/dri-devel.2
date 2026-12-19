Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6BB606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 16:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fk/wcPCh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD0F110E873;
	Sat, 19 Dec 2026 16:52:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACDE610E873
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 16:52:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 875DB600B4;
 Sat, 19 Dec 2026 16:52:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF0A1F000D9;
 Sat, 19 Dec 2026 16:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797699151;
 bh=vuQ1/C12TfErAmg+J3jZU2oG0uIMuyTAYdRRDxTh2yE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fk/wcPChPTIsDQSamJdvMc/I8EGlXpfwa8ACdSqyYfPjWsNXWn9SDDJingG7Bzoqo
 UCz6Cp/Kyu+mM68HQwUqAouV2nb6VyGNRNQiVlOHjn3ASgDILdBy+qZkQDTdaz6TZ8
 w78yE7xJ/utd9AEVqTRObBaTG2i1gRZmwOsOM4roHaG/AbgiDnR7iN40l1i0nXPEBl
 koUse8zP1qSTSfPXj6puxya1gVrbcaVxDDZdx+YjLl176/S6ZJGbWryNYZ1pH9afNV
 JpE3Ol+4fSCa+V3DfgBeNMEe8jzPrxJlg8a4O5hdDLRfTSZsHx2I7Pqh+4dIYUzqv2
 H7Q3Eh5192/qg==
Message-ID: <sashiko-outbox-279687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] drm/nouveau: sync channel semaphore before CPU
 reads on Tegra
To: "Jan van der Lugt" <janlugt@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218215027.21486-2-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
 <20261218215027.21486-2-janlugt@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 16:52:30 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/nouveau: gate sema_sync on coherency, not
  NV_DEVICE_INFO_V0_SOC
- [Medium] drm/nouveau: unpaired streaming DMA sync in
  nouveau_channel_sema_sync()
- [Medium] drm/nouveau: full-page cache invalidation per read_get() poll
  iteration
- [Low] drm/nouveau: allocate chan->sema.bo coherent instead of
  sema_sync hook
--

commit 76f2f508caf00e7805ebc05f11a9508e3391c8a3
Author: Jan van der Lugt <janlugt@gmail.com>

drm/nouveau: sync channel semaphore before CPU reads on Tegra

This commit adds an optional sema_sync callback to struct nvif_chan,
wired up on SoC devices to call nouveau_bo_sync_for_cpu() on the channel
semaphore buffer before reading the GPFIFO and pushbuffer GET pointers.

> diff --git a/drivers/gpu/drm/nouveau/include/nvif/chan.h b/drivers/gpu/dr=
m/nouveau/include/nvif/chan.h
> index c329a29068d5d..71c694f29db3b 100644
> --- a/drivers/gpu/drm/nouveau/include/nvif/chan.h
> +++ b/drivers/gpu/drm/nouveau/include/nvif/chan.h
> @@ -42,6 +42,11 @@ struct nvif_chan {
>  		u64 addr;
>  	} sema;
> =20
> +	/* Optional: make GPU writes to the semaphore visible to the CPU
> +	 * (non-coherent SoC GPUs such as Tegra).
> +	 */
> +	void (*sema_sync)(struct nvif_chan *chan);

[Severity: Low]
Could chan->sema.bo be allocated with NOUVEAU_GEM_DOMAIN_COHERENT in
nouveau_channel_prep() instead of adding a driver-specific DMA sync hook
to struct nvif_chan?

Both chan->push.buffer and the sysmem fence semaphores in
nv84_fence_create() already use NOUVEAU_GEM_DOMAIN_GART |
NOUVEAU_GEM_DOMAIN_COHERENT.  On non-coherent GPUs that maps the page
ttm_write_combined rather than ttm_uncached (while leaving coherent GPUs
ttm_cached), so it would be worth checking whether that avoids both the
new nvif_chan callback and the uncached submit overhead mentioned in the
commit message.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nou=
veau/nouveau_chan.c
> index a96475ca3d027..3bc12fba3265b 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_chan.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
> @@ -359,6 +359,14 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool p=
riv, u64 runm,
>  	return 0;
>  }
> =20
> +static void
> +nouveau_channel_sema_sync(struct nvif_chan *nchan)
> +{
> +	struct nouveau_channel *chan =3D container_of(nchan, typeof(*chan), cha=
n);
> +
> +	nouveau_bo_sync_for_cpu(chan->sema.bo);
> +}

[Severity: Medium]
Does calling nouveau_bo_sync_for_cpu() here violate the streaming DMA
ownership contract?

nouveau_bo_sync_for_cpu() calls dma_sync_single_for_cpu() repeatedly
while the GPU is asynchronously writing semaphore updates, without ever
handing ownership back with dma_sync_single_for_device().  With SWIOTLB
bounce buffering active, each sync copies the page out of the bounce
slot concurrently with GPU writes, which can tear reads.

Also, when drm_need_swiotlb() is true, nouveau_ttm_init() enables
TTM_ALLOCATION_POOL_USE_DMA_ALLOC, so ttm_dma->dma_address holds a
coherent dma_alloc_attrs() handle on which streaming
dma_sync_single_for_cpu() is invalid.

[ ... ]

> @@ -468,6 +476,9 @@ nouveau_channel_init(struct nouveau_channel *chan, u3=
2 vram, u32 gart)
>  			return ret;
>  	}
> =20
> +	if (chan->sema.bo && drm->client.device.info.platform =3D=3D NV_DEVICE_=
INFO_V0_SOC)
> +		chan->chan.sema_sync =3D nouveau_channel_sema_sync;

[Severity: Medium]
Should this gate on !nouveau_drm_use_coherent_gpu_mapping(drm) instead
of NV_DEVICE_INFO_V0_SOC?

nvkm_device_pci_new() sets cpu_coherent =3D !IS_ENABLED(CONFIG_ARM), so
discrete Fermi+ PCI/PCIe GPUs on 32-bit ARM hosts also map chan->sema.bo
non-coherently in nouveau_mem_host() and still hit the same stale
semaphore hang when platform is not NV_DEVICE_INFO_V0_SOC.

Conversely, nvkm_device_tegra_new() derives cpu_coherent from
dma-coherent (set on Tegra194 GV11B in tegra194.dtsi), so matching
NV_DEVICE_INFO_V0_SOC syncs unnecessarily on coherent SoCs.  This also
contradicts the commit message claim that discrete GPUs do not need it.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvif/chan906f.c b/drivers/gpu/drm/no=
uveau/nvif/chan906f.c
> index c9cfb85179b0a..634b040c8fc1b 100644
> --- a/drivers/gpu/drm/nouveau/nvif/chan906f.c
> +++ b/drivers/gpu/drm/nouveau/nvif/chan906f.c
> @@ -53,12 +53,16 @@ nvif_chan906f_gpfifo_post(struct nvif_chan *chan, u32=
 gpptr, u32 pbptr)
>  u32
>  nvif_chan906f_gpfifo_read_get(struct nvif_chan *chan)
>  {
> +	if (chan->sema_sync)
> +		chan->sema_sync(chan);
>  	return nvif_rd32(&chan->sema, 0) >> NVIF_CHAN906F_GPPTR_SHIFT;
>  }
> =20
>  u32
>  nvif_chan906f_read_get(struct nvif_chan *chan)
>  {
> +	if (chan->sema_sync)
> +		chan->sema_sync(chan);
>  	return nvif_rd32(&chan->sema, 0) & NVIF_CHAN906F_PBPTR_MASK;
>  }

[Severity: Medium]
Can this avoid invalidating the entire PAGE_SIZE buffer on every poll
iteration?

nouveau_bo_sync_for_cpu() passes PAGE_SIZE to dma_sync_single_for_cpu(),
which loops dc ivac across 64 cachelines on 4 KiB pages (or 1024 on
64 KiB pages) inside the 1 us polling loops in nvif_chan_dma_wait() and
nvif_chan_gpfifo_wait(), even though only 4 bytes at offset 0 are read.

When nvif_chan_gpfifo_wait() calls nvif_chan_dma_wait() and then polls
gpfifo.read_get(), it also invalidates the whole page twice back-to-back
for the same 32-bit word.  If streaming sync is kept, syncing only the
semaphore slot at offset 0 would avoid the full-page cache maintenance.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218215027.2148=
6-1-janlugt@gmail.com?part=3D1
