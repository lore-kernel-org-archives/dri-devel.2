Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAC0606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9eC1xzR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDB8110E074;
	Wed, 30 Dec 2026 21:49:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF28210E074
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:49:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 963D240197
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:49:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 668951F000DA;
 Wed, 30 Dec 2026 21:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798667343;
 bh=y4Mfqsv2hD56cUf0tDZfLWH4nHNL64U9rhiFs2YrWP4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X9eC1xzRGQ4Mtdn7u7TgJitjKBhhw+i9ag591zIsiA1iNDYtwzD4HFTPFcVObP3cy
 aQQoF1IsFqa1Yq6lDgahk4ifmMbY+IcuoPendTNKuBuzxOJ/XpknbN73ymntcI5/oQ
 2tc9JB80xTq/om0hEO7cAZvjiDbbxMacf7uPQW1e3lZEXJeNRg/dq9MCOuqrNeAQI3
 2z/JLQk3iSp1WHQbryKlZxXNtZInsX+oPCRLwdRSY8v9/gaXXgdJmwnyOTaOgWFQIE
 Nj+5tMrMBm8vl7g6kSq9aTnJxERSkkhHz97jWiqmD0UZpkMYErrsbsV/kMtpX0RhDn
 qFQadzT7V3rFQ==
Message-ID: <sashiko-outbox-293345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 20/20] accel: ethosu: Support U85 OFM storage mode none
To: =?utf-8?b?Um9iIEhlcnJpbmcgKEFybSk=?= <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-ethosu-fixes-v6-20-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
 <20261230-ethosu-fixes-v6-20-3251e7b58fc2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 21:49:03 +0000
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
- [Medium] accel/ethosu: OFM storage mode none allowed on resize,
  elemwise, and transpose
--

commit bbcda41acf566f2c5c36370007388fccbf0844c2
Author: Rob Herring (Arm) <robh@kernel.org>

accel: ethosu: Support U85 OFM storage mode none

This commit adds validation support for Ethos-U85 OFM activation storage
mode none, skipping OFM memory layout, bounds checks, and output region
marking when OFM writeback is suppressed.

Link: https://lore.kernel.org/all/CAPsqS2RB-Dejz+L6joynr6DmbXE9nyADOAutwWCs=
T2hiKedWkg@mail.gmail.com/

> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index 955299d272701..128557f5b747a 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c

[ ... ]

> @@ -603,6 +616,9 @@ static int feat_matrix_size(struct ethosu_device *ede=
v,
>  	int ret;
> =20
>  	*max_len =3D 0;
> +	if (type =3D=3D FEAT_MATRIX_OFM && ofm_storage_none(edev, fm))
> +		return feat_matrix_validate(edev, st, fm, type);
> +
>  	ret =3D feat_matrix_permute(edev, fm, &x, &y, &c, ofm);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Should ofm_storage_none() be rejected for operations that do not leave
results in the accumulator, as well as for non-zero OFM transpose?

This early return skips OFM region, base, stride, and tile bounds checks
for every caller, and calc_sizes_resize() and calc_sizes_elemwise() skip
marking info->output_region[].  Neither NPU_OP_RESIZE, NPU_OP_ELEMENTWISE,
nor non-accumulator NPU_OP_POOL modes (max, min, argmax) use the accumulato=
r.

In ethosu_gem_cmdstream_copy_and_validate(), NPU_SET_OFM_PRECISION rejects
non-zero NPU_OFM_TRANSPOSE_MASK for chained storage ((param >> 14) =3D=3D 2=
),
but not for storage mode none ((param >> 14) =3D=3D 3), while
feat_matrix_size() now returns before feat_matrix_permute().

If Ethos-U85 hardware does not suppress OFM writeback on these unsupported
configurations, an unprivileged user can bypass OFM DMA bounds checks and
write-fence tracking, or target an unused region whose NPU_REG_BASEP
register still holds a stale DMA address from a prior job.

Rejecting ofm_storage_none() in calc_sizes_resize(), calc_sizes_elemwise(),
and non-accumulator NPU_OP_POOL modes, and checking (param >> 14) >=3D 2 for
OFM transpose, would keep these undefined configurations fail-closed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ethosu-fix=
es-v6-0-3251e7b58fc2@kernel.org?part=3D20
