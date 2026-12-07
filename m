Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86863606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEKY06sc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5EA610E1A6;
	Mon,  7 Dec 2026 03:46:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70B7410E1A6
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:46:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 70F97601D4;
 Mon,  7 Dec 2026 03:46:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183741F00936;
 Mon,  7 Dec 2026 03:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796615167;
 bh=lEIrhKL54ClmZB48T7aJjeXl4lvsnHAVY00cOKHyD0I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SEKY06sc6aqHY1BKS/WU30nTrvTfvQ0wqhpbLZUEn/7VVEpjU42MOt/sTDTkuwVK/
 XilNghEx/Yy37CuRQA2cBowJrGd7kBhM5fyumOrh7jRoabuybHalrnNOUj1j4ubGR3
 WX/8YXD4bWgZccUImaePTegoCbQhp4TgxSkXi6kqKSWPN2aPK12hogHb8nGgntbdi9
 vG2u+eFvqmdCRvL2i7wOJoUXoEdIGDDKcZGBCvLxkuWf8i0+Zjaz8El/e5ra+39gEc
 g/14VjuBx/PkjwydG8FvKjBUwXikyOoWA8/92NMK83t9BzYNSOj7KDDwp2J1PaQDqm
 GmegzwzMhwiYw==
Message-ID: <sashiko-outbox-253237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/8] nouveau/gsp: fifo/gr: add memory targets to the
 fifo channel setup
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-nouveau-cleanups-v1-5-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
 <20261207-nouveau-cleanups-v1-5-8f214108993f@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:46:06 +0000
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
- [High] drm/nouveau: NULL deref in gf100_chan_userd_clear() for
  non-VRAM USERD
--

commit 1049613f26faaaee0e0aeacc2aa19ce68be80e48
Author: Dave Airlie <airlied@redhat.com>

nouveau/gsp: fifo/gr: add memory targets to the fifo channel setup

This commit passes instance and USERD memory targets in the GSP-RM channel
allocation parameters and references non-VRAM USERD memory directly without
mapping it in nvkm_chan_new_().

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/chan.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/fifo/chan.c
> index 418a8918bcb8f..6ef84b862314f 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/chan.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/chan.c
> @@ -446,10 +446,14 @@ nvkm_chan_new_(const struct nvkm_chan_func *func, s=
truct nvkm_runl *runl, int ru
>  				return -EINVAL;
>  			}
> =20
> -			ret =3D nvkm_memory_kmap(userd, &chan->userd.mem);
> -			if (ret) {
> -				RUNL_DEBUG(runl, "userd %d", ret);
> -				return ret;
> +			if (nvkm_memory_target(userd) =3D=3D NVKM_MEM_TARGET_VRAM) {
> +				ret =3D nvkm_memory_kmap(userd, &chan->userd.mem);
> +				if (ret) {
> +					RUNL_DEBUG(runl, "userd %d", ret);
> +					return ret;
> +				}
> +			} else {
> +				chan->userd.mem =3D nvkm_memory_ref(userd);
>  			}
> =20
>  			chan->userd.base =3D ouserd;

[Severity: High]
Can this cause a NULL pointer dereference in gf100_chan_userd_clear() when
userd is not in VRAM?

For host memory, the new else branch stores the raw nvkm_mem object
(nvkm_mem_dma or nvkm_mem_sgl) into chan->userd.mem, where func->acquire,
func->release, and ptrs are all NULL.

Later in nvkm_chan_new_(), chan->func->userd->clear(chan) calls
gf100_chan_userd_clear() for gv100_chan_userd channels (including
r535_chan).  It invokes nvkm_kmap(), nvkm_wo32(), and nvkm_done() on
chan->userd.mem, crashing the kernel when USERD is not in VRAM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nouveau-cl=
eanups-v1-0-8f214108993f@redhat.com?part=3D5
