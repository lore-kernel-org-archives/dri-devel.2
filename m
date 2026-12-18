Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC03606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zo0K7Ij2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D38D410F210;
	Fri, 18 Dec 2026 14:02:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F05610F210
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:02:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 424ED60CBA;
 Fri, 18 Dec 2026 14:02:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAE661F000DB;
 Fri, 18 Dec 2026 14:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602549;
 bh=38shfMpkNrib5bmwuiJLiEg+9Tw5DInBaNHD+u2X1BU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Zo0K7Ij2c96CMTFryBkf9Eb07PMSnv8bQZkdmrjetpWzcV4836JdPaiu1AcsiGgcC
 8rA3PDNTZY34YTZrNIcIGKsxpcCiQlNgmL1L/ahE3/I28+3S1PS4KR+n/xZO0FFWE8
 ni53jNuxv6Q1c7y+R23UXPxbZrPROj+EdzSGFMALxJfwPs68GuKb3ELXUDQvfMWxfQ
 52v6IpVZKolUaqV4NVQO6ecg9m6ppWF2bKbUPOHuN4KvsXOly5gMRsDEeKCcy0NGbX
 QeD17FCPya6ljcikEY9gT4X5K13VCRrQT166a7KB5giX+Vq5ylqvXMe1+WReg5+lLM
 Tj3XncnNJ3cyg==
Message-ID: <sashiko-outbox-277850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/20] drm/meson: introduce VPU pipeline definitions
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-7-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-7-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:02:28 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/meson: single-OSD canvas pool in meson_vpu_pipeline drops
  G12A OSD2
- [Low] drm/meson: undocumented ownership and inconsistent naming in
  pipeline APIs
--

commit c0dc7c1b75e854c440ba72f5988c9ceb2c2860b2
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: introduce VPU pipeline definitions

This commit adds meson_pipeline.h with the VPU pipeline and pipeline
state structures along with declarations for pipeline lifecycle, atomic
check/commit, and canvas allocation helpers.

> diff --git a/drivers/gpu/drm/meson/meson_pipeline.h b/drivers/gpu/drm/mes=
on/meson_pipeline.h
> new file mode 100644
> index 0000000000000..4b7cba18f541b
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/meson_pipeline.h
> @@ -0,0 +1,113 @@

[ ... ]

> +#define OSD_CANVAS_NUM  2
> +#define VD_CANVAS_NUM  6
> +
> +/*
> + * One pipeline per CRTC
> + */
> +struct meson_vpu_pipeline {
> +	u32 pipe_index;
> +	const struct meson_vpu_pipeline_desc *desc;
> +	struct drm_crtc *crtc;
> +	struct meson_vpu_block *blocks;
> +	u32 num_blocks;
> +	struct meson_rdma_channel *rdma_handle;
> +
> +	struct meson_canvas *canvas;
> +	u8 canvas_osd[OSD_CANVAS_NUM];
> +	u8 canvas_vd[VD_CANVAS_NUM];
> +	u8 osd_front_idx;
> +	u8 front_idx;
> +};

[Severity: Medium]
Can struct meson_vpu_pipeline support simultaneous OSD1 and OSD2 planes
on G12A with a single canvas_osd[OSD_CANVAS_NUM] array and scalar
osd_front_idx?

Before this series, meson_drv_bind_master() allocated separate canvases
priv->canvas_id_osd[0] for OSD1 and priv->canvas_id_osd[1] for G12A
OSD2.

Later patches in this series consume all of pipe->canvas_osd[] and
pipe->osd_front_idx for OSD1 and drop the legacy OSD2 paths while still
registering G12A OSD2 via meson_plane_create(priv, 1).  As a result,
atomic commits to OSD2 succeed while its output is silently dropped.

Tracking canvas IDs and front-buffer indices per OSD plane (or per OSD
block) would preserve G12A OSD2 support.

[ ... ]

> +/* lifecycle */
> +int meson_vpu_pipeline_init(struct device *dev, struct meson_vpu_pipelin=
e *pipeline,
> +			    const struct meson_vpu_pipeline_desc *desc,
> +			    const struct meson_vpu_data *data);
> +void meson_vpu_pipeline_destroy(struct meson_vpu_pipeline *pipe);

[ ... ]

> +int meson_vpu_pipeline_init_block(struct meson_vpu_pipeline *pipe);

[ ... ]

> +int meson_alloc_canvases(struct meson_canvas *canvas, u8 *ids, int count=
);
> +void meson_free_canvases(struct meson_canvas *canvas, u8 *ids, int count=
);

[Severity: Low]
Should these new pipeline and canvas APIs document their ownership
expectations and align their naming with existing conventions?

meson_vpu_pipeline_init() initializes caller-owned storage with
devm-allocated blocks, yet is paired with meson_vpu_pipeline_destroy()
instead of _fini().  Nothing documents that destroy() does not free pipe
or pipe->blocks while tearing down init_block() state and rdma_handle.

Similarly, meson_alloc_canvases() and meson_free_canvases() invert the
meson_canvas_alloc()/meson_canvas_free() naming in
include/linux/soc/amlogic/meson-canvas.h (and sit outside
meson_vpu_pipeline_*), without documenting rollback on partial failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D7
