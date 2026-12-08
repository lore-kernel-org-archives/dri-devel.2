Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0079B606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kg6BxA0y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E77010EAF8;
	Tue,  8 Dec 2026 02:07:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0AAF10EAF8
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 02:07:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0B3EE60098;
 Tue,  8 Dec 2026 02:07:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A675B1F00936;
 Tue,  8 Dec 2026 02:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796695652;
 bh=3d1i/zwEabtqHUItG4PME/3i3eOpXz0P5vuxGAr/Los=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Kg6BxA0yP1mCIfhCFBszIim8OMTN/mpwyyd0/uLa4StJEGkNkcilr2dAy37uUDkDJ
 nt2P838q3lCZjYVrXyTuhuioZWuibxsP4M+83RgthdzxXtr/IdLGuh5sYc3AdLrWEj
 3wE0pYExVQVEJDC44suXlHj11bkKpuFTsgw0QGlmXdp9bdGR4YD+jpF5UHQmNaNx2N
 DJQR/jv2Q7zC2DsR9h4WreFL9aN4GXAnQXr7paWErYhmCbIC6k5xkj5fIqZVLueNRP
 gNrOE0ECC+mKG3CGlboUYjFD8Yi3hdCWF33du0x3j3Y79E8J/2ujsn6QZS8ximWcqR
 U1I+pDgyXyQpw==
Message-ID: <sashiko-outbox-255594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dpu: share one INTF start event for C-PHY dual-DSI
To: "Jiekai He" <i@seaslug.moe>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <010601a253503d82-779f5f0a-ad5d-4ce4-a12d-73995854c72b-000000@ap-northeast-1.amazonses.com>
References: <010601a253503d82-779f5f0a-ad5d-4ce4-a12d-73995854c72b-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:07:32 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/dpu: commit message and comment contradict diff and
  code
- [Medium] drm/msm/dpu: unverified INTF_REG_SPLIT_LINK 0x3 write on DPU
  5.0+ DSI
- [Low] drm/msm/dpu: embed split_pipe_cfg in dpu_hw_intf and access
  private PHY field
--

commit c083998d8e39e2e8ba4538aeb2849405c81735bc
Author: Jiekai He <i@seaslug.moe>

drm/msm/dpu: share one INTF start event for C-PHY dual-DSI

This commit programs INTF_REG_SPLIT_LINK (0x080) and skips starting the
slave INTF timing engine on DPU 5.0+ C-PHY bonded dual-DSI displays in
video mode, while clearing INTF_REG_SPLIT_LINK on other DPU 5.0+ DSI video
and command mode paths.

Link: https://lists.freedesktop.org/archives/dri-devel/2023-January/388812.=
html

> The DPU starts the two INTF timing engines independently: each physical
> encoder calls enable_timing() from its own post-kickoff, in its own vblank
> IRQ.

[ ... ]

> Enabling split_link_en also excludes merge_3d/dsc_merge, which are the
> other way to combine two streams and do not apply to two separate panel
> chips.

[ ... ]

