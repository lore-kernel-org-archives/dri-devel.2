Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69DC606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaWh0xN8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45538112DF3;
	Thu, 10 Dec 2026 19:27:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C312E112DF3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:26:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A0872440B5;
 Thu, 10 Dec 2026 19:26:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67FAF1F00936;
 Thu, 10 Dec 2026 19:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930814;
 bh=vu8P8FjHjPg9k6bDFuFiLDQ89jHc37yfDyxShCcyrvA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CaWh0xN83vsN4lOa6jMpx0yfd4+5RVcVlvXeuPveBfn8yQ3CoSJ2pa6oM5SH5QvcW
 N4iBwRubRqksGQmwuEUYS4v/5Lz1xshZw8eJoE/ASFwtJttKbRFGf5UXquyMsHGsro
 yXU4BUoGFuED9ajRJelNYksh8R/bbclKULHA+WbT1PL3+kkBeSwTC71AMBgF12i5q9
 vIoCPqYeFIur3/cL6U9zec+Cl7zGph4kQ59N8ZXY6ZKUd5QFOdrGfax8ZUedKxLgBg
 xG+M7npHDEAI72Oca592tVIp0/I59FlXazHTXu3CjyEci9N1cvQ5k3aLn6r337VfaD
 xuYdfBKsV7HHw==
Message-ID: <sashiko-outbox-261925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/9] soc: qcom: mdt_loader: remove qcom_mdt_load()
To: "Mukesh Ojha" <mukesh.ojha@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261209192451.2978605-9-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-9-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:26:52 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: qcom: mdt_loader: undisclosed mapping change in
  qcom_mdt_load_no_init()
--

commit d8a9eab997da6b0c065a8765549a99d2ab290e92
Author: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

soc: qcom: mdt_loader: remove qcom_mdt_load()

This commit removes the unused qcom_mdt_load() wrapper along with its export
and header declaration, and moves the ioremap_wc()/iounmap() handling from
qcom_mdt_pas_load() into qcom_mdt_load_no_init() when mem_region is NULL.

> diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
> index c6ec67e1da09e..fd638833b17ef 100644
> --- a/drivers/soc/qcom/mdt_loader.c
> +++ b/drivers/soc/qcom/mdt_loader.c

[ ... ]

> @@ -353,12 +355,22 @@ int qcom_mdt_load_no_init(struct device *dev, const=
 struct firmware *fw,
>  	int ret =3D 0;
>  	int i;
> =20
> -	if (!fw || !mem_region || !mem_phys || !mem_size)
> +	if (!fw || !mem_phys || !mem_size)
>  		return -EINVAL;
> =20
>  	if (!mdt_header_valid(fw))
>  		return -EINVAL;
> =20
> +	if (!mem_region) {
> +		mapped =3D ioremap_wc(mem_phys, mem_size);
> +		if (!mapped) {
> +			dev_err(dev, "unable to map memory region: %pa+%zx\n",
> +				&mem_phys, mem_size);
> +			return -ENOMEM;
> +		}
> +		mem_region =3D (__force void *)mapped;
> +	}
> +
>  	is_split =3D qcom_mdt_bins_are_split(fw);

[ ... ]

> @@ -489,21 +475,14 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
>  int qcom_mdt_pas_load(struct qcom_pas_context *ctx, const struct firmwar=
e *fw,
>  		      const char *firmware, phys_addr_t *reloc_base)
>  {
> -	void __iomem *mem_region;
>  	int ret;
> =20
>  	ret =3D __qcom_mdt_pas_init(ctx->dev, fw, firmware, ctx->pas_id, ctx->m=
em_phys, ctx);
>  	if (ret)
>  		return ret;
> =20
> -	mem_region =3D qcom_pas_ctx_map(ctx);
> -	if (!mem_region)
> -		return -ENOMEM;
> -
> -	ret =3D qcom_mdt_load_no_init(ctx->dev, fw, firmware, (__force void *)m=
em_region,
> -				    ctx->mem_phys, ctx->mem_size, reloc_base);
> -	iounmap(mem_region);
> -	return ret;
> +	return qcom_mdt_load_no_init(ctx->dev, fw, firmware, NULL,
> +				     ctx->mem_phys, ctx->mem_size, reloc_base);
>  }

[Severity: Medium]
Should this commit also change the qcom_mdt_load_no_init() API and refactor
qcom_mdt_pas_load() without mentioning it in the commit message?

The commit message describes only removing the unused qcom_mdt_load()
wrapper, yet the diff also drops the !mem_region -EINVAL check in
qcom_mdt_load_no_init() and open-codes ioremap_wc() with dev_err().

This duplicates qcom_pas_ctx_map() from 0b0379fcf9ce ("remoteproc: qcom:
pas: Map/unmap subsystem region before auth_and_reset"), and since all other
callers pass a mapped mem_region, only qcom_mdt_pas_load() uses NULL.

Accepting NULL also turns an accidental NULL from a caller whose own mapping
failed into a silent internal ioremap_wc() instead of failing with -EINVAL.
Keeping qcom_pas_ctx_map() and iounmap() in qcom_mdt_pas_load() avoids both
issues, or the API change could be split into its own commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192451.2978=
605-1-mukesh.ojha@oss.qualcomm.com?part=3D8
