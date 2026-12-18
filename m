Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695B5606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMm+SQQN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE68A10E652;
	Fri, 18 Dec 2026 13:59:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C555D10E652
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:59:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 846F644597;
 Fri, 18 Dec 2026 13:59:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2410A1F000DB;
 Fri, 18 Dec 2026 13:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602387;
 bh=L7LIS6Azi5ImQS2S95nOTti6UUISvX5YTC4KT5pBhWI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VMm+SQQNHIDM09CYeQ3LW4BQXolvAyQL2lCvln/alRlySdlRl6CGf3RAz54DOCrCF
 K8MW0pQOA7K0NpxtraX3UItoLeuN/u4uS3oKTVQTrK5y7cXst8MdLKMYbD/CGJrv1k
 e75jdOHQWoGcwykdm8oRS98x3fGAxj8M/4P95fKsum4g8qBP7FBfQxIc5uGvHpWmvt
 wOjxSTzhiOIR676RMizVU6AW/kZsGu/tF6VmvWx+8QH13q1xj71N3Co/1LRLjmLJ5l
 myl8AgoKbbnibajhJGasDGjfGpffu1vZ9a6oC3ohGKQ2fof7y8sQEnY5Ka2jQR1NsN
 EN+pTIJBGvVyQ==
Message-ID: <sashiko-outbox-277829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/20] drm/meson: introduce VPU block definitions
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-6-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-6-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:59:46 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/meson: missing GXL SoC VPU data declaration in
  meson_block.h
- [Medium] drm/meson: missing OSD2 block ID in enum meson_vpu_block_id
  for G12A
- [Low] drm/meson: redundant ops pointer and contradictory block struct
  layout
- [Low] drm/meson: unprefixed global vpu_data symbols and CAP_* enum
  values
- [Low] drm/meson: missing locking and ownership docs on new VPU block
  API
--

commit 028632c6f3ac08a6e0ec408a270d34ce2ae69c77
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: introduce VPU block definitions

This commit adds drivers/gpu/drm/meson/meson_block.h to define the VPU
block IDs, types, capabilities, operation callbacks, and descriptor
structures for the Meson display pipeline.

> diff --git a/drivers/gpu/drm/meson/meson_block.h b/drivers/gpu/drm/meson/=
meson_block.h
> new file mode 100644
> index 0000000000000..c8756956c1fd4
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/meson_block.h
> @@ -0,0 +1,135 @@

[ ... ]

> +enum meson_vpu_block_id {
> +	MESON_OSD1_MIF,
> +	MESON_OSD_AFBC,
> +	MESON_OSD1_SCALER,
> +	MESON_OSDBLEND,
> +	MESON_VD1_MIF,
> +	MESON_VD_AFBC,
> +	MESON_VD1_SCALER,
> +	MESON_POSTBLEND,
> +	MESON_MAX_BLOCK,
> +};

[Severity: Medium]
Does enum meson_vpu_block_id need an entry for OSD2 on G12A?

G12A creates a second RGB overlay plane via meson_plane_create(priv, 1)
in meson_drv_bind_master() with dedicated VIU setup in meson_viu_init().
Without an OSD2 MIF block in the VPU block framework, G12A still exposes
the OSD2 plane to userspace after the driver migrates to this framework,
but has no block to configure or scan it out.

[ ... ]

> +enum meson_vpu_block_cap {
> +	CAP_OSD_AFBCD,
> +	CAP_OSD_AFBCD_GXM,
> +	CAP_OSD_AFBCD_G12A,
> +	CAP_VPP_BLEND,
> +	CAP_VPP_BLEND_GXBB,
> +	CAP_VPP_BLEND_G12A,
> +	CAP_MAX =3D 64,
> +};

[Severity: Low]
Should the CAP_* enumerators be prefixed with MESON_ to match the sibling
MESON_* and MESON_BLOCK_* enums and avoid colliding with generic CAP_*
macros from uapi/linux/capability.h?

Hardcoding CAP_MAX =3D 64 also leaves it unused and disconnected from the
actual enumerator count; a trailing sentinel checked against
BITS_PER_TYPE(u64) with static_assert() would catch overflow cleanly.

Similarly, the non-static gxbb_vpu_data, gxm_vpu_data, and g12_vpu_data
declarations below lack the meson_ prefix used by neighboring externs,
polluting the vmlinux symbol namespace when CONFIG_DRM_MESON=3Dy.

