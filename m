Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA87B606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU2pgdr1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 125B510E838;
	Wed, 30 Dec 2026 21:48:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A4BE10F0CC
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:48:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 34633600EA
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:48:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE74C1F000DA;
 Wed, 30 Dec 2026 21:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798667296;
 bh=2OY7uIJkwO3G7nsXGzP6ehNXAst9xT9Dx+D6b0PDmbg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LU2pgdr1Pcqe0CCsIyL/g3+8RIp4WexMQtRdSyd2TpC/hTyjIXEWNfGUKlroU1t/N
 I0spLdf3YtqWp9+hc+os6l942exCSJdIALb4GESNkU1NnP0DeEpuNEpz9cQvigmqiX
 vZLtr/eoh4tQo3LHHzZo1pqkdajIjrNWghH0BdVtdlk5dgKeyvT8Vq6Zv2IwkZpBuZ
 bXKoGnII3/dVAXW+nWq0SI3UVN1aTtHSNW3Yki6OQ6dcRfywC39YpnXvdqNjB8pCgT
 Qz5iCay6ySdl8/WiieCFJsycliA0E08jc/0hNKLTyGwiXhEMh6rfvqra5KrPlkIX+7
 jFawRRhW1GlZg==
Message-ID: <sashiko-outbox-293344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/20] accel: ethosu: Split U65 and U85 DMA length
 validation
To: =?utf-8?b?Um9iIEhlcnJpbmcgKEFybSk=?= <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-ethosu-fixes-v6-13-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
 <20261230-ethosu-fixes-v6-13-3251e7b58fc2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 21:48:15 +0000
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
- [Medium] accel/ethosu: dma_length_u65() mishandles mixed 2D/3D DMA
  modes
--

commit c54e89ea081b12514be0c959765dbf42e10f8c72
Author: Rob Herring (Arm) <robh@kernel.org>

accel: ethosu: Split U65 and U85 DMA length validation

This commit splits DMA length validation into separate Ethos-U65 and
Ethos-U85 helpers to handle U65 skip values for both source and
destination as well as U85 signed independent strides.

> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index c32468b1760a6..ea59326c4e650 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c

[ ... ]

> @@ -245,40 +251,101 @@ static bool dma_params_valid(struct ethosu_device =
*edev, struct cmd_state *st,

[ ... ]

> +static u64 dma_length_u65(struct ethosu_validated_cmdstream_info *info,
> +			  struct dma_state *dma_st,
> +			  struct dma *dma)
> +{
> +	s8 mode =3D max(dma_st->src.mode, dma_st->dst.mode);
> +	u64 len =3D dma->len;
> +	u64 stride;
> =20
>  	if (mode >=3D 1) {
> -		if (dma->stride[0] < 0 && (u64)(-dma->stride[0]) > len)
> -			return U64_MAX;
> -		len +=3D dma->stride[0];
>  		if (check_mul_overflow(len, (u64)dma_st->size0, &len))
>  			return U64_MAX;
> +		if (dma->mode >=3D 1 &&
> +		    (check_mul_overflow((u64)dma->stride[0],
> +				       (u64)dma_st->size0 - 1, &stride) ||
> +		     check_add_overflow(len, stride, &len)))
> +			return U64_MAX;
>  	}
>  	if (mode =3D=3D 2) {
> -		if (dma->stride[1] < 0 && (u64)(-dma->stride[1]) > len)
> -			return U64_MAX;
> -		len +=3D dma->stride[1];
>  		if (check_mul_overflow(len, (u64)dma_st->size1, &len))
>  			return U64_MAX;
> +		if (dma->mode =3D=3D 2 &&
> +		    (check_mul_overflow((u64)dma->stride[1],
> +				       (u64)dma_st->size1 - 1, &stride) ||
> +		     check_add_overflow(len, stride, &len)))
> +			return U64_MAX;
>  	}
> -	if (dma->region >=3D 0) {
> -		u64 end;
> =20
> -		if (check_add_overflow(len, dma->offset, &end))
> +	return dma_length_finish(info, dma, len);
> +}

[Severity: Medium]
Can dma_length_u65() under-report info->region_size[] when one endpoint
uses 2D mode (mode 1) and the other uses 3D mode (mode 2)?

dma_params_valid() validates src.mode and dst.mode independently, so
mixed 2D/3D transfers are accepted.  For the 2D endpoint, multiplying
(len * size0 + stride[0] * (size0 - 1)) by size1 omits
(size1 - 1) * stride[0] across outer boundaries (all of it if size0 =3D=3D =
1).

Because Ethos-U65 has no MMU or IOMMU and relies on info->region_size[]
to bound DMA transfers to GEM BOs, this allows out-of-bounds DMA access
if hardware applies stride[0] across outer boundaries, or undefined DMA
behavior if mixed 2D/3D modes are invalid.

Should dma_params_valid() reject mismatched non-zero modes on U65, or
should dma_length_u65() account for the outer-boundary skips if hardware
supports them?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ethosu-fix=
es-v6-0-3251e7b58fc2@kernel.org?part=3D13
