Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1478C606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMSFx3Ze
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FBE010E3E3;
	Fri, 18 Dec 2026 23:23:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8848610E3E3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:22:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 886A66127F;
 Fri, 18 Dec 2026 23:22:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16831F000D9;
 Fri, 18 Dec 2026 23:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636178;
 bh=khrsWkkVGHN53BOuRyoXd3a0EZ3UKf5Yig0zeBLpCa4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JMSFx3Zel5sRRQD/moAPvfjjw20s6Ze+XHqdGQkHh05KIFNvookOxqLedPgwOsanH
 fE5WFr/Yd1MoDSH7z46mwtnJq68nIMD7n5/RTjsxjl2FAx2kxpMrepQ/DlYBGobquA
 rhNaXQhLtYhD08+SQSqCH0JfoIwJDsDqkUv/6gL1cRxIdxWpL0m55ji6CpbrhOoxJr
 eGeQ7+s8A1HCSt67BqOi1iXYKnJHITlq9OLe+LeDX8RkEDaFFe5fLF65J6pqW8H2kr
 +3k+Hrt1LYhOGjGFs4A/pTXpdKaeSD9vZDuaDdWyOwEJ2gMdwGxmg/9fbR2sjjomnK
 9UcMYbipwPo2g==
Message-ID: <sashiko-outbox-278763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 21/70] pmdomain: qcom: cpr: Use u64 for frequency
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-21-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-21-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:22:57 +0000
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
- [Low] pmdomain: qcom: cpr: div64_ul() truncates u64 divisor in
  cpr_interpolate()
--

commit ff16f565e1af0b94d868c11dd6c7736ec6b64893
Author: Konrad Dybcio <konradybcio@kernel.org>

pmdomain: qcom: cpr: Use u64 for frequency

This commit converts frequency variables in the Qualcomm CPR driver from
unsigned long to u64 and updates the related divisions to avoid 32-bit
overflows above 4 GHz.

> diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/c=
pr-common.c
> index f388263bfb555..50c27d5e14d09 100644
> --- a/drivers/pmdomain/qcom/cpr-common.c
> +++ b/drivers/pmdomain/qcom/cpr-common.c

[ ... ]

> @@ -283,7 +283,7 @@ EXPORT_SYMBOL_GPL(cpr_calculate_scaling);
>  int cpr_interpolate(const struct corner *corner, int step_volt,
>  		    const struct fuse_corner_data *fdata)
>  {
> -	unsigned long f_high, f_low, f_diff;
> +	u64 f_high, f_low, f_diff;
>  	int uV_high, uV_low, uV;
>  	u64 temp, temp_limit;
>  	const struct fuse_corner *fuse, *prev_fuse;
> @@ -305,14 +305,14 @@ int cpr_interpolate(const struct corner *corner, in=
t step_volt,
>  	if (f_high <=3D f_low || uV_high <=3D uV_low || f_high <=3D corner->fre=
q)
>  		return corner->uV;
> =20
> -	temp =3D (u64)f_diff * (uV_high - uV_low);
> +	temp =3D f_diff * (uV_high - uV_low);
>  	temp =3D div64_ul(temp, f_high - f_low);

[Severity: Low]
Should this use div64_u64() instead of div64_ul()?

On 32-bit builds, div64_ul() maps to div_u64(), truncating the u64
divisor f_high - f_low to 32 bits.  This can miscalculate the
interpolated voltage, or divide by zero if f_high - f_low is a multiple
of 2^32 Hz despite the 64-bit f_high <=3D f_low check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D21
