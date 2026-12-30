Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9830E606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKBiI8e0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC3BF10E85A;
	Wed, 30 Dec 2026 21:41:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A02F10E85A
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:41:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A2537600BE
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:41:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48A661F000DA;
 Wed, 30 Dec 2026 21:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798666881;
 bh=l298i51olbIqKeevAUlmCNCBwIWia5V3cWJhKFsK5ds=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kKBiI8e0F4UUPLn6Ns1UIjgeOuDHXDTZyUYaq16kAYvSZN1k5lxjaWmqP7XZ9mYf8
 /l0safK1UEgYYNDEtd0iZTyaByjdCe4VEi2//rBH/CuOeu4/gKsrJjzhQo+FKW8DAb
 dgB1DIIofpOxP88KF7zjRd5bRfJKpGh2f8g1Gw4rz9U/2CSeA/hC71CZk0DKLUx6ls
 JuAsMsNWubK/3zlzSZrUdWo21v6EWnz8K/wnWEjgVl7BZAgaioX2PqfHfftd+Pgbx2
 qXT/0X/8q+54y9qsDxDtBpRsteebGXXkDFn/0vTQcTLHe3oa6/nYSENqd9uYWBY2Fk
 F7f2/i242J6ow==
Message-ID: <sashiko-outbox-293335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 02/20] accel: ethosu: Move DMA mode to src/dst struct
To: =?utf-8?b?Um9iIEhlcnJpbmcgKEFybSk=?= <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-ethosu-fixes-v6-2-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
 <20261230-ethosu-fixes-v6-2-3251e7b58fc2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 21:41:20 +0000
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
- [Medium] accel/ethosu: per-endpoint dma->mode in dma_length()
  regresses bounds checks
--

commit 34aa4341af0c98a3b9e61767f378060f6b9bf5e9
Author: Rob Herring (Arm) <robh@kernel.org>

accel: ethosu: Move DMA mode to src/dst struct

This commit moves the DMA mode field from struct dma_state into struct
dma, parses it for NPU_SET_DMA0_DST_REGION as well, and updates
dma_length() to read dma->mode.

> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index c046aee426874..2b9c98251c949 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c

[ ... ]

> @@ -171,7 +171,7 @@ static u64 cmd_to_addr(u32 *cmd)
>  static u64 dma_length(struct ethosu_validated_cmdstream_info *info,
>  		      struct dma_state *dma_st, struct dma *dma)
>  {
> -	s8 mode =3D dma_st->mode;
> +	s8 mode =3D dma->mode;
>  	u64 len =3D dma->len;
> =20
>  	if (len =3D=3D U64_MAX)

[ ... ]

> @@ -664,13 +664,14 @@ static int ethosu_gem_cmdstream_copy_and_validate(s=
truct drm_device *ddev,
>  				st.dma.src.region =3D -1;
>  			else
>  				st.dma.src.region =3D param & 0x7;
> -			st.dma.mode =3D (param >> 9) & 0x3;
> +			st.dma.src.mode =3D (param >> 9) & 0x3;
>  			break;
>  		case NPU_SET_DMA0_DST_REGION:
>  			if (param & 0x100)
>  				st.dma.dst.region =3D -1;
>  			else
>  				st.dma.dst.region =3D param & 0x7;
> +			st.dma.dst.mode =3D (param >> 9) & 0x3;
>  			break;

[Severity: Medium]
Can switching dma_length() to dma->mode bypass destination GEM BO bounds
checks on U85?

On U85, DMA mode is only in NPU_SET_DMA0_SRC_REGION, so a 2D/3D transfer
with bits [10:9] clear in NPU_SET_DMA0_DST_REGION sets dst.mode to 0.
dma_length() then skips stride and size0/size1 scaling for dst and
under-reports info->region_size[dst.region], allowing writes past gem->size.

On U65, a 2D/3D source paired with a 1D destination (dst.mode =3D=3D 0)
similarly drops the size0/size1 multipliers and under-reports the
destination region size.

Both regressions are fixed later in the series by commit "accel: ethosu:
Split U65 and U85 DMA length validation", but they remain present across
the intermediate commits.  Keeping dma_st->src.mode in dma_length() until
that split, or folding this change into it, would preserve bisectability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ethosu-fix=
es-v6-0-3251e7b58fc2@kernel.org?part=3D2
