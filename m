Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E44A606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGs53S1t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E515B113710;
	Fri, 18 Dec 2026 14:14:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66023113710
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:14:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7A41361F09;
 Fri, 18 Dec 2026 14:14:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E40571F000DB;
 Fri, 18 Dec 2026 14:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797603250;
 bh=0C5xA7NzHtDbFLtmix3dyfGlOPR4ylZ5k6VIvEsWHLA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZGs53S1tI6YXeN5rNn4qnF6Yb0WQoAncR8QqQpiklULwPmp9lAb66OUemmRQsV5qY
 rCLLV9zDvHQAoNnacrtNjZkzAhbiM2xbcYVs2BWBLXKzYvvIGHO41+2V8zSlZRzm7B
 OZ74J8pLmwo4HT/T424nFjUXIZ71+1dgfIPRPnfsxU1TSakFb7Qpz790fUhQZSQHKW
 TT4MRKvTErb5uFhkjid+m6cuIBFB45lZ8zpxsWbE5BRGFpqMN6XzGcqNU8FV4awtMm
 6r+R3frRg6T31cynmCjphT/B90n2zkeG15kI/cmdIeIjod7L5QyUH8GfSDYRQPATRy
 sh5p1EJtgzKlQ==
Message-ID: <sashiko-outbox-277880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/20] drm/meson: add VPP blend blocks
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-17-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-17-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:14:09 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/meson: meson_vpp_blend_enable() re-enables
  VPP_OSD1_POSTBLEND on GXBB
- [Medium] drm/meson: meson_vpp_blend hardcodes plane_info[0] causing
  zero/underflow
- [Medium] drm/meson: meson_vpp_blend_disable() skips G12A and GXBB
  VPP_COLOR_MNG
- [Medium] drm/meson: GXBB VPP_POSTBLEND_ENABLE written before geometry
  registers
- [Low] drm/meson: commit message and comment contradict
  meson_vpp_blend.c
--

commit 97c626a03f61e96a4715e2ef07f2073b4c2d6fc1
Author: Ao Xu <ao.xu@amlogic.com>

> drm/meson: add VPP blend blocks
>
> Introduce the VPP preblend and postblend hardware blocks.
>
> Move VPP blending initialization and configuration operations into a
> dedicated block implementation.
>
> Keep preblend, postblend and OSD blending as separate hardware blocks
> in the VPU pipeline.
>
> Signed-off-by: Ao Xu <ao.xu@amlogic.com>

[Severity: Low]
Does the commit message match what this patch implements?

The commit message describes separate preblend and postblend hardware
blocks and says VPP blending initialization is moved into this block.
In the code, meson_vpp_blend_ops implements a single combined block
(MESON_POSTBLEND) that programs both preblend and postblend registers
together, meson_vpp_blend_init() is an empty stub, and no existing
initialization code is moved here.

Also, the comment above meson_vpp_blend_ops reads "vd mif operation for
g12a/g12b/sm1", which names the wrong block and omits GXBB/GXL/GXM.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_vpp_blend.c b/drivers/gpu=
/drm/meson/blocks/meson_vpp_blend.c
> new file mode 100644
> index 0000000000000..c06248ed0ca58
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_vpp_blend.c

[ ... ]

> +static void meson_vpp_blend_enable(struct meson_vpu_block *block,
> +				   struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	struct meson_rdma_channel *channel =3D pipe_st->pipeline->rdma_handle;
> +	struct meson_vpu_plane_info *plane_info =3D &pipe_st->plane_info[MESON_=
PLANE_OSD1];
> +
> +	if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB)) {
> +		/* enable osd*/
> +		meson_rdma_write_register_bits(channel, VPP_OSD1_POSTBLEND,
> +					       VPP_OSD1_POSTBLEND, VPP_MISC);
> +		meson_rdma_write_register(channel, VPP_POSTBLEND_H_SIZE,
> +					  plane_info->mode_width);
> +		meson_rdma_write_register(channel, VPP_PREBLEND_VD1_V_START_END,
> +					  FIELD_PREP(GENMASK(11, 0), 2303));
> +		meson_rdma_write_register_bits(channel, VPP_POSTBLEND_ENABLE,
> +					       VPP_POSTBLEND_ENABLE, VPP_MISC);

[Severity: Medium]
Can this unconditionally re-enable VPP_OSD1_POSTBLEND when only VD1 is
active on GXBB/GXL/GXM?

meson_vpu_pipeline_atomic_commit() runs setup_block() before
enable_block().

On a VD1-only commit from an idle pipeline, meson_vpp_blend_setup()
clears VPP_OSD1_POSTBLEND and meson_vpp_blend_enable() then sets it back
on in the pending RDMA entry, mixing an inactive OSD1 path into output.

The other register writes in meson_vpp_blend_enable() also duplicate
writes already emitted by meson_vpp_blend_setup() on both GXBB and G12A.

> +	} else if (block->variant->caps & BIT(CAP_VPP_BLEND_G12A)) {
> +		meson_rdma_write_register(channel, VPP_PREBLEND_VD1_V_START_END,
> +					  FIELD_PREP(GENMASK(11, 0), 2303));
> +		meson_rdma_write_register(channel, VPP_POSTBLEND_H_SIZE,
> +					  plane_info->mode_width |
> +					  plane_info->mode_height << 16);
> +		meson_rdma_write_register(channel, VPP_OSD1_BLD_H_SCOPE, 0 << 16 |
> +					  (plane_info->mode_width - 1));
> +		meson_rdma_write_register(channel, VPP_OSD1_BLD_V_SCOPE, 0 << 16 |
> +					  (plane_info->mode_height - 1));
> +		meson_rdma_write_register(channel, VPP_OUT_H_V_SIZE,
> +					  (plane_info->mode_width << 16) |
> +					  plane_info->mode_height);
> +	}
> +}

