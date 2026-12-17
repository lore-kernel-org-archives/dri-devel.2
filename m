Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E8B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrD6BIiR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA29010E620;
	Thu, 17 Dec 2026 21:34:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9747F10E620
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:34:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 80F6B4169F;
 Thu, 17 Dec 2026 21:34:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 507811F000D9;
 Thu, 17 Dec 2026 21:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797543240;
 bh=5G6h04eQ5hKGa5vxj/caF7KYSGak113qAqjQUbl9Xgs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NrD6BIiRct6KjUeT4MeYp+jhrvPEdC6dHmKYwFUt6DM1dqb+Ydc/y6G2SNvb969Hq
 CB84ZTUO/xRjfYTXeODkSmmPrimK0MLjae9UUDp8CeL+pP1PZ2hUKJP3I/3BikNYdy
 7FvvGihIujQF6fm9vbd+TzbdppcLGuzp3rG8+D7nj+OMSTN6xDGXmKQQ3jOBCNXFJA
 RDpcbFYyAIB+Q8faAyQAyOUSy43haGu/oFmf7YGKHPVos4zddYsgeMkrFAYwIbjtZx
 zEB5WcQwS5/1Zahca/RT7AfeP8rcrlh7YBbBLGGhESa3FRRT7vw93gJ9r98jcGwGFW
 nEvyT4cm0Z/rw==
Message-ID: <sashiko-outbox-276259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/24] drm/tests: edid: Fix conformity for 4K RGB/YUV
 340MHz EDID
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v4-13-47945d3f6b71@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v4-13-47945d3f6b71@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:33:59 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tests: missing Fixes trailer for commit 54a5f1c4d5f8
--

commit bb1933329b9d4f647b77a52fb7266d7d245f9741
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

> drm/tests: edid: Fix conformity for 4K RGB/YUV 340MHz EDID
>
> The test EDID added by commit 54a5f1c4d5f8 ("drm/tests: hdmi: Provide
> EDID supporting 4K@30Hz with RGB/YUV") fails 'edid-decode --check'
> (v1.33.0) with the following issues:
>
>   Warnings:
>
>   Block 1, CTA-861 Extension Block:
>     IT Video Formats are overscanned by default, but normally this should=
 be underscanned.
>     YCbCr 4:2:0 Capability Map Data Block: Some YCbCr 4:2:0 timings are i=
nvalid for HDMI 2.1
>       (which requires an RGB timings pixel rate >=3D 590 MHz).
>
>   Failures:
>
>   Block 0, Base EDID:
>     Vendor & Product Identification: EDID 1.3 does not support week 0xff.
>     Detailed Timing Descriptor #1: Mismatch of image size 1600x900 mm vs =
display size 960x540 mm.
>   Block 1, CTA-861 Extension Block:
>     Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8: Max TMDS rate =
is > 0 and <=3D 340 or > 600.
>     YCbCr 4:2:0 Video Data Block: This Data Block is empty.
>     Missing VCDB, needed for Set Selectable RGB Quantization to avoid int=
erop issues.
>   EDID:
>     Base EDID: The DTD max image size is 1600x900mm, which is larger than=
 the display size 960.0x540.0mm.
>
> Address them while preserving the advertised maximum resolution, BPC and
> TMDS clock used by the existing KUnit tests:
>
> - Week 0xff is not valid for EDID 1.3; set it to 0x00 so that the Model
>   year field becomes a regular Year of Manufacture.
> - Align the DTD image size with the Basic Display Parameters maximum
>   image size (96 cm x 54 cm).
> - The HDMI Forum VSDB Max TMDS Character Rate must be 0 when no rate
>   above 340 MHz is supported.  The HDMI VSDB still advertises 340 MHz as
>   Max TMDS Clock.
> - Drop the empty YCbCr 4:2:0 Video Data Block.  VIC 95 (3840x2160@30Hz)
>   remains advertised as YUV420-capable via the YCbCr 4:2:0 Capability
>   Map Data Block, which references the corresponding entry in the
>   regular Video Data Block.
> - Add a Video Capability Data Block advertising selectable RGB and YCC
>   quantization range plus underscan for IT/CE formats; also set the 'IT
>   Video Formats Underscanned' bit in the CTA-861 extension header to
>   match.
>
> The only remaining warning is HDMI 2.1 related and can be ignored, as it
> requires that any mode listed in the YCbCr 4:2:0 Capability Map Data
> Block has a corresponding RGB pixel clock >=3D 590 MHz.
>
> Reviewed-by: Maxime Ripard <mripard@kernel.org>
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

[Severity: Low]
This fixes EDID 1.3 and CTA-861 conformity defects in the test EDID
introduced by 54a5f1c4d5f8 ("drm/tests: hdmi: Provide EDID supporting
4K@30Hz with RGB/YUV").  Should this include:

  Fixes: 54a5f1c4d5f8 ("drm/tests: hdmi: Provide EDID supporting 4K@30Hz wi=
th RGB/YUV")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v4-0-47945d3f6b71@collabora.com?part=3D13
