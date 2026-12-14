Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931C1606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAryDv4G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0056510EBC0;
	Mon, 14 Dec 2026 14:42:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8CE410F6B4
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:42:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 74F94400FB;
 Mon, 14 Dec 2026 14:42:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AE391F00936;
 Mon, 14 Dec 2026 14:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797259323;
 bh=WnvCu+O4A/YZoEn8nXDodGsuK6aVtXHBG0icVKi1LvY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dAryDv4GOE+Oro95uxWP2Ta+QPvexh+ahUdjuy77VS3KMxcNEFViY+XTCeJ4yLWOZ
 uBrCdyD1mTwLhjZeG7AJO2q8DspM31OiVTYczyjZf9kCWRdZCoZNJYi4dzUS0vCGoW
 7HxiNVZGMG24Guhk6g75B0gr0vHpCpEfvyeZxfdBKSK2mDwm+30HilP++eMIHmIZuV
 voOf6ram2kHZZRcm9Slyq6l06osQFDz9NjR6TS0oYPvil+RiKkafNRVMgA9xiKIbsn
 23/7CXEd91rTTDOM6rpaKZ8NJLK1HCP7dpDS0aht6W8GPj6JPxlRvAkEARXOSeD2aK
 Z6F/CNXOpW6Uw==
Message-ID: <sashiko-outbox-268735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for
 Lenovo S5 Pro
To: "Andrey Derkach" <gabin278@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214143351.94173-3-gabin278@gmail.com>
References: <20261214143351.94173-1-gabin278@gmail.com>
 <20261214143351.94173-3-gabin278@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:42:02 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel: reversed display-on/exit-sleep order in
  tianma_sprout_init_cmds()
--

commit 9eeac46ad2d6c139a7c776e2cf13d436cec75b3f
Author: Andrey Derkach <gabin278@gmail.com>

drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro

This commit adds the panel descriptor, mode timings, and initialization
and deinitialization command sequences for the Tianma TL062FVMC32-01
panel used in the Lenovo S5 Pro.

> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c b/drivers/gpu=
/drm/panel/panel-novatek-nt36672a.c
> index a5c1b1b8113b9..7550810be019e 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
> @@ -710,6 +710,124 @@ static void txd_x00td_deinit_cmds(struct mipi_dsi_m=
ulti_context *dsi_ctx)
>  	mipi_dsi_msleep(dsi_ctx, 120);
>  }
> =20
> +static void tianma_sprout_init_cmds(struct mipi_dsi_multi_context *dsi_c=
tx)
> +{

[ ... ]

> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_SET_DISPLAY_BRIGHTNESS, =
0xff);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_CONTROL_DISPLAY, 0=
x24);
> +	mipi_dsi_dcs_set_display_on_multi(dsi_ctx);
> +	mipi_dsi_dcs_exit_sleep_mode_multi(dsi_ctx);
> +	mipi_dsi_msleep(dsi_ctx, 70);
> +}

[Severity: Medium]
Should mipi_dsi_dcs_exit_sleep_mode_multi() and the 70 ms delay come
before mipi_dsi_dcs_set_display_on_multi()?

After nt36672a_panel_power_on() pulses reset_gpio, the controller is in
sleep mode.  Every other init sequence in this driver, such as
tianma_fhd_video_send_init_cmds() and txd_x00td_init_cmds(), exits sleep
mode, sleeps for stabilization, and only then turns the display on.

Sending display-on while still in sleep mode risks a blank screen after
reset or resume if the controller ignores it, or visual glitches before
internal rails stabilize.  If this panel actually requires the reversed
order, a comment documenting that quirk would help.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214143351.9417=
3-1-gabin278@gmail.com?part=3D2
