Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2FB606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Om3Mrq1K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CF6110F150;
	Fri, 18 Dec 2026 14:10:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3C8710F150
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:10:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 02A5861EAE;
 Fri, 18 Dec 2026 14:10:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7A51F000DB;
 Fri, 18 Dec 2026 14:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602999;
 bh=+8d6nwF1nAz7sF+s1msVHXAh9u8PcVrA75C02otHjic=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Om3Mrq1KI12i7X0M3Aey7Gg4CN1BT0j1trYSMKK5sOE0pJNu8n2tgImmftUsmWuxa
 FA3jp1+lIWCZGQ2dV7wruQ2I99zsYQI3RbdSbx8OmM5SnXXOYyN3t0cHki5qkvRpbI
 /bb6D2ttl3nbhMbleFym7HwgKk7c0GxwxCxaG4a+4/E19G1wYKPYkQ/aL/myrS/MsO
 Pjupd0m92XcXMU6VYz9R6lBQx2MGs1QaBr5JmuPAOb/gu4DkWsIjMwIW7lMFlCHnyF
 ZXsSDN8KH9Jg6+3Qnf3hpgofYmpNi6RKwDR3gIyzd6jP9FW+HKJjhS/DrVVoMkBx7e
 fFwEmpCWb0HGA==
Message-ID: <sashiko-outbox-277867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/20] drm/meson: add OSD blend block
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-13-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-13-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:09:59 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/meson: meson_osd_blend_ops drops G12A OSD2 and clobbers
  shared regs
- [Medium] drm/meson: meson_osd_blend_setup() underflows scope and lacks
  bounds checks
- [Medium] drm/meson: meson_osd_blend_init() ignores RDMA register write
  errors
- [Medium] drm/meson: unmasked dst_x/dst_y corrupt scopes in
  meson_osd_blend_setup()
--

commit 421178e940e82e0cbfdd83119c2606d3125e8984
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: add OSD blend block

This commit introduces the OSD blending VPU block implementation in
drivers/gpu/drm/meson/blocks/meson_osd_blend.c, providing init, enable,
disable, and setup callbacks via RDMA register writes.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_osd_blend.c b/drivers/gpu=
/drm/meson/blocks/meson_osd_blend.c
> new file mode 100644
> index 0000000000000..b0db08848212a
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_osd_blend.c
> @@ -0,0 +1,87 @@

[ ... ]

> +static int meson_osd_blend_init(struct meson_vpu_block *block,
> +				 struct meson_vpu_pipeline *pipe)
> +{
> +	struct meson_rdma_channel *channel =3D pipe->rdma_handle;
> +	u32 val =3D (u32)VIU_OSD_BLEND_REORDER(0, 1) |
> +		  (u32)VIU_OSD_BLEND_REORDER(1, 0) |
> +		  (u32)VIU_OSD_BLEND_REORDER(2, 0) |
> +		  (u32)VIU_OSD_BLEND_REORDER(3, 0) |
> +		  (u32)VIU_OSD_BLEND_DIN_EN(1) |
> +		  (u32)VIU_OSD_BLEND1_DIN3_BYPASS_TO_DOUT1 |
> +		  (u32)VIU_OSD_BLEND1_DOUT_BYPASS_TO_BLEND2 |
> +		  (u32)VIU_OSD_BLEND_DIN0_BYPASS_TO_DOUT0 |
> +		  (u32)VIU_OSD_BLEND_BLEN2_PREMULT_EN(1) |
> +		  (u32)VIU_OSD_BLEND_HOLD_LINES(4);
> +
> +	meson_rdma_write_register(channel, VIU_OSD_BLEND_CTRL, val);
> +
> +	meson_rdma_write_register(channel, VIU_OSD_BLEND_DUMMY_DATA0, 0);
> +	return 0;
> +}

[Severity: Medium]
Should meson_osd_blend_init() propagate errors from
meson_rdma_write_register()?

meson_rdma_write_register() can return -ENOMEM when the RDMA buffer is
full or when xa_store() fails under GFP_ATOMIC.  Ignoring the return
value prevents meson_vpu_pipeline_init_block() from unwinding earlier
blocks and marks the block initialized with its registers unqueued.

> +static void meson_osd_blend_enable(struct meson_vpu_block *block,
> +				   struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	meson_osd_blend_init(block, pipe_st->pipeline);
> +}
> +
> +static void meson_osd_blend_disable(struct meson_vpu_block *block,
> +				    struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	struct meson_rdma_channel *channel =3D pipe_st->pipeline->rdma_handle;
> +
> +	meson_rdma_write_register(channel, VIU_OSD_BLEND_CTRL, 0);
> +}