[Severity: Medium]
Can plane_info->mode_width and plane_info->mode_height be zero or stale
here and in meson_vpp_blend_setup() when OSD1 is disabled?

Both functions always read mode dimensions from plane_info[0], even
though MESON_POSTBLEND is active whenever any plane is enabled.

On a VD1-only commit, plane_info[0] is left zero or stale, writing wrong
sizes to VPP_POSTBLEND_H_SIZE and VPP_OUT_H_V_SIZE and underflowing
(mode_width - 1) and (mode_height - 1) to 0xffffffff in
VPP_OSD1_BLD_H_SCOPE and VPP_OSD1_BLD_V_SCOPE on G12A/G12B/SM1.

> +
> +static void meson_vpp_blend_disable(struct meson_vpu_block *block,
> +				    struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	struct meson_rdma_channel *channel =3D pipe_st->pipeline->rdma_handle;
> +
> +	if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB)) {
> +		meson_rdma_write_register_bits(channel, VPP_OSD1_POSTBLEND | VPP_VD1_P=
OSTBLEND |
> +			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0, VPP_MISC);
> +	}
> +}

[Severity: Medium]
Should meson_vpp_blend_disable() also clear OSD1_BLEND_SRC_CTRL and
VD1_BLEND_SRC_CTRL on G12A/G12B/SM1?

When the last active plane or the CRTC is disabled, MESON_POSTBLEND is
dropped from new_st->block_mask so setup_block() is skipped and only
disable_block() runs.  Without a CAP_VPP_BLEND_G12A branch, the VPP
postblend source inputs remain enabled in hardware.

On GXBB/GXL/GXM, this also omits VPP_COLOR_MNG_ENABLE from the VPP_MISC
clear mask, leaving color management enabled after VD1 is disabled.

> +
> +static void meson_vpp_blend_setup(struct meson_vpu_block *block,
> +				  struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	struct meson_rdma_channel *channel =3D pipe_st->pipeline->rdma_handle;
> +	struct meson_vpu_plane_info *plane_info =3D &pipe_st->plane_info[0];
> +
> +	if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB)) {
> +		/* enable osd*/
> +
> +		if (pipe_st->block_mask & BIT(MESON_OSD1_MIF)) {
> +			meson_rdma_write_register_bits(channel, VPP_OSD1_POSTBLEND,
> +						       VPP_OSD1_POSTBLEND,
> +						       VPP_MISC);
> +		} else {
> +			meson_rdma_write_register_bits(channel,
> +						       VPP_OSD1_POSTBLEND,
> +						       0, VPP_MISC);
> +		}

[ ... ]

> +		meson_rdma_write_register(channel, VPP_POSTBLEND_H_SIZE,
> +					  plane_info->mode_width);
> +		meson_rdma_write_register(channel, VPP_PREBLEND_VD1_V_START_END,
> +					  FIELD_PREP(GENMASK(11, 0), 2303));
> +		meson_rdma_write_register_bits(channel, VPP_POSTBLEND_ENABLE,
> +					       VPP_POSTBLEND_ENABLE, VPP_MISC);

[Severity: Medium]
Does RDMA deduplication cause VPP_POSTBLEND_ENABLE to be written before
VPP_POSTBLEND_H_SIZE and VPP_PREBLEND_VD1_V_START_END on GXBB/GXM?

meson_rdma_write_register() updates an already queued register entry in
place instead of appending a new slot:

drivers/gpu/drm/meson/meson_rdma.c:meson_rdma_write_register() {
    ...
	xa_entry =3D xa_load(&buf->reg_map, reg);
	if (xa_entry) {
		index =3D xa_to_value(xa_entry);
		entry =3D &buf->entry[index];
		entry->val =3D val;
		return 0;
	}
    ...
}

Because VPP_MISC is first queued above when toggling VPP_OSD1_POSTBLEND
or VPP_VD1_*, the later VPP_POSTBLEND_ENABLE write mutates that earlier
slot, so RDMA enables postblend before programming the geometry
registers (reversing the order in meson_crtc_atomic_enable()).

The same ordering issue occurs in meson_vpp_blend_enable(); writing the
geometry registers before any VPP_MISC update avoids it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D17
