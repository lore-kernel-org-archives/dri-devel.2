Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9927606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3wtIA1+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F5CD113079;
	Thu, 17 Dec 2026 13:27:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D14010E1BE
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:27:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 994FA623B9;
 Thu, 17 Dec 2026 13:27:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F33C1F00936;
 Thu, 17 Dec 2026 13:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797514070;
 bh=9xhBJdwJx+N7tWFG6uWICVSMtbP4sKy6CvMMCEsXkQA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=D3wtIA1+FciTviDZ4ZE3KSpDXxXkCzo5dygPN2DoTdAtEeM/QygUGHYXEUoIDXYkH
 MiQUzp30kZXa0/uArDlrc3jejNi8xxxiWyJXkiCqDFHc9PA4+I8VoRRPPI6AKz8fnQ
 d+uRgj9VqTtCpFKTTuw00jPZxE4q0iQXiJFuVdNDdDv7/M0917E/GPJFPAwNyRoE7G
 pQ9nWpkBHJgxivhbNHM4lx6i/P0kGndGC/t5YC8F15UeoJIac3+ciAGkuSHoCwoedP
 bksSaFC/YnRElgsWTszQWsXLHN+EvtBhlUzkP90qVsLMHC1h5D+UGrgzAev4M522QX
 FEZE1o2BrwJ5Q==
Message-ID: <sashiko-outbox-275357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/24] drm/tests: edid: Fix conformity for 1080p+4K
 YUV420 200MHz EDID
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-12-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-12-3e838d2231b2@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:27:49 +0000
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
- [Low] drm/tests: missing Fixes trailer for commit 58fe1d78605e
--

commit d87f8ff49f347cfa4785e58535c61eccaa71e5b6
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

> drm/tests: edid: Fix conformity for 1080p+4K YUV420 200MHz EDID
>
> The test EDID added by commit 58fe1d78605e ("drm/tests: hdmi: Provide
> EDID supporting 4K@30Hz with YUV420 only") fails 'edid-decode --check'
> (v1.33.0) with the following issues:
>
>   Warnings:
>
>   Block 1, CTA-861 Extension Block:
>     IT Video Formats are overscanned by default, but normally this should=
 be underscanned.
>     YCbCr 4:2:0 Video Data Block: Some YCbCr 4:2:0 timings are invalid fo=
r HDMI 2.1
>       (which requires an RGB timings pixel rate >=3D 590 MHz).
>   EDID:
>     Base EDID: Some timings are out of range of the Monitor Ranges:
>       Maximum Clock: 297.000 MHz (Monitor: 170.000 MHz)
>     CTA-861: Multiple native progressive timings are defined.
>
>   Failures:
>
>   Block 0, Base EDID:
>     Vendor & Product Identification: EDID 1.3 does not support week 0xff.
>   Block 1, CTA-861 Extension Block:
>     Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8: Max TMDS rate =
is > 0 and <=3D 340 or > 600.
>     YCbCr 4:2:0 Capability Map Data Block: Empty Capability Map.
>     YCbCr 4:2:0 Video Data Block: YCbCr 4:2:0-only VIC 95 is also a regul=
ar VIC.
>     Missing VCDB, needed for Set Selectable RGB Quantization to avoid int=
erop issues.
>   EDID:
>     CTA-861: The maximum HDMI TMDS clock is 200000 kHz, but one or more v=
ideo timings go up to 297000 kHz.
>
> Address them while preserving the advertised maximum resolutions, BPC
> and TMDS clock used by the existing KUnit tests:
>
> - Week 0xff is not valid for EDID 1.3; set it to 0x00 so that the Model
>   year field becomes a regular Year of Manufacture.
> - The HDMI Forum VSDB Max TMDS Character Rate must be 0 when no rate
>   above 340 MHz is supported.  The HDMI VSDB still advertises 200 MHz as
>   Max TMDS Clock.
> - VIC 95 (3840x2160@30Hz) was reported as YUV420-only but was listed in
>   both the regular Video Data Block and the YCbCr 4:2:0 Video Data
>   Block.  Drop it from the regular VDB (so it stays advertised in the
>   4:2:0 VDB only) and remove the now unnecessary empty YCbCr 4:2:0
>   Capability Map Data Block.
> - Add a Video Capability Data Block advertising selectable RGB and YCC
>   quantization range plus underscan for IT/CE formats; also set the 'IT
>   Video Formats Underscanned' bit in the CTA-861 extension header to
>   match.
> - Bump the Display Range Limits max pixel clock from 170 MHz to 300 MHz
>   so it covers the 297 MHz pixel rate of VIC 95.
> - Drop the 'native' flag from VIC 16 in the Video Data Block so it is no
>   longer flagged as a second native progressive timing alongside the
>   preferred DTD.
>
> The only remaining warning is HDMI 2.1 related and can be ignored, as it
> requires that any mode listed in the YCbCr 4:2:0 Video Data Block must
> have a corresponding RGB pixel clock >=3D 590 MHz.
>
> Acked-by: Maxime Ripard <mripard@kernel.org>
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

[Severity: Low]
Since this fixes EDID conformity defects introduced by commit
58fe1d78605e ("drm/tests: hdmi: Provide EDID supporting 4K@30Hz with
YUV420 only"), should this include:

  Fixes: 58fe1d78605e ("drm/tests: hdmi: Provide EDID supporting 4K@30Hz wi=
th YUV420 only")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v3-0-3e838d2231b2@collabora.com?part=3D12
