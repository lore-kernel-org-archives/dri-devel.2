Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C63606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgeiMxyb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28BFE10E6A3;
	Mon,  7 Dec 2026 01:29:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CFE510E6A3
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:29:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 573AF4051D;
 Mon,  7 Dec 2026 01:29:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280D81F00936;
 Mon,  7 Dec 2026 01:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796606955;
 bh=hec7+wK4+aUnyeb8OPW+Zmw0xD+b1Ot7VH+NUp956Bg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fgeiMxybhT3ZGsW4cCpt1epZoWHEqYhsQp+Pita+YahtPfJALf0TWCxtDIRLgNvQS
 WUhjv9Wj8rDacxhX9GuzdsM7MN9JkcnOZqa1YuqqZd6NroE0z0gBiMDKKTgkc07cMv
 LC8u8iEcKUBQ2hIimupx66oOnt7+2yEKiuW0VYyx6IdnB2hfBJhy3aB+DLTB3hi9V8
 uxCOcZwhKIfgdECJ8Qedr5pYTKsRwQv0PKnG3M5uzZyCtS5zsWYny+apropBBO9UyP
 fCStM4ky2F8MfRXSWfTO+BnvLCaWtpDZb0oREvzYYK7qT7d+ht4cOaEyEtrH2FwPRa
 E6xDcjP7uTDcw==
Message-ID: <sashiko-outbox-253088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261207010725.4103-2-muniquefeitoz4@gmail.com>
References: <20261207001617.7384-1-muniquefeitoz4@gmail.com>
 <20261207010725.4103-1-muniquefeitoz4@gmail.com>
 <20261207010725.4103-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:29:13 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: commit message omits supervisor 2.2 DP and LVDS
  changes
--

commit 080e0e8d4207276682e633d847a17f0d572e9822
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

> drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback
>
> Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
> timings and pixel clock already read by nvkm_head_func.state() to the
> DRM client layer, together with the scanout structure (interlaced or
> progressive), the sync polarities and the output pixel depth.
>
> To make the readout usable without regressing runtime paths:
> - split out a lightweight nvkm_head_func.timing() callback for
>   nvkm_uhead_mthd_scanoutpos() so vblank hardirq only performs the
>   existing raster timing BAR0 reads without extra clock/OR reads or
>   64-bit divisions;
> - widen nvkm_head_state.hz to 64 bits for Blackwell's 35-bit pixel
>   clock, read the upper bits and ADJ1000DIV1001 in gb202_head_state(),
>   and use div_u64() on it in nv50.c so 32-bit builds still link;
> - apply ADJ1000DIV1001 only to custom pixel clocks in nv50, gf119 and
>   gv100 head state, computing the clock and depth_valid in local
>   variables before single stores so concurrent readers cannot race;
> - decode the pixel clock MODE field (CLK_25/CLK_28/CLK_CUSTOM) on nv50
>   and gf119, reporting 0 Hz for a head without a raster so that
>   nv50_disp_super_2_1() keeps skipping PLL programming for it;
> - read the interlaced state on all chips, and all valid PIXEL_DEPTH
>   encodings and sync polarities on gf119 and later;
> - expose sync polarities from pre-GF119 DAC/SOR/PIOR state and add a
>   peek mode to nvif_outp_inherit_*() so callers can validate head state
>   before acquiring the IOR;
> - drop the spurious WARN_ON(1) on valid PIXEL_DEPTH encodings that can
>   be seen when reading back firmware state.
>
> Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>

[Severity: Low]
Should the commit message also describe the two supervisor 2.2 changes,
or should they be split out?

nv50_disp_super_2_2_dp() now returns early when !ior->dp.nr ||
!ior->dp.bw, avoiding a divide-by-zero for an inherited DP output that
has not been link-trained.

nvkm_uoutp_mthd_lvds() and nv50_disp_super_2_2() also add
outp->lvds.valid so hardware-read LVDS depth and link values are not
overwritten before NVIF_OUTP_V0_LVDS is called.  Neither change is
mentioned in the changelog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207010725.4103=
-1-muniquefeitoz4@gmail.com?part=3D1
