Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794C2606A680
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hb1GQPsq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DADC7113B66;
	Fri, 18 Dec 2026 23:23:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1AB710E7AE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:23:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7722B61369;
 Fri, 18 Dec 2026 23:23:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBD431F000D9;
 Fri, 18 Dec 2026 23:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636219;
 bh=Ah8aq4PqW8gFepl35kqJocM6MJIg/OzMudZ7jmjZpcQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hb1GQPsqghxQ1Ut9I6GwLJI8stQt6hHZLsTrx09zhOwxslc/26FdlRDXGT4i0gVEH
 6wVMEJSktDPFSD83taDJJFJW9zbsqAnMhEuvV3N3s59Vg22unMhRBNfRU9HCgGJbw+
 P9ZLx8rupu3yTtovNDfGTZZCON7ozc2ngIHC+xfVhT2f+rbFcm+6ECObrBZsUTq2Mz
 6UtEWi6PUMLQ41yosZdPXTvKTITigSMOQW5UFM9eDIp942dQyFpRpKnr+0looLXWOn
 9GceDtRwjs7sjIPFfC8y8GGlvKikbOnrxUaIgcfq4o9Y/ye9XPOwHR+zuJxOPFPuvj
 QhfkfQohXnhig==
Message-ID: <sashiko-outbox-278765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 22/70] pmdomain: qcom: cpr-common: Add threads support
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-22-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-22-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:23:38 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] pmdomain: qcom: cpr-common: undersized cpr_name[11] buffer in
  cpr_get_fuses()
- [Low] pmdomain: qcom: cpr-common: signed/unsigned mismatch in
  cpr_get_fuses()
--

commit 7a3428d05fff41f3265cf89e6ba199ae5eb1db65
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

pmdomain: qcom: cpr-common: Add threads support

This commit adds a thread ID parameter to cpr_get_fuses() and
cpr_get_fuse_corner() and adds fields to struct fuse_corner_data and
struct corner in preparation for CPR3+ support.

> diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/c=
pr-common.c
> index 50c27d5e14d09..658c4ab38c51b 100644
> --- a/drivers/pmdomain/qcom/cpr-common.c
> +++ b/drivers/pmdomain/qcom/cpr-common.c
> @@ -73,35 +73,42 @@ static int cpr_read_fuse_uV(int init_v_width, int ste=
p_size_uV, int ref_uV,
>  	return DIV_ROUND_UP(uV, step_volt) * step_volt;
>  }
> =20
> -const struct cpr_fuse *cpr_get_fuses(struct device *dev,
> +const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
>  				     unsigned int num_fuse_corners)
>  {
>  	struct cpr_fuse *fuses;
> -	int i;
> +	char cpr_name[11]; /* length of "cpr" + length of UINT_MAX (7) + \0 */
> +	unsigned int i;
> =20
>  	fuses =3D devm_kzalloc_objs(dev, *fuses, num_fuse_corners);
>  	if (!fuses)
>  		return ERR_PTR(-ENOMEM);
> =20
> +	/* Support legacy bindings */
> +	if (tid =3D=3D UINT_MAX)
> +		snprintf(cpr_name, sizeof(cpr_name), "cpr");
> +	else
> +		snprintf(cpr_name, sizeof(cpr_name), "cpr%d", tid);

[Severity: Low]
Is cpr_name[11] undersized for formatting "cpr%d"?

UINT_MAX is 10 decimal digits, not 7, so "cpr%u" needs 14 bytes and a
signed int formatted with "%d" needs up to 15 bytes for INT_MIN.
Because cpr_get_fuses() is exported and GCC cannot bound tid, this
triggers a -Wformat-truncation warning on GCC W=3D1 builds.

Sizing cpr_name to 14 or 15 bytes (or using devm_kasprintf() directly)
avoids the warning and potential truncation.

> +
>  	for (i =3D 0; i < num_fuse_corners; i++) {
> -		char tbuf[32];
> +		char tbuf[50];
> =20
> -		snprintf(tbuf, 32, "cpr_ring_osc%d", i + 1);
> +		snprintf(tbuf, sizeof(tbuf), "%s_ring_osc%d", cpr_name, i + 1);

[Severity: Low]
Should tid be unsigned int or u32 in cpr_get_fuses() to match its
UINT_MAX sentinel and cpr_get_fuse_corner()?

cpr_probe() passes UINT_MAX to signed int tid (implicitly converting it
to -1), and tid =3D=3D UINT_MAX relies on usual arithmetic conversions while
any other negative value formats as "cpr-<n>".

In addition, i was changed to unsigned int, so the four snprintf() calls
formatting i + 1 should use "%u" rather than "%d".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D22
