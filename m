Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E4C606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqsybEeV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52B8410E1BE;
	Thu, 17 Dec 2026 13:29:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64F8910E54E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:29:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7B0D461404;
 Thu, 17 Dec 2026 13:29:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 220B81F01569;
 Thu, 17 Dec 2026 13:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797514157;
 bh=X9ruCdKSzjJ+YMVCZnkSo2xEU2xyv5RIJY2lU3YABJs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GqsybEeVCXEL/PtXI7nnENA15P3PJWdDoQSQ4nRFnpwhqP9ia+/VGrs2inVd+NpwA
 CadlnGH6nG0jwc7CgUTy3R4mBoy2Gb1HDc7O77aVrTcyjFRCGDZdRYhCu1Otr36QAX
 2SGC+xWGWqgEP9Tim3EKwAGOebCWKr0xCHAgrrqFdjTTjOwZugwa3a0grjG8oRwrJF
 8BMoD9V7P/F5aT24XwMzAGCMQK7YIqG3rwKFRjifJc2Br5H1O9GktyKqNQwrF1JwtG
 BWW4xOBm/yqFvr5yiW0OHWrB5ykt8ct7Z4T4xOodKGwAhUHeJSi5+xviYQireDHXB6
 KYJHCaoYTVKMg==
Message-ID: <sashiko-outbox-275361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/24] drm/tests: edid: Add 4K@60Hz EDID with 600MHz
 TMDS
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-14-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-14-3e838d2231b2@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:29:16 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/tests: commit message misstates delta from parent 340MHz
  EDID
- [Low] drm/tests: new 600MHz EDID clears H14b-VSDB Max_TMDS_Clock to 0
--

commit 8b8f225cbaf28be3d88df4a094c06cb99d08d730
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: edid: Add 4K@60Hz EDID with 600MHz TMDS

This commit adds a new 4K@60Hz test EDID supporting up to 600 MHz TMDS
and 16 bpc across RGB and YUV formats to exercise HDMI scrambling paths.

> The EDID is derived from test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz
> with the following changes:
>
> - Upgraded the first DTD from 3840x2160@30 (297 MHz) to 3840x2160@60
>   (594 MHz).  The H/V totals (4400x2250) and porches already match the
>   HDMI 2.0 4K@60Hz standard timing, so only the pixel clock had to be
>   bumped.

[ ... ]

> - Provided a Video Capability Data Block advertising selectable RGB and
>   YCC quantization range plus underscan for IT/CE formats; also set the
>   'IT Video Formats Underscanned' bit in the CTA-861 extension header to
>   match.
> - Aligned base block image size with the DTD (160x90 cm) and set the
>   Week of Manufacture to 0x00 instead of 0xff, since the Model Year
>   flag is not supported by EDID 1.3, so that the Model year field
>   becomes a regular Year of Manufacture.  Both fix inherited EDID
>   conformity failures.
> - Dropped the empty YCbCr 4:2:0 Video Data Block inherited from the
>   parent EDID, which is flagged as a failure by edid-decode v1.33.0

[Severity: Low]
Does this description still match the actual delta from
test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz?

The preceding commit "drm/tests: edid: Fix conformity for 4K RGB/YUV
340MHz EDID" already applied those conformity fixes to the parent EDID:
Week of Manufacture is 0x00, IT underscan (0xb1) and the VCDB are
present, and the empty YCbCr 4:2:0 Video Data Block is already gone.

The base block and DTD 1 image sizes were also already aligned at
96x54 cm / 960x540 mm, so this patch changes both to 160x90 cm /
1600x900 mm rather than bumping only the DTD 1 pixel clock.  Updating
the commit message would keep the delta accurate.

[ ... ]

> diff --git a/drivers/gpu/drm/tests/drm_kunit_edid.c b/drivers/gpu/drm/tes=
ts/drm_kunit_edid.c
> index c41ddfc0e32a4..a6c5e8d6077a6 100644
> --- a/drivers/gpu/drm/tests/drm_kunit_edid.c
> +++ b/drivers/gpu/drm/tests/drm_kunit_edid.c
> @@ -1026,6 +1026,135 @@ const unsigned char test_edid_hdmi_4k_rgb_yuv420_=
dc_max_340mhz[] =3D {

[ ... ]

> + *   Vendor-Specific Data Block (HDMI), OUI 00-0C-03:
> + *     Source physical address: 1.0.0.0
> + *     DC_48bit
> + *     DC_36bit
> + *     DC_30bit
> + *     DC_Y444
> + *     Maximum TMDS clock: 0 MHz
> + *     Extended HDMI video details:

[ ... ]

> +const unsigned char test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz[] =3D {

[ ... ]

> +	0x41, 0x61, 0x6c, 0x03, 0x0c, 0x00, 0x10, 0x00, 0x78, 0x00, 0x20, 0x00,

[Severity: Low]
Should the HDMI 1.4b VSDB Max_TMDS_Clock byte (following 0x78) stay
non-zero instead of being cleared to 0x00?

The commit message says HDMI 2.0 requires clearing it when the HF-VSDB
declares a Max TMDS Character Rate above 340 MHz, but HDMI 2.0 Section
10.3.2 specifies the reverse: HF-VSDB Max_TMDS_Character_Rate is set to
0 when rates above 340 MHz are not supported.

When rates above 340 MHz are supported, H14b-VSDB Max_TMDS_Clock still
advertises the sink's maximum HDMI 1.4b TMDS clock (up to 340 MHz) for
HDMI 1.4b sources.  HDMI 1.4b Section 8.3.2 also requires a non-zero
Max_TMDS_Clock whenever Deep Color or clocks above 165 MHz are listed.

drm_parse_hdmi_forum_scds() overwrites info->max_tmds_clock to 600000
kHz so tests still pass, but the EDID does not model a spec-conformant
HDMI 2.0 sink.  Keeping byte 7 at 0x44 (340 MHz) and dropping that
HDMI 2.0 claim from the commit message would align it with the spec.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v3-0-3e838d2231b2@collabora.com?part=3D14
