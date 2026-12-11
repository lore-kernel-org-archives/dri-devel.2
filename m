Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21757606A689
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YK9hP64S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B6FE11320F;
	Fri, 11 Dec 2026 09:06:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 885DF113244;
 Fri, 11 Dec 2026 09:06:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8C5E16239D;
 Fri, 11 Dec 2026 09:06:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8861E1F0092B;
 Fri, 11 Dec 2026 09:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796979967;
 bh=OtFOiNYOJlzK2aN29JLyP7gVF7o7Cz8inH3Q4Y83Wso=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YK9hP64St2WA+wB5c5JzGb7R3wgz7u1kP7JA6bXA0Wjl9xncE8fQxJo34XhKwE4P+
 WsxPg7T7r9rdHn/xsGDnJZD7HO0d8dvHSFfdwOpQTdW5VjUsFaDXrp0Tk4cDjTBrGf
 N18hJPXcVPUrY0u6pIlNWQzInOQ0D++ZYBODX4Dfu+Dp8XK4jdvpH9mfkHHLhMMpc/
 vRSvXx6w8iDQnEjUpS26jtywfj9ZheS2ORzQ6JnKtP9zyR3Cdy29WrxjFiUNXVtNbg
 C+WBi16boROj3ux6mHTO89DmCMq4nDJvBH8wpnTMKYfVgdx30eElE6LQFJ/+gs4zYs
 u3FgIl+pUHvJw==
Message-ID: <sashiko-outbox-262954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/17] drm/xe: Import DMA-bufs as a DMA address list
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org,
 vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-17-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-17-7bb2331c1de5@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:06:05 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: xe_bo_move_dmabuf() passes P2P type when
  attach->peer2peer is false
--

commit ee1c1d68861d229346589dcc22139b67e1ed0f54
Author: Alistair Popple <apopple@nvidia.com>

drm/xe: Import DMA-bufs as a DMA address list

This commit switches Xe to map imported DMA-bufs as a DMA address list via
dma_buf_map_shared_buf(), falling back to dma_buf_map_sgt() when the
exporter returns -EOPNOTSUPP.  It also adds xe_res_first_bo_dma() to walk
either the DMA address list or the sg_table.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 14b71d9516598..0a447bd1fe236 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -856,37 +885,49 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_obje=
ct *ttm_bo,
>  			     struct ttm_resource *new_res)

[ ... ]

> +	/* Accept both as the exporter's buffer may be VRAM or system memory */
> +	shared_buf =3D dma_buf_map_shared_buf(attach,
> +					    DMA_SHARED_BUF_P2P_DMA_LIST |
> +					    DMA_SHARED_BUF_DMA_LIST,
> +					    DMA_BIDIRECTIONAL);

[Severity: Medium]
Should DMA_SHARED_BUF_P2P_DMA_LIST be gated on attach->peer2peer here?

Unlike dma_buf_map_sg_table(), which only adds DMA_SHARED_BUF_P2P_SGT when
attach->peer2peer is true, dma_buf_map_shared_buf() forwards types
unchanged to ops->map() when attach->peer2peer is false.

If a second Xe device without PCI P2P connectivity imports a multi-placement
BO that is pinned in VRAM (for example by __xe_pin_fb_vma()),
xe_dma_buf_attach() clears attach->peer2peer and xe_dma_buf_ranges() skips
migration to XE_PL_TT, returning VRAM ranges with a p2pdma provider.

With DMA_SHARED_BUF_P2P_DMA_LIST set, dma_shared_buf_map() enters
dma_shared_buf_map_p2p_dma_list() instead of returning -EOPNOTSUPP, failing
with -EINVAL in pci_p2pdma_map_type() (or mapping P2P MMIO onto a non-P2P
attachment if the bus supports P2P).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D17
