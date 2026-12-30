Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4644606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9P9uy4a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D618010E120;
	Wed, 30 Dec 2026 21:41:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F79010E120
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:41:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1FB82600BE
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:41:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9E2E1F000DA;
 Wed, 30 Dec 2026 21:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798666870;
 bh=v2/uHvzDNmLzZ3CXW4P8Rcm2y5MSw/XztAM6TaApur8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=N9P9uy4aMTHc1qQ9Zv/SqW+Lf6Zdr15daZoBu3NILhX1HjWz3hsQM4Hgb9SlU262h
 JZT4kkDC6V+vTM/MDFS5XUIFh3yKI8cwV1dvZCr/Pwd3y/Ph/EhPO7Oemb5B7amtR2
 A2VPDzcT3bMId172zkvACqurmYfyC1AstNpvd7Iveebtk7RJgM0XQ9gH+ASaM8vt6R
 8K/vgAf4KUcnLSeiC0AqnGwjV0zwFabd4gQK2eWA/uTOY/M7XI9XOIkcrFFT2mJaPG
 tKfZ27R2EkDN4mdsyNmOmW617mhRi1OSA5Y0h3tJ3J4BGug9cudp7dDgDXhI0scm0y
 upvgM/gBy06yg==
Message-ID: <sashiko-outbox-293333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/20] accel: ethosu: Track command stream register
 setup
To: =?utf-8?b?Um9iIEhlcnJpbmcgKEFybSk=?= <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-ethosu-fixes-v6-3-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
 <20261230-ethosu-fixes-v6-3-3251e7b58fc2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 21:41:10 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel: ethosu: feat_matrix_validate() requires unused tiling
  registers
--

commit 3d84f3f34595d0bbf93bacddf76707c1cce88d65
Author: Rob Herring (Arm) <robh@kernel.org>

accel: ethosu: Track command stream register setup

This commit replaces the 0xff-initialized command stream state tracking
with per-bank register bitmaps for CMD0 and CMD1, and validates that
required registers have been programmed before computing buffer sizes.

> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index 2b9c98251c949..c6350128d1512 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c

[ ... ]

> @@ -209,17 +277,97 @@ static bool feat_matrix_chained(struct ethosu_devic=
e *edev, struct feat_matrix *

[ ... ]

> +static int feat_matrix_validate(struct ethosu_device *edev,
> +				struct cmd_state *st, struct feat_matrix *fm,
> +				enum feat_matrix_type type)
> +{
> +	u32 format;
> +	u16 stride_cmd;
> +
> +	switch (type) {
> +	case FEAT_MATRIX_IFM:
> +		if (!cmd_state_reg_is_set(st, NPU_SET_IFM_REGION) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_IFM_PRECISION))
> +			return -EINVAL;
> +		if (feat_matrix_chained(edev, fm))
> +			return 0;
> +		if (!cmd_state_reg_is_set(st, NPU_SET_IFM_WIDTH0_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_IFM_HEIGHT0_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_IFM_HEIGHT1_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_IFM_STRIDE_Y))
> +			return -EINVAL;
> +		break;
> +	case FEAT_MATRIX_OFM:
> +		if (!cmd_state_reg_is_set(st, NPU_SET_OFM_REGION) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_OFM_PRECISION) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_OFM_DEPTH_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_OFM_WIDTH_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_OFM_HEIGHT_M1))
> +			return -EINVAL;
> +		if (feat_matrix_chained(edev, fm))
> +			return 0;
> +		if (!cmd_state_reg_is_set(st, NPU_SET_OFM_WIDTH0_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_OFM_HEIGHT0_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_OFM_HEIGHT1_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_OFM_STRIDE_Y))
> +			return -EINVAL;
> +		break;
> +	case FEAT_MATRIX_IFM2:
> +		if (!cmd_state_reg_is_set(st, NPU_SET_IFM2_REGION) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_IFM2_PRECISION))
> +			return -EINVAL;
> +		if (feat_matrix_chained(edev, fm))
> +			return 0;
> +		if (!cmd_state_reg_is_set(st, NPU_SET_IFM2_WIDTH0_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_IFM2_HEIGHT0_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_IFM2_HEIGHT1_M1) ||
> +		    !cmd_state_reg_is_set(st, NPU_SET_IFM2_STRIDE_Y))
> +			return -EINVAL;
> +		break;
> +	}

[Severity: Medium]
Can feat_matrix_validate() reject valid command streams that omit unused
tiling registers?

In feat_matrix_length(), storage =3D=3D 1 (U85 3-tile vertical split) never
reads fm->width0, and storage =3D=3D 0 only reads fm->height[1] when
x >=3D fm->width0 + 1.  Streams that omit these unused registers now fail
DRM_IOCTL_ETHOSU_CMDSTREAM_BO_CREATE with -EINVAL.

Checking WIDTH0_M1 only for storage =3D=3D 0 and HEIGHT1_M1 only for
storage =3D=3D 1 or when storage =3D=3D 0 uses tile 1 would avoid this
regression while still rejecting uninitialized tile dimensions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ethosu-fix=
es-v6-0-3251e7b58fc2@kernel.org?part=3D3
