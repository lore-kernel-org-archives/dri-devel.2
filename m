Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BC7606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3fQZn/+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF62F11306C;
	Thu, 17 Dec 2026 13:26:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43CAD11306B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:26:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 50641613F3;
 Thu, 17 Dec 2026 13:26:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92A51F00936;
 Thu, 17 Dec 2026 13:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797513999;
 bh=iBNNuYNSLR8KlrYH5UGnZUhgNnEJfFsrlhfmdzqIczI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L3fQZn/+6NpzBx8BWG13nZsG6IpuShv5NONPgv+v8Nq8heI4Viz9e3R/ET2vjxFac
 b0IGgfT8qj+tewpQEweTk0hHJj0pHPGNB2C0JESNgLtqlFiLrTcXQhw04wdEp8sh6+
 XeeQXPTnaN2ADsRGx4IvCTZe0vMYdQRod6lka4ngaEnt2BmSKrx0D3/aiNUgLLJBwC
 oJBJeEqSSJuyXcpnnj414I8ivJ0sRu/BUtvPr65XdLHyTwtLq/oF8slr8rKSbvz1nw
 9uFJfFtNNYqY+uKXVo3CmmJfXDxk6c1JBehJD+lnQh8qvkdqz/rMhQqEsi41Os4qoV
 +VnAVGXWB0PEA==
Message-ID: <sashiko-outbox-275354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/24] drm/tests: edid: Fix conformity for 4K RGB/YUV
 340MHz EDID
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-13-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-13-3e838d2231b2@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:26:38 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/tests: commit message cites removed YCbCr 4:2:0 Video Data
  Block
- [Low] drm/tests: missing Fixes trailer for commit 54a5f1c4d5f8
--

commit 10fe8dd92c14641f6a2a56ac2a184ac928e92683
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
> requires that any mode listed in the YCbCr 4:2:0 Video Data Block must
> have a corresponding RGB pixel clock >=3D 590 MHz.

[Severity: Low]
Should this refer to the YCbCr 4:2:0 Capability Map Data Block instead of
the YCbCr 4:2:0 Video Data Block?  This patch drops the empty YCbCr 4:2:0
Video Data Block, and the updated edid-decode output attributes the HDMI 2.1
warning to the YCbCr 4:2:0 Capability Map Data Block.

> Reviewed-by: Maxime Ripard <mripard@kernel.org>
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

[Severity: Low]
This fixes conformity errors in the test EDID added by 54a5f1c4d5f8
("drm/tests: hdmi: Provide EDID supporting 4K@30Hz with RGB/YUV").  Should
this include:

  Fixes: 54a5f1c4d5f8 ("drm/tests: hdmi: Provide EDID supporting 4K@30Hz wi=
th RGB/YUV")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v3-0-3e838d2231b2@collabora.com?part=3D13
