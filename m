Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF3F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4ia4ZBM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9300F10E38C;
	Mon, 21 Dec 2026 08:21:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FE1A10ED79
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:21:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0441044324;
 Mon, 21 Dec 2026 08:21:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A551F00AE8;
 Mon, 21 Dec 2026 08:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797841302;
 bh=8b64FeC+2RlhmOP5UvM/Fa1GWhc9wlfWBA5bq3x2c34=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=A4ia4ZBMNLCUnFL6y99W7q0R/4XYBVEEa5louqMrQLQ/QZCQ2n8AOIZNjOgCeWrki
 QnGTW8sr/5tOLe0LXY89kZOs93FFGk/2nS5YGSRQw1nFmRSjGCXRqN4ijP2G0HXtRj
 GtjF0SJKIarRqgrRD4jaBMAXEApII4bdl1awuf1kla6EhYPg9+uy39j5X+oBPdFwdN
 CG/oDoPqo3Px1kkBG1RQEdGr6VYNALBcHUkRazzoqx8bl1xOi/9aShqtxcyeaBLvHN
 Ra6BDyIQ3mrK4PgY+9nu4yBoOJzDpzHGnAiqJVHxh8oTNGGGpi0dSwW8ZEKZQq2jSF
 GO8vtMTURI9Sw==
Message-ID: <sashiko-outbox-281202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/msm/dpu: avoid division by zero in tearcheck
To: zzz4android@gmail.com
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221080914.4731-3-zzz4android@gmail.com>
References: <20261221080914.4731-1-zzz4android@gmail.com>
 <20261221080914.4731-3-zzz4android@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:21:42 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dpu: early return in tearcheck leaves cmd-mode state
  inconsistent
--

commit 4af8809413a9e90691bcbbb66a1606ab58022fc4
Author: Peter Zmanovsky <zzz4android@gmail.com>

drm/msm/dpu: avoid division by zero in tearcheck

This commit caches drm_mode_vrefresh(mode) in
dpu_encoder_phys_cmd_tearcheck_config() and returns early when it is zero
to avoid dividing by zero when computing tc_cfg.vsync_count.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c b/drive=
rs/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
> index 45079ee59cf67..248b6cb2dfc28 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c

[ ... ]

> @@ -384,8 +385,13 @@ static void dpu_encoder_phys_cmd_tearcheck_config(
>  		return;
>  	}
> =20
> -	tc_cfg.vsync_count =3D vsync_hz /
> -				(mode->vtotal * drm_mode_vrefresh(mode));
> +	vrefresh =3D drm_mode_vrefresh(mode);
> +	if (!vrefresh) {
> +		DPU_DEBUG_CMDENC(cmd_enc, "invalid - vrefresh is 0\n");
> +		return;
> +	}
> +
> +	tc_cfg.vsync_count =3D vsync_hz / (mode->vtotal * vrefresh);

[Severity: Medium]
Does returning early here leave the command-mode tearcheck hardware and
encoder state inconsistent?

Because disable_tearcheck() is not called on this path, returning early
leaves tearcheck enabled with stale bootloader or pre-resume settings if it
was already on, rather than leaving it disabled as the commit message says.

When tearcheck is disabled in hardware, dpu_encoder_phys_cmd_enable() still
marks the encoder DPU_ENC_ENABLED, dpu_encoder_phys_cmd_irq_enable() enables
INTR_IDX_RDPTR (which will not fire), and post-kickoff still calls
_dpu_encoder_phys_cmd_connect_te() on an unconfigured tearcheck block.

A mode with a low pixel clock relative to htotal * vtotal can reach enable
with drm_mode_vrefresh() =3D=3D 0 and also zero out dpu_core_perf and dpu_p=
lane
clock and bandwidth calculations.  Rejecting zero-vrefresh modes in
dpu_crtc_mode_valid() or dpu_crtc_atomic_check() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221080914.4731=
-1-zzz4android@gmail.com?part=3D2