[Severity: High]
Does meson_osd_blend_ops drop G12A/G12B/SM1 OSD2 support and clobber
shared blend registers?

meson_osd_blend_enable() calls meson_osd_blend_init(), which overwrites
all of VIU_OSD_BLEND_CTRL with DIN0-only routing and enable bits, while
meson_osd_blend_disable() zeroes the entire register instead of clearing
only the disabled input's enable bit.  In meson_osd_blend_setup() below,
plane_info[0] is hardcoded, DIN3 scope registers for OSD2 are never
programmed, and VIU_OSD_BLEND_BLEND1_SIZE is unconditionally overwritten
with plane 0 dimensions instead of preserving OSD2's blend size.

Since meson_drv_bind_master() still exposes the OSD2 overlay plane on
G12A/G12B/SM1 while the legacy meson_crtc_flush_osd() and
meson_g12a_crtc_enable_osd1() paths are removed later in the series,
this regresses OSD2 blending whenever OSD1 is updated or toggled.

> +static void meson_osd_blend_setup(struct meson_vpu_block *block,
> +				  struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	struct meson_rdma_channel *channel =3D pipe_st->pipeline->rdma_handle;
> +	struct meson_vpu_plane_info *plane_info =3D &pipe_st->plane_info[0];

[ ... ]

> +	if (plane_info->interlace) {
> +		dst_y =3D plane_info->dst_y >> 1;
> +		dst_h =3D plane_info->dst_h >> 1;
> +	} else {
> +		dst_y =3D plane_info->dst_y;
> +		dst_h =3D plane_info->dst_h;
> +	}
> +
> +	osd_blend_din0_scope_h =3D ((plane_info->dst_x + plane_info->dst_w - 1)=
 << 16) |
> +				  plane_info->dst_x;
> +	osd_blend_din0_scope_v =3D ((dst_y + dst_h - 1) << 16) | dst_y;

[Severity: Medium]
Can unmasked dst_x and dst_y values corrupt bits 31:16 of
VIU_OSD_BLEND_DIN0_SCOPE_H and VIU_OSD_BLEND_DIN0_SCOPE_V?

meson_plane_atomic_check() copies raw signed unclipped crtc_x and crtc_y
into u32 plane_info fields without replacing them with the clipped dst
rectangle.  For a partially off-screen primary plane that still covers
the CRTC (for example, crtc_x =3D -100 on a wider framebuffer),
plane_info->dst_x holds 0xffffff9c and the unmasked bitwise OR clobbers
the upper 16-bit end coordinate in the scope register, misprogramming
display scanout.

Using the clipped dst coordinates in plane_info and masking the 16-bit
fields here would prevent the upper bits from spilling over.

> +	osd_blend0_size =3D (dst_h << 16) | plane_info->dst_w;
> +	osd_blend1_size =3D (dst_h << 16) | plane_info->dst_w;
> +
> +	meson_rdma_write_register(channel, VIU_OSD_BLEND_DIN0_SCOPE_H, osd_blen=
d_din0_scope_h);
> +	meson_rdma_write_register(channel, VIU_OSD_BLEND_DIN0_SCOPE_V, osd_blen=
d_din0_scope_v);
> +	meson_rdma_write_register(channel, VIU_OSD_BLEND_BLEND0_SIZE, osd_blend=
0_size);
> +	meson_rdma_write_register(channel, VIU_OSD_BLEND_BLEND1_SIZE, osd_blend=
1_size);
> +}
> +
> +/* vpp blend operation for g12a/g12b/sm1 */
> +const struct meson_vpu_block_ops meson_osd_blend_ops =3D {
> +	.init_block =3D meson_osd_blend_init,
> +	.enable_block =3D meson_osd_blend_enable,
> +	.disable_block =3D meson_osd_blend_disable,
> +	.setup_block =3D meson_osd_blend_setup,
> +};

[Severity: Medium]
Can dst_w - 1 or dst_h - 1 underflow in meson_osd_blend_setup()?

meson_osd_blend_ops does not register an atomic_check callback to reject
zero dimensions or interlaced dst_h < 2, and
meson_vpu_pipeline_rebuild_plane_mask() activates the block without
checking plane_state->visible.  A zero-sized or completely off-screen
primary plane (or an interlaced plane with dst_h =3D=3D 1 shifted right to =
0)
reaches meson_osd_blend_setup(), underflowing the unsigned scope end
calculation and programming zero dimensions into
VIU_OSD_BLEND_BLEND0_SIZE and VIU_OSD_BLEND_BLEND1_SIZE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D13
