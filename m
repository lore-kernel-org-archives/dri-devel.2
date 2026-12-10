Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607A9606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK4QCViY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFAAE10ECFD;
	Thu, 10 Dec 2026 00:42:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A36E10ECFD
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:42:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 566BD6182D;
 Thu, 10 Dec 2026 00:42:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9EC1F00A06;
 Thu, 10 Dec 2026 00:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796863321;
 bh=73RTsR3UUvd2aeOdX7xhkjORuWDXYrZ7NGbPF98Iv4A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OK4QCViYDalH7HDNGPsIvKUPhAIbg6mDUqE1qE/UtLUumN7Rdf+gyuEH0O6ANPtFt
 VGtWHBGPksQ3Vs1KCo3U54Oh2DUI6cVbmP24V7vZMAOlyWaTEXdWE/Atd5+/ZMQJTr
 KR5ZWmWrB00A17YFo3dI268XGaiF1MoHh4ctxkbcNfr+zXYvkooYV+aGSk7PhWwe5b
 v1XxdHCjdi+RG+OEOzWBCBaUr/K+aIZ2z2HCyz8tjlp/3aAA0NW6QGHhfYfgBcUcnE
 cRjQ7OMutJLqNlJ5ivC0wMEULXVnz4l/sfHMy3xYsXwdIDs3yKpdRvBa90/v6SlJvp
 8W31Z4avDDtEg==
Message-ID: <sashiko-outbox-259939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/panel: chipwealth-ch13726a: Switch to command mode
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-ch13726a-drop-120-v1-2-955aa0fdfef5@gmail.com>
References: <20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com>
 <20261209-ch13726a-drop-120-v1-2-955aa0fdfef5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:42:00 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel: ch13726a_on() omits MIPI_DCS_SET_TEAR_ON in
  command mode
--

commit 4dc30178fc2d7ea6c9ca831fecacd5c0de329ab2
Author: Aaron Kling <webgeek1234@gmail.com>

drm/panel: chipwealth-ch13726a: Switch to command mode

This commit switches the ChipWealth CH13726A panel driver from MIPI-DSI
video mode to command mode by dropping MIPI_DSI_MODE_VIDEO and enabling
GRAM in ch13726a_on().

> diff --git a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c b/drivers/=
gpu/drm/panel/panel-chipwealth-ch13726a.c
> index 3d13f257c4456..4adda1904bda1 100644
> --- a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
> +++ b/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
> @@ -65,7 +65,7 @@ static int ch13726a_on(struct ch13726a_panel *ctx)
>  	ctx->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
> =20
>  	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xf0, 0x50);
> -	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xb9, 0x00);
> +	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xb9, 0x11);
> =20
>  	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
> =20

[Severity: Medium]
Should ch13726a_on() enable the TE signal with
mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx, MIPI_DSI_DCS_TEAR_MODE_VBLANK)
now that the panel runs in command mode?

The only in-tree user (qcs8550-ayntec-thor.dts) wires the panel TE pin to
mdp_vsync on mdss_dsi0.  In command mode, dsi_ctrl_enable() enables
hardware TE triggering and dpu_encoder_phys_cmd_tearcheck_config() sets
hw_vsync_mode =3D 1 with sync_cfg_height =3D mode->vtotal * 2.

Unless the CH13726A enables TE via OTP or the 0xb9 =3D 0x11 write, the TE
pin remains silent after ch13726a_reset().  Without TE pulses, DPU1 wraps
at 2 * mode->vtotal, silently halving the refresh rate from 60 Hz to 30 Hz
and allowing tearing.

Other MSM command-mode panels, including the sibling top panel driver in
panel-chipone-icna35xx.c, send MIPI_DCS_SET_TEAR_ON during init.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-ch13726a-d=
rop-120-v1-0-955aa0fdfef5@gmail.com?part=3D2
