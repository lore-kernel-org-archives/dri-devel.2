Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D89606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLiXPmUe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A83DF10FF30;
	Tue, 15 Dec 2026 13:44:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C494910FF30
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:44:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 49E6A61883;
 Tue, 15 Dec 2026 13:44:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8221F01565;
 Tue, 15 Dec 2026 13:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797342266;
 bh=2yww/2oLmgHLHKHVjcxy0dzA5iGUZycb/mofCRtdh9s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MLiXPmUe9bR2bz9weQg3Nkkbx1Rt9gTyNJPfPH/oAcviKlwWV1Em2eU4HFmlrlBdg
 M4OMvBxsTC+EQqe6TJrHpNEZjaozB1TBDKCyKUfSAJIGtAf7JYqAeCsTOoRYdt+KhV
 2rDgmTGvu7eqA7QodeiYqx2TM/1LHhXnE8zO3BgUZ3+F8U7Wi1H13fF3fSFu5B0niz
 HTbq//cnw3lV0vSasvGFhVPmiB0+E4s0Oi9W/1zlpPH37/xy1ucpF/03X0o8tbdrbp
 +/gP/r+gXBXD+4kaNZ1UPqU2ooP/r5mNnpHa9dsMXYAUdJFNchx3gwJHA6H07Or9FN
 4YgVkroFrWYeQ==
Message-ID: <sashiko-outbox-270710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:44:24 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: qcom: missing NULL check on match data in
  gx_clkctl_kaanapali_probe()
--

commit b37e1f7f07432b84b69e5f880c59dbe7bf3af4a9
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: Add Hawi GXCLKCTL support

This commit adds a Hawi-specific clock controller descriptor with the
additional GX Malu GDSC power domain and selects the descriptor via OF
match data in gx_clkctl_kaanapali_probe().

> diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxc=
lkctl-kaanapali.c
> index 8b71dc66ebbd6..5a66d2161ea65 100644
> --- a/drivers/clk/qcom/gxclkctl-kaanapali.c
> +++ b/drivers/clk/qcom/gxclkctl-kaanapali.c

[ ... ]

>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>  {
> +	const struct qcom_cc_desc *desc;
>  	int ret;
> =20
> -	ret =3D qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
> +	desc =3D of_device_get_match_data(&pdev->dev);
> +	ret =3D qcom_cc_probe(pdev, desc);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can desc be NULL here?  If a platform device is bound without an OF match
(for example via driver_override), of_device_get_match_data() returns
NULL and qcom_cc_probe() -> qcom_cc_map() dereferences desc->config,
causing a NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D2
