Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F08606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhDXzlSh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8020010E14C;
	Mon, 14 Dec 2026 07:25:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 041D610E14C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:24:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C79742258;
 Mon, 14 Dec 2026 07:24:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486471F01564;
 Mon, 14 Dec 2026 07:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797233098;
 bh=0NDAajU5IVCutJfRslCzUx7Wb5qIu4TzapqznDtgMW4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DhDXzlShQj0DgLR2ZfKxbJy6oely+/p0DTn6z6gR2O2ntS4qSlPe411crAmTrMfMi
 BPHGKK4CzKvzzBOQeee1t83hBFXXLhzRA6hgD8+6mWwXY7NwuoYBwqCnJFBC6UnWou
 Rac9FdLf8toqYch6gaV9YjgAndcfW86L0QFsK8/5ribCVSXV+9z4uvV5LgHwBW6pb8
 8Vi4DS36VwWsrr4hTNIyUWXi8mk8iI6VEXgsPPUu5Ue8RROqh2wOHSe5cj9hZAN6z7
 maMuZZOLmfA3sbV8mggT2q5Z90pYn+8gYQ/kc/MIKQoMtMPwJa7jBpCcyFCsZjWl55
 iT4L954Nq/8zg==
Message-ID: <sashiko-outbox-267975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 07:24:57 +0000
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
- [Medium] drm/panel-edp: CH7513 bridge added to edp_panels with
  hardcoded short delays
--

commit bf94fb289dd351d9e94c40399230f806b7c71166
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/panel-edp: Add Chrontel CH7513

This commit adds an entry for the Chrontel CH7513 eDP-to-LVDS bridge
(panel ID CHR 0x408c) to edp_panels[] in panel-edp.c using the
delay_200_500_e50 timing profile.

> diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/pa=
nel-edp.c
> index 66bef06f2c5e3..26c288af9ee9b 100644
> --- a/drivers/gpu/drm/panel/panel-edp.c
> +++ b/drivers/gpu/drm/panel/panel-edp.c
> @@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
>  	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0=
A"),
>  	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M3=
2"),
> =20
> +	EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH7513"),

[Severity: Medium]
Should an eDP-to-LVDS bridge chip like CH7513 be added to edp_panels[]
with hardcoded short delays?

find_edp_panel() falls back to matching panel_id alone, so every CH7513
reporting CHR 0x408c gets delay_200_500_e50 (enable 50 ms, disable 0 ms,
unprepare 500 ms).  generic_edp_panel_probe() then overwrites the whole
desc->delay struct, wiping out DT HPD delay properties as well.

Because CH7513 can drive arbitrary downstream LVDS panels that routinely
require longer sequencing delays (for example 200 ms enable, 110 ms
disable, and 1000 ms unprepare), forcing these short timings can cause
visual glitches, power-off display flash, or failed power-cycle recovery.

The commit message also calls delay_200_500_e50 "the generic delays",
but it is one of the shortest panel-specific presets rather than the
driver's generic fallback in panel_edp_set_conservative_timings().

Modeling CH7513 as a drm_bridge chained to a downstream LVDS panel
driver (as done by parade-ps8622 or nxp-ptn3460) would let the bridge
and panel each enforce their own power-sequencing constraints.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hamoa_come=
_edp-v1-0-a1e60279ce19@oss.qualcomm.com?part=3D1
