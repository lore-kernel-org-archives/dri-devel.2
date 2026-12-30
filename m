Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5C4606A69F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnDse1dO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC5EF10F06A;
	Wed, 30 Dec 2026 21:51:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A665F10F06A
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:51:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2AE37600EA
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:51:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5E2C1F000DA;
 Wed, 30 Dec 2026 21:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798667496;
 bh=9uJuVqB80uUcNkXmiAtqGNp5JRGaWuh/uao/Xxsu6fo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZnDse1dOPhoJ45U2M3sP9yR6g6CJ5w44q2seiPvE66qLXeAg+UoHu0WDkNK5XMzHW
 qbKdAEaAQQHytRxwCK9neeqqsVA21NKsk+J3AV2ubLGKxuGEuOZMl7c7McubSPO7bQ
 dB5JJ/+6+5LsjlkR66m0BIpudVNjzVDOpPpHasblZ17qpCYq35xxuuG1EbWWyovVyl
 UBakv7fzTLC1L+18pG1UOgJTYv/YnNEc+Fcvv1ya8R/EgFmmw9h84VtHgvuZP9lqoq
 8N5BiN65q4RmV0IS4oX0aurKWlhKkokDceVDcx2cuZg3zk/aRYbm0g0TfR//Xc+whI
 4GOCDiHc9wq/A==
Message-ID: <sashiko-outbox-293348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 15/20] accel: ethosu: Validate resize operations
To: =?utf-8?b?Um9iIEhlcnJpbmcgKEFybSk=?= <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-ethosu-fixes-v6-15-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
 <20261230-ethosu-fixes-v6-15-3251e7b58fc2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 21:51:36 +0000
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
- [Medium] accel/ethosu: off-by-one M1 block size in resize_axis_size()
  blk_step check
--

commit 7b47bb24d8f0a828d6ffaf3c92fa16c1a1a99e03
Author: Rob Herring (Arm) <robh@kernel.org>

accel: ethosu: Validate resize operations

This commit adds command-stream validation for Ethos-U85 NPU_OP_RESIZE
operations, requiring the resize scale, offset, step, and block-dimension
registers to be programmed and checking input and output feature-map bounds.

> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index a1d75a8366ed8..7b9eee4de6cff 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c

[ ... ]

> @@ -680,6 +692,100 @@ calc_acc_input_size(struct drm_device *ddev,
>  	return ret;
>  }
> =20
> +static int resize_axis_size(struct cmd_state *st, int axis, u16 ofm_size,
> +			    u16 ofm_blk_size, u16 ifm_size, u16 mode, u32 *size)
> +{
> +	struct resize_axis *resize =3D &st->resize[axis];
> +	u64 one_step, blk_step, coord;
> +	s64 position;
> +	u32 remainder;
> +
> +	if (resize->offset < -(s16)resize->scale_n ||
> +	    resize->offset >=3D resize->scale_n ||
> +	    resize->one_step_mod >=3D resize->scale_n ||
> +	    resize->blk_step_mod >=3D resize->scale_n)
> +		return -EINVAL;
> +
> +	one_step =3D resize->one_step_int * resize->scale_n +
> +		resize->one_step_mod;
> +	blk_step =3D resize->blk_step_int * resize->scale_n +
> +		resize->blk_step_mod;
> +	if (check_mul_overflow((u64)ofm_blk_size, one_step, &coord) ||
> +	    blk_step !=3D coord)
> +		return -EINVAL;

[Severity: Medium]
Should this check multiply one_step by (ofm_blk_size + 1) instead of
ofm_blk_size?

NPU_SET_OFM_BLK_WIDTH_M1 and NPU_SET_OFM_BLK_HEIGHT_M1 store the raw
minus-one values in st.ofm_blk_width and st.ofm_blk_height, which
calc_sizes_resize() passes directly as ofm_blk_size.  For a 1-element
block (ofm_blk_size =3D=3D 0), this forces blk_step =3D=3D 0 for any one_st=
ep.

Stepping across (ofm_blk_size + 1) output elements requires blk_step =3D=3D
(ofm_blk_size + 1) * one_step, matching the 11-bit blk_step_int field
(2047 max).  Unless the hardware adds one_step per block transition,
valid NPU_OP_RESIZE streams with one_step > 0 fail with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ethosu-fix=
es-v6-0-3251e7b58fc2@kernel.org?part=3D15