> INTF_REG_SPLIT_LINK was introduced by Kuogee Hsieh's 2023 DSC timing-
> engine series ("[PATCH v1 12/14] drm/msm/disp/dpu1: revise timing engine
> programming to work for DSC") but is not set anywhere in mainline, so
> on C-PHY dual-DSI the two links keep starting independently. This enables
> it for that case.

[Severity: Medium]
Do these descriptions in the commit message match what the code actually
does?

dpu_encoder_phys_vid_handle_post_kickoff() runs synchronously in process
context from the loop in dpu_encoder_kickoff(), not from a vblank IRQ, and
dpu_encoder_phys_vid_control_vblank_irq() never registers a vblank IRQ for
slave video encoders.

This patch also does not touch dpu_encoder_helper_get_3d_blend_mode() or
dpu_encoder_use_dsc_merge(), and neither inspects split_link_en.

INTF_REG_SPLIT_LINK is newly defined by this patch in dpu_hw_intf.c rather
than pre-existing in mainline.  Separately, the comment in
dpu_encoder_helper_split_config() calls offset 0x080 "the 7nm PHY 0x080",
conflating the DSI PHY with a DPU INTF register across all DPU 5.0+ PHYs.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_hw_intf.c
> index ac82b69aedf6b..0bf0067bdb71e 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c

[ ... ]

> @@ -240,6 +241,17 @@ static void dpu_hw_intf_setup_timing_engine(struct d=
pu_hw_intf *intf,
>  				(BPC8 << 4) |
>  				(0x21 << 8));
> =20
> +	/*
> +	 * INTF-level split link: let the hardware derive the slave INTF's
> +	 * timing from the master, so the two links have a single start
> +	 * event instead of two independent timing-engine enables.
> +	 */
> +	/* clear it too, so a stale value from splash/kexec cannot leak */
> +	if (intf->mdss_ver->core_major_ver >=3D 5 &&
> +	    intf->cap->type =3D=3D INTF_DSI)
> +		DPU_REG_WRITE(c, INTF_REG_SPLIT_LINK,
> +			      intf->cfg.split_link_en ? 0x3 : 0);
> +
>  	DPU_REG_WRITE(c, INTF_HSYNC_CTL, hsync_ctl);
>  	DPU_REG_WRITE(c, INTF_VSYNC_PERIOD_F0, vsync_period * hsync_period);
>  	DPU_REG_WRITE(c, INTF_VSYNC_PULSE_WIDTH_F0,

[Severity: Medium]
Is INTF_REG_SPLIT_LINK (0x080) really the cross-INTF dual-DSI sync
mechanism, and is writing 0x3 (or clearing 0x080 to 0) safe across all
DPU 5.0 through 13.0 DSI interfaces?

In DPU hardware, offset 0x080 is the per-INTF DSI split-link register
rather than dual-INTF split-display sync, and the raw literal 0x3 is
written identically to both master and slave INTFs without bitfield
definitions.

On dual-DSI, dpu_hw_setup_split_pipe() already configures SPLIT_DISPLAY_EN
and pipe sync, and dpu_hw_ctl_intf_cfg_v1() sets CTL_INTF_MASTER, so
keeping both halves working with slave enable_timing() skipped does not
isolate INTF_REG_SPLIT_LINK =3D 0x3 as the cause.

Gating the slave enable_timing() skip in
dpu_encoder_phys_vid_handle_post_kickoff() on split_link_en also ties
timing-engine start policy to C-PHY signaling instead of DPU split-display
sync.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_hw_intf.h
> index badd26305fc94..8a78b8de61f37 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h
> @@ -10,6 +10,7 @@
>  #include "dpu_hw_catalog.h"
>  #include "dpu_hw_mdss.h"
>  #include "dpu_hw_util.h"
> +#include "dpu_hw_top.h"
> =20
>  struct dpu_hw_intf;
>  struct dpu_vsync_source_cfg;
> @@ -123,6 +124,9 @@ struct dpu_hw_intf {
> =20
>  	const struct dpu_mdss_version *mdss_ver;
> =20
> +	/* split-link config, populated by dpu_encoder_helper_split_config() */
> +	struct split_pipe_cfg cfg;
> +
>  	/* ops */
>  	struct dpu_hw_intf_ops ops;
>  };

[Severity: Low]
Should split_link_en be passed explicitly in struct
dpu_hw_intf_timing_params instead of embedding MDP TOP's struct
split_pipe_cfg in struct dpu_hw_intf?

dpu_hw_setup_split_pipe() never reads split_link_en, while embedding
split_pipe_cfg in dpu_hw_intf pulls dpu_hw_top.h into dpu_hw_intf.h,
leaves four unused fields and stale state across disable/cleanup, and
creates hidden call-order coupling with dpu_encoder_helper_split_config().

In dpu_encoder_helper_split_config(), cfg->split_link_en =3D true is also
set before the ENC_ROLE_SOLO early return that is meant to disable split
modes.

Separately, msm_dsi_is_cphy() in drivers/gpu/drm/msm/dsi/dsi.c includes
phy/dsi_phy.h to read msm_dsi->phy->cphy_mode directly instead of using an
accessor declared in dsi.h like the sibling helpers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010601a253503d82-77=
9f5f0a-ad5d-4ce4-a12d-73995854c72b-000000@ap-northeast-1.amazonses.com?part=
=3D1
