Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CB1606A335
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBejTj25
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49DFF10E332;
	Tue,  8 Dec 2026 03:47:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7983810E332
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 03:46:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4355B40360;
 Tue,  8 Dec 2026 03:46:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14D261F00936;
 Tue,  8 Dec 2026 03:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796701616;
 bh=vlKKnF5r/uWg7rxFbWUpEG+xloF4nXmyNX2mWr333lY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iBejTj25qvmmR7lA3SM6KgmGqOPu2R5UYTs3/LMCaO2UV9iYPq106SrH6cph0QgLg
 hrNZfNfsACCPwcz+TqGXdR2R7TMcDd/1jvm61LpzhnIA3aGnwS9GtI71BpdCn95jiJ
 1+Ins58Kp9j7Rsv/jBA5zkgZtREr+WIzPaPHoFY11VlceJmXDYDE1B2w9U41myxNcQ
 23RHH6r3SQX4aD2Zc0S+bG8oxsN5ZoAqfSe4JNM6bqLf+ETJzhbhkk6ouch/De7g+U
 n4mUmZfzrrzm+8nxlcIeDG7BWeZiMS3g42NuodgXBZYpIzVNkLL3WMbOVDGyD1x/N+
 A1TtuZGc7wHtQ==
Message-ID: <sashiko-outbox-255706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/msm/dpu: share one INTF start event for C-PHY
 dual-DSI
To: "Jiekai He" <i@seaslug.moe>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <010601a253b3b57c-f55727b2-0937-438c-be4f-fe6ee602b16b-000000@ap-northeast-1.amazonses.com>
References: <010601a253503d82-779f5f0a-ad5d-4ce4-a12d-73995854c72b-000000@ap-northeast-1.amazonses.com>
 <010601a253b3b57c-f55727b2-0937-438c-be4f-fe6ee602b16b-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 03:46:53 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/dpu: build failure from private dpu_encoder_virt access
- [Medium] drm/msm/dpu: unverified INTF_REG_SPLIT_LINK writes across DPU
  5.0+ DSI
--

commit ce268ba4d8b73b1a049cb08fdfc5a4c3bd2bc3fe
Author: Jiekai He <i@seaslug.moe>

drm/msm/dpu: share one INTF start event for C-PHY dual-DSI

This commit programs INTF_REG_SPLIT_LINK to 0x3 on C-PHY bonded dual-DSI
video-mode links on DPU 5.0+ and skips enabling the slave INTF timing
engine, while clearing INTF_REG_SPLIT_LINK on other DPU 5.0+ DSI paths.

Link: https://lists.freedesktop.org/archives/dri-devel/2023-January/388812.=
html

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c b/drive=
rs/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
> index 2ac517db50fcd..967cf34899fa6 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
> @@ -254,6 +254,23 @@ static void programmable_fetch_config(struct dpu_enc=
oder_phys *phys_enc,
>  	spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
>  }
> =20
> +static bool dpu_encoder_phys_vid_uses_split_link(
> +		struct dpu_encoder_phys *phys_enc)
> +{
> +	struct dpu_encoder_virt *dpu_enc =3D to_dpu_encoder_virt(phys_enc->pare=
nt);
> +
> +	/*
> +	 * C-PHY has no forwarded clock, so the two links only share a start
> +	 * event if the hardware derives the slave's timing from the master.
> +	 * Only bonded dual-DSI in video mode can use that, and only from
> +	 * DPU 5.0 where the INTF split-link register exists.
> +	 */
> +	return dpu_enc->disp_info.num_of_h_tiles =3D=3D 2 &&
> +	       dpu_enc->disp_info.is_cphy &&
> +	       phys_enc->intf_mode =3D=3D INTF_MODE_VIDEO &&
> +	       phys_enc->dpu_kms->catalog->mdss_ver->core_major_ver >=3D 5;
> +}

[Severity: High]
Does this compile when CONFIG_DRM_MSM_DPU is enabled?  Both struct
dpu_encoder_virt and to_dpu_encoder_virt() are defined privately inside
dpu_encoder.c, which is compiled as a separate translation unit from
dpu_encoder_phys_vid.c.

Physical encoders normally query virtual encoder state through helpers in
dpu_encoder.c (like dpu_encoder_is_widebus_enabled()) declared in
dpu_encoder.h or dpu_encoder_phys.h, so adding a helper there would fix
the build and preserve the encapsulation.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_hw_intf.c
> index ac82b69aedf6b..582c185e97276 100644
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
> +	 * event instead of two independent timing-engine enables. Clear
> +	 * it otherwise so a stale value from splash cannot leak.
> +	 */
> +	if (intf->mdss_ver->core_major_ver >=3D 5 &&
> +	    intf->cap->type =3D=3D INTF_DSI)
> +		DPU_REG_WRITE(c, INTF_REG_SPLIT_LINK,
> +			      p->split_link_en ? 0x3 : 0);

[Severity: Medium]
Does INTF_REG_SPLIT_LINK (offset 0x080) actually control dual-INTF
master/slave timing synchronization, and is it safe to write on all DPU
5.0+ DSI interfaces?

In Qualcomm DPU hardware, INTF_REG_SPLIT_LINK is a per-INTF DSI Split-Link
register that splits one DSI interface into two sublinks and requires
matching DSI host programming, which drivers/gpu/drm/msm/dsi/ does not
implement.  Bonded dual-DSI across two INTFs is Split Display.

Mainline already configures Split Display on this enable path via
dpu_hw_setup_split_pipe() (SPLIT_DISPLAY_EN) and dpu_hw_ctl_intf_cfg_v1()
(CTL_INTF_MASTER).  Because both are already active on SM8250, writing raw
0x3 to 0x080 on both INTFs does not prove 0x080 drives the slave timing.

Gating offset 0x080 writes only on core_major_ver >=3D 5 and INTF_DSI also
writes 0 on every other DPU 5.0-13.0 DSI video and command-mode SoC (via
dpu_hw_intf_program_intf_cmd_cfg()) without verifying register presence or
semantics across those generations.

In addition, dpu_encoder_phys_vid_handle_post_kickoff() ties skipping the
slave enable_timing() call to this C-PHY split-link predicate rather than
DPU split-display synchronization, and 0x3 has no bitfield definitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010601a253b3b57c-f5=
5727b2-0937-438c-be4f-fe6ee602b16b-000000@ap-northeast-1.amazonses.com?part=
=3D1
