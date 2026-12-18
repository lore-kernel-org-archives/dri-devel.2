Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5BA606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KayMqKxd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3265113702;
	Fri, 18 Dec 2026 14:01:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB71C113702
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:01:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0415760CBA;
 Fri, 18 Dec 2026 14:01:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673291F000DB;
 Fri, 18 Dec 2026 14:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602465;
 bh=20rwGHftzQa/U6NUw4bgIunyERSOpmQ5Cm0YFXTVqls=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KayMqKxdQzOT1K0tdxO2AZwjDa4TEFTwbP8GAvdGi0bpPf8Bj/BxeO6/AgMvPuXTb
 m1C7xaUOPg228tXWKN2ZTmdSJsXtOpUzyiScMAOD4FniOuSkpzvy4Gaf2HnDYDWCbd
 c/LCg6qVqidx/Mra1Lg1kTudIpQPCuhfsdlsSUmBK5nk97l/Sjhq+8dtffM90sVOe+
 +C5OdJ0POHB0uN/bCL8csjz28Ww+WMlvb4fsQsh205muplCV6E9b42ArkS54L6UM4n
 u1A7TnWQ5UJbtDQcmzBtv/08odI4LEJ/FzgdfpqXogg+e/VRuLjwFmhNKHeDJ4vm8/
 CdK6BNYkm5ICw==
Message-ID: <sashiko-outbox-277830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/20] drm/meson: add OSD scaler block
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-12-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-12-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:01:05 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/meson: meson_osd_scaler_setup() uses unhalved dst_h in
  interlaced mode
- [High] drm/meson: RDMA write overwrites scaler filter coef index in
  place
- [High] drm/meson: meson_osd_scaler_init() RDMA writes discarded before
  commit
- [High] drm/meson: divide-by-zero on zero dst_w/dst_h in
  meson_osd_scaler_setup()
- [High] drm/meson: ignored RDMA errors drop or wedge pipeline atomic
  commits
- [Medium] drm/meson: meson_osd_scaler_init() ignores RDMA write/append
  errors
- [Medium] drm/meson: meson_osd_scaler_init() omits disabling OSD scaler
  registers
- [Low] drm/meson: meson_osd_scaler_init() programs VD1 scaler and VPP
  registers
--

commit 7cbede581b16e435e0fa044e1e1d0b225dfd0f30
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: add OSD scaler block

This commit adds the OSD scaler VPU block implementation, covering filter
coefficient setup, block initialization, and per-frame scaler register
programming via RDMA.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_osd_scaler.c b/drivers/gp=
u/drm/meson/blocks/meson_osd_scaler.c
> new file mode 100644
> index 0000000000000..921e09a688c8b
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_osd_scaler.c

[ ... ]

> +static void meson_scaling_filter_coefs(struct meson_rdma_channel *rdma_c=
hannel,
> +				       const unsigned int *coefs,
> +				       bool is_horizontal)
> +{
> +	int i;
> +
> +	meson_rdma_write_register(rdma_channel,
> +				  VPP_OSD_SCALE_COEF_IDX,
> +				  is_horizontal ? VPP_SCALE_HORIZONTAL_COEF : 0);
> +
> +	for (i =3D 0; i < 33; i++)
> +		meson_rdma_append_register(rdma_channel, VPP_OSD_SCALE_COEF,
> +					   coefs[i]);
> +}
> +
> +static void meson_vpp_write_vd_scaling_filter_coefs(struct meson_rdma_ch=
annel *rdma_channel,
> +						    const unsigned int *coefs,
> +						    bool is_horizontal)
> +{
> +	int i;
> +
> +	meson_rdma_write_register(rdma_channel, VPP_SCALE_COEF_IDX,
> +				  is_horizontal ? VPP_SCALE_HORIZONTAL_COEF : 0);
> +
> +	for (i =3D 0; i < 33; i++)
> +		meson_rdma_append_register(rdma_channel, VPP_SCALE_COEF,
> +					   coefs[i]);
> +}

[Severity: High]
Does meson_rdma_write_register() overwrite the vertical coefficient index
entry in place here?

meson_osd_scaler_init() calls each helper with is_horizontal false and then
true into the same RDMA buffer.  Because meson_rdma_write_register() looks
up the register in buf->reg_map and updates the existing slot in place, the
second call overwrites the first VPP_OSD_SCALE_COEF_IDX (and
VPP_SCALE_COEF_IDX) entry from 0 to VPP_SCALE_HORIZONTAL_COEF.

When RDMA replays the buffer, vertical filter coefficients are never
programmed and 66 writes overflow the 33-entry horizontal coefficient port.
Using meson_rdma_append_register() (or direct MMIO writes in init_block)
would preserve both index writes.

