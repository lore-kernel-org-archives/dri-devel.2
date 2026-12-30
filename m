Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66408606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orYZjZH0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5DED10E619;
	Wed, 30 Dec 2026 06:26:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFEBD10E619
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:25:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C22E24083A;
 Wed, 30 Dec 2026 06:25:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4453D1F000D9;
 Wed, 30 Dec 2026 06:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798611957;
 bh=6e7NUp/EDtFTr0qZ7zu7gwM2IJj6w00Bn6c9B6asF0Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=orYZjZH0/lkqYXWzgAhFXCUZlmkVviFnqlFMdvdHvQi0MfvOMlvTCqb5T55qdjWAX
 XrhdWDKwfWb+TCJUt27lvAmrkKfLq0WEHUWSFDfl0YooOviOKYpqDhu2n0zxbQ0WWr
 NAOGruuOksQHfVckZO7tg7VfHxPhTWTOJ6cEwo5R9p6ZHgrczV30SclaGQ7TXRfdK/
 zgfInBaGFtDcjSYnfjPdL5Ci9yoEwqe+JJxjVmyH7i5eEFzIxDLlYRM2VFEgsF4pWW
 4b+y5sX8xC01DSDBOBlMHYFVcZdpV/8IOAxWF2qAWQdvuTrIDtDRgRfb0ubQ++hMyd
 fKfKmXmvgB3sA==
Message-ID: <sashiko-outbox-292346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/25] drm/msm/dcp: Add HFI panel definitions
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-7-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-7-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:25:56 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/msm/dcp: decimal-as-hex gaps in enum
  hfi_panel_dcs_command_type
- [Low] drm/msm/dcp: missing BGR order in enum
  hfi_panel_color_order_type
--

commit 1ceb59591b6fe3be12189f4604903aaeb7c90419
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI panel definitions

This commit adds the HFI panel command IDs, property identifiers, and
panel data structures used to initialize DSI panels and issue DCS
transfers through DCP firmware.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h b/drivers/gpu/d=
rm/msm/dcp/hfi/hfi_defs_panel.h
> new file mode 100644
> index 0000000000000..a38d778898b2d
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h

[ ... ]

> +enum hfi_panel_color_order_type {
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_RGB   =3D 0x1,
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_RBG   =3D 0x2,
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_BRG   =3D 0x3,
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_GRB   =3D 0x4,
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_GBR   =3D 0x5,
> +};

[Severity: Low]
Is a BGR entry missing from enum hfi_panel_color_order_type?  The MSM
DSI hardware enum dsi_rgb_swap in
drivers/gpu/drm/msm/registers/display/dsi.xml defines all six RGB
permutations with SWAP_BGR placed between SWAP_RBG and SWAP_BRG.

If DCP firmware uses the same 1-based hardware ordering (as other DSI
enums here do, such as enum hfi_panel_fps_traffic_mode), omitting BGR
shifts BRG, GRB, and GBR off by one and selects the wrong channel swap.
Even if firmware omits it, BGR panels cannot be represented.

[ ... ]

> +enum hfi_panel_dcs_command_type {

[ ... ]

> +	HFI_DCS_CMD_PRE_RES_SWITCH              =3D 0x00000008,
> +	HFI_DCS_CMD_RES_SWITCH                  =3D 0x0000009,
> +	HFI_DCS_CMD_POST_RES_SWITCH             =3D 0x00000010,
> +	HFI_DCS_CMD_VIDEO_MODE_SWITCH_INS       =3D 0x00000011,
> +	HFI_DCS_CMD_VIDEO_MODE_SWITCH_OUTS      =3D 0x00000012,
> +	HFI_DCS_CMD_COMMAND_MODE_SWITCH_INS     =3D 0x00000013,
> +	HFI_DCS_CMD_COMMAND_MODE_SWITCH_OUTS    =3D 0x00000014,
> +	HFI_DCS_CMD_PANEL_STATUS                =3D 0x00000015,
> +	HFI_DCS_CMD_LP1                         =3D 0x00000016,
> +	HFI_DCS_CMD_LP2                         =3D 0x00000017,
> +	HFI_DCS_CMD_NOLP                        =3D 0x00000018,
> +	HFI_DCS_CMD_PPS                         =3D 0x00000019,
> +	HFI_DCS_CMD_ROI                         =3D 0x00000020,
> +	HFI_DCS_CMD_TIMING_SWITCH               =3D 0x00000021,
> +	HFI_DCS_CMD_POST_MODE_SWITCH_ON         =3D 0x00000022,
> +	HFI_DCS_CMD_QSYNC_ONS                   =3D 0x00000023,
> +	HFI_DCS_CMD_QSYNC_OFFS                  =3D 0x00000024,
> +	HFI_DCS_CMD_MAX                         =3D 0x00000025
> +};

[Severity: Low]
Are the hex gaps in enum hfi_panel_dcs_command_type intentional?  The
values jump from 0x0000009 (also missing a leading zero) to 0x00000010,
skipping 0x0a through 0x0f, and again from 0x00000019 to 0x00000020,
skipping 0x1a through 0x1f.

Sibling HFI enums such as enum hfi_display_event_id in
drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display.h use contiguous
hexadecimal values across 0x9 to 0x10.

If DCP firmware expects contiguous IDs (0x00 through 0x18), every
command from HFI_DCS_CMD_POST_RES_SWITCH onward sends the wrong wire ID.
Even if firmware froze these values, HFI_DCS_CMD_MAX evaluates to 37 for
25 entries, leaving 12 unmapped holes below the sentinel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D7
