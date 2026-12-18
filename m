Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F46606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVLSFGmR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD76C10E494;
	Fri, 18 Dec 2026 13:58:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DC7710E652
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:58:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 354BE61D24;
 Fri, 18 Dec 2026 13:58:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262CC1F000E8;
 Fri, 18 Dec 2026 13:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602291;
 bh=yP4hJlGmkd3PJzBC1J+EwJ2/W+s/vSRKG/ljScE7DYQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SVLSFGmR/vYFWYRDkefmyxeXd4njsaxcnZ+NAzGq6sHZHNxfVGKVnINTHKMUzgtnj
 lTLitiChelyruo+VnIFw3y+a7Scxs8on302BapBaEjH3lHhJh6pPB5quEhWOpudrAV
 caoLu6HfRg6IRYWfQwwwqcruz1lpkAVaYaJgCu1IGZeuC2GUzT8Ypzq/vGWsfIre0s
 kkkaVacBrdjdfnt6vWVNcuudQP1V0V3ef0tluDMnv2RcGeEWL5AASeFnkLzRFmaQHt
 2GA6cglnnJJKbVvsExlbDhDqfr/VH1whCefMU4YWDC8p/gRcoATiIcqKsfYPpL8G2m
 8w5uOQSwy+v9w==
Message-ID: <sashiko-outbox-277825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/20] drm/meson: add common VPU block definitions
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-8-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-8-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:58:09 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/meson: VD_H_START() inner mask GENMASK(13, 0) exceeds 12-bit
  FIELD_PREP
--

commit 6a09b04f5706c9c22f153eddfc42337316916bc9
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: add common VPU block definitions

This commit adds meson_block_common.h with shared register field
definitions, format mappings, and hardware configuration macros for the
Meson VPU OSD and video blocks.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_block_common.h b/drivers/=
gpu/drm/meson/blocks/meson_block_common.h
> new file mode 100644
> index 0000000000000..745271caa130e
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_block_common.h

[ ... ]

> +/* VPP_POSTBLEND_VD1_H_START_END */
> +#define VD_H_END(value)			FIELD_PREP(GENMASK(11, 0), value)
> +#define VD_H_START(value)		FIELD_PREP(GENMASK(27, 16), \
> +						   ((value) & GENMASK(13, 0)))

[Severity: Low]
Should the inner mask in VD_H_START() be GENMASK(11, 0) instead of
GENMASK(13, 0)?

The target field GENMASK(27, 16) is 12 bits wide, matching VD_H_END(), while
GENMASK(13, 0) preserves 14 bits.  Any compile-time constant with bit 12 or
13 set will fail the FIELD_PREP() build check, and at runtime those upper
two bits are masked off anyway.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D8