> +static int meson_osd_scaler_init(struct meson_vpu_block *block,
> +				  struct meson_vpu_pipeline *pipe)
> +{
> +	struct meson_rdma_channel *rdma_channel =3D pipe->rdma_handle;
> +	/* Set horizontal/vertical bank length and enable video scale out */
> +	meson_rdma_write_register(rdma_channel, VPP_SC_MISC,
> +				  VPP_VSC_BANK_LENGTH(4) |
> +				  VPP_HSC_BANK_LENGTH(4) |
> +				  VPP_SC_VD_EN_ENABLE);
> +
> +	/* Enable minus black level for vadj1 */
> +	meson_rdma_write_register(rdma_channel, VPP_VADJ_CTRL,
> +				  VPP_MINUS_BLACK_LVL_VADJ1_ENABLE);
> +
> +	/* Write in the proper filter coefficients. */
> +	meson_scaling_filter_coefs(rdma_channel,
> +				   vpp_filter_coefs_4point_bspline, false);
> +	meson_scaling_filter_coefs(rdma_channel,
> +				   vpp_filter_coefs_4point_bspline, true);
> +
> +	/* Write the VD proper filter coefficients. */
> +	meson_vpp_write_vd_scaling_filter_coefs(rdma_channel,
> +						vpp_filter_coefs_bicubic,
> +						false);
> +	meson_vpp_write_vd_scaling_filter_coefs(rdma_channel,
> +						vpp_filter_coefs_bicubic,
> +						true);
> +	return 0;
> +}

[Severity: High]
Are all RDMA writes queued by meson_osd_scaler_init() silently discarded
before reaching hardware?

meson_vpu_pipeline_init_block() calls init_block without starting or
flushing the RDMA channel, and the first meson_vpu_pipeline_atomic_commit()
calls meson_rdma_start(), which resets ch->buf[ch->pending] and wipes all
unflushed entries.

Because meson_rdma_channel_config() only supports hardware IRQ triggers
such as VSYNC, probe-time initialization before VSYNC cannot be flushed
synchronously through RDMA and needs direct MMIO writes or a synchronous
commit path.

[Severity: Medium]
Should meson_osd_scaler_init() and its filter-coefficient helpers check the
return values of meson_rdma_write_register() and
meson_rdma_append_register()?

Both functions can return -ENOMEM on buffer exhaustion or GFP_ATOMIC xarray
allocation failure.  If a mid-loop append fails, that tap is rolled back
and dropped while later taps keep writing to the auto-incrementing
coefficient register, shifting the remaining coefficients instead of
propagating -ENOMEM to meson_vpu_pipeline_init_block().

[Severity: Medium]
Should meson_osd_scaler_init() disable VPP_OSD_SC_CTRL0, VPP_OSD_VSC_CTRL0,
and VPP_OSD_HSC_CTRL0 before loading the filter coefficients?

meson_vpp_init() previously cleared all three registers during init.
Without clearing them here, a bootloader-configured OSD scaler stays
enabled while coefficients are updated and remains active if the first
atomic commit does not use OSD1, because meson_vpu_pipeline_atomic_commit()
only calls disable_block for blocks in old_st->block_mask &
~new_st->block_mask.

[Severity: Low]
Should VPP_SC_MISC, VPP_VADJ_CTRL, and the VD1 bicubic filter coefficients
(VPP_SCALE_COEF_IDX and VPP_SCALE_COEF) be programmed here rather than in
the MESON_VD1_SCALER block?

The VPU framework separates MESON_OSD1_SCALER from MESON_VD1_SCALER, so
programming VD1 and VPP registers inside meson_osd_scaler_init() conflicts
with meson_vd_scaler_ops and leaves VD1 uninitialized on any pipeline
without MESON_OSD1_SCALER.

[ ... ]

> +	if (plane_info->interlace) {
> +		dst_y =3D plane_info->dst_y >> 1;
> +		dst_h =3D plane_info->dst_h >> 1;
> +		vsc_bot_rcv_num =3D 6;
> +		vsc_bot_rpt_p0_num =3D 2;
> +	} else {
> +		dst_y =3D plane_info->dst_y;
> +		dst_h =3D plane_info->dst_h;
> +	}
> +
> +	hsc_ini_rcv_num =3D hf_bank_len;
> +	vsc_ini_rcv_num =3D vf_bank_len;
> +	hsc_ini_rpt_p0_num =3D (hf_bank_len / 2) - 1;
> +	vsc_ini_rpt_p0_num =3D (vf_bank_len / 2) - 1;
> +
> +	hf_phase_step =3D ((plane_info->src_w << 18) / plane_info->dst_w) << 6;
> +	vf_phase_step =3D (plane_info->src_h << 20) / plane_info->dst_h;

[Severity: High]
Can plane_info->dst_w or plane_info->dst_h be zero here and cause a
divide-by-zero?

When userspace submits an OSD1 update with crtc_w =3D=3D 0 or crtc_h =3D=3D=
 0,