[ ... ]

> +/*
> + * Per-block operations (SoC-specific)
> + */
> +struct meson_vpu_block_ops {
> +	int (*atomic_check)(struct meson_vpu_block *block,
> +			    struct meson_vpu_pipeline_state *pipe_st);
> +	int (*init_block)(struct meson_vpu_block *block,
> +			   struct meson_vpu_pipeline *pipe);
> +	void (*enable_block)(struct meson_vpu_block *block,
> +			     struct meson_vpu_pipeline_state *pipe_st);
> +	void (*disable_block)(struct meson_vpu_block *block,
> +			      struct meson_vpu_pipeline_state *pipe_st);
> +	void (*setup_block)(struct meson_vpu_block *block,
> +			    struct meson_vpu_pipeline_state *pipe_st);
> +	void (*fini_block)(struct meson_vpu_block *block);
> +	bool (*format_mod_supported)(struct meson_vpu_block *block,
> +				     u32 format, u64 modifier);
> +};

[Severity: Low]
Could the locking, execution-context, and resource-ownership contracts be
documented for struct meson_vpu_block_ops?

Existing hardware block callbacks such as afbcd.ops run under
spin_lock_irqsave(&priv->drm->event_lock, flags) in meson_crtc_irq(), so
implementers need to know which callbacks may sleep or run in hardirq
context, as well as the allocation and error-rollback expectations for
init_block() and fini_block().  The mutable runtime fields pipeline and
initialized in struct meson_vpu_block also lack documented serialization
and ownership rules.

[ ... ]

> +struct meson_vpu_block_desc {
> +	enum meson_vpu_block_id id;
> +	enum meson_vpu_block_type type;
> +	u8 index;
> +	const char *name;
> +	const struct meson_vpu_block_ops *ops;
> +};
> +
> +struct meson_vpu_plane_desc {
> +	u8 plane_index;
> +	const enum meson_vpu_block_id *blocks;
> +	u32 num_blocks;
> +};
> +
> +struct meson_vpu_pipeline_desc {
> +	const char *name;
> +
> +	const enum meson_vpu_block_id *blocks;
> +	u32 num_blocks;
> +	const struct meson_vpu_plane_desc *planes;
> +	u32 num_planes;
> +	const enum meson_vpu_block_id *common_blocks;
> +	u32 num_common_blocks;
> +};
> +
> +/*
> + * Hardware block description (static, SoC-specific)
> + */
> +struct meson_vpu_block {
> +	const struct meson_vpu_block_desc *desc;
> +	const struct meson_vpu_block_variant *variant;
> +	const struct meson_vpu_block_ops *ops;
> +	struct meson_vpu_pipeline *pipeline;
> +	bool initialized;
> +};

[Severity: Low]
Is the ops pointer in struct meson_vpu_block redundant with desc->ops?
Because block->ops is only copied from block->desc->ops and never
overridden per SoC or variant, keeping both leaves two pointers to the
same table.

The comments on struct meson_vpu_block_ops ("SoC-specific") and struct
meson_vpu_block ("static, SoC-specific") also contradict the layout: ops
lives in the single global meson_blocks table rather than
struct meson_vpu_block_variant, and struct meson_vpu_block is a
dynamically allocated runtime instance holding mutable pipeline and
initialized fields.

In addition, struct meson_vpu_pipeline_desc stores both a flat
blocks/num_blocks array and per-plane planes[].blocks plus common_blocks,
which lets the two block lists diverge.

[ ... ]

> +extern const struct meson_vpu_data gxbb_vpu_data;
> +extern const struct meson_vpu_data gxm_vpu_data;
> +extern const struct meson_vpu_data g12_vpu_data;

[Severity: Medium]
Should GXL have its own meson_vpu_data descriptor instead of sharing
gxbb_vpu_data?

meson_drv.c supports four VPU compatibles (GXBB, GXL, GXM, and G12A).
GXL lacks the GXM AFBC decoder so it cannot use gxm_vpu_data, and it also
differs from GXBB in OSD1 programming: meson_plane_atomic_update() sets
OSD_OUTPUT_COLOR_RGB only on GXBB, whereas GXL uses the 10-bit HDR OSD
matrix and requires meson_viu_osd1_reset().  Reusing gxbb_vpu_data without
GXBB-vs-GXL differentiation drops these hardware-specific paths when plane
programming moves to the new block framework.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D6