drm_atomic_helper_check_plane_state() sets plane_state->visible =3D false a=
nd
returns 0.  meson_vpu_pipeline_rebuild_plane_mask() adds OSD1 to plane_mask
without checking plane_state->visible, and meson_osd_scaler_ops has no
atomic_check callback to reject zero dimensions, triggering a kernel
divide-by-zero on ARM32 or under CONFIG_UBSAN_DIV_ZERO (as well as unsigned
underflow on src_w - 1 and dest.x2 - 1).

Once interlaced mode divides by halved dst_h, plane_info->dst_h =3D=3D 1 wi=
ll
also yield dst_h =3D=3D 0.

> +	if (plane_info->interlace)
> +		bot_ini_phase =3D ((vf_phase_step / 2) >> 4);
> +	else
> +		bot_ini_phase =3D 0;
> +
> +	vf_phase_step =3D (vf_phase_step << 4);
> +
> +	dest.x1 =3D plane_info->dst_x;
> +	dest.y1 =3D dst_y;
> +	dest.x2 =3D plane_info->dst_x + plane_info->dst_w;
> +	dest.y2 =3D dst_y + dst_h;
> +
> +	/* In interlaced mode, scaler is always active */
> +	if (plane_info->src_h !=3D plane_info->dst_h ||
> +		plane_info->src_w !=3D plane_info->dst_w) {
> +		osd_sc_i_wh_m1 =3D SCI_WH_M1_W(plane_info->src_w - 1) |
> +						SCI_WH_M1_H(plane_info->src_h - 1);
> +		osd_sc_o_h_start_end =3D SCO_HV_START(dest.x1) |
> +						SCO_HV_END(dest.x2 - 1);
> +		osd_sc_o_v_start_end =3D SCO_HV_START(dest.y1) |
> +						SCO_HV_END(dest.y2 - 1);
> +		/* Enable OSD Scaler */
> +		osd_sc_ctrl0 =3D SC_CTRL0_PATH_EN | SC_CTRL0_SEL_OSD1;
> +	} else {
> +		osd_sc_i_wh_m1 =3D 0;
> +		osd_sc_o_h_start_end =3D 0;
> +		osd_sc_o_v_start_end =3D 0;
> +		osd_sc_ctrl0 =3D 0;
> +	}
> +
> +	/* In interlaced mode, vertical scaler is always active */
> +	if (plane_info->src_h !=3D plane_info->dst_h) {

[Severity: High]
Should vf_phase_step and both vertical scaler enable checks use the halved
local dst_h instead of plane_info->dst_h?

When plane_info->interlace is true, dst_h is halved to the per-field
height, but vf_phase_step and the plane_info->src_h !=3D plane_info->dst_h
checks still use plane_info->dst_h.  On 1:1 interlaced modes such as 1080i,
both checks evaluate to false and leave VPP_OSD_SC_CTRL0 and
VPP_OSD_VSC_CTRL0 (including VSC_PROG_INTERLACE) disabled despite the
comments; on scaled interlaced modes, vf_phase_step and bot_ini_phase are
halved.

[ ... ]

> +	meson_rdma_write_register(rdma_channel, VPP_OSD_SC_CTRL0,
> +				  osd_sc_ctrl0);
> +	meson_rdma_write_register(rdma_channel, VPP_OSD_SCI_WH_M1,
> +				  osd_sc_i_wh_m1);

[Severity: High]
Can ignored RDMA errors in meson_vpu_pipeline_atomic_commit() cause
meson_osd_scaler_setup() to write into an unreset buffer and drop frame
updates?

meson_vpu_pipeline_atomic_commit() ignores the return values of
meson_rdma_start() and meson_rdma_channel_config().  Because
meson_crtc_irq() signals flip_done on VSYNC independently of
meson_rdma_irq(), the next atomic commit can run while the RDMA channel is
still RDMA_RUNNING:

CPU0 (atomic commit)              <hardirq>
                                  meson_crtc_irq() [VSYNC]
                                    complete flip_done
meson_vpu_pipeline_atomic_commit()
  meson_rdma_start() -> -EBUSY    (ch->state still RDMA_RUNNING)
  meson_osd_scaler_setup()
    meson_rdma_write_register()   <-- writes to unreset pending buf
                                  meson_rdma_irq()
                                    ch->state =3D RDMA_IDLE
  meson_rdma_channel_config()
    -> -EBUSY                     <-- frame update dropped

In addition, if VSYNC stops after meson_crtc_atomic_disable() before the
armed RDMA transfer fires, meson_rdma_irq() never runs and the channel
stays stuck in RDMA_RUNNING.  On an empty commit with no register writes,
meson_rdma_channel_config() returns -EINVAL while leaving ch->state in
RDMA_PENDING, wedging subsequent commits in meson_rdma_start().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D12
