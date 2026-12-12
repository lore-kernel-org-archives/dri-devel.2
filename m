Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A550D606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW4DJISV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9B7B10E010;
	Sat, 12 Dec 2026 05:14:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAB0A10E010
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:14:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D0C8B6004E;
 Sat, 12 Dec 2026 05:14:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B291F00936;
 Sat, 12 Dec 2026 05:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797052475;
 bh=yFzZRBa9uMf65iq7kllq2n0m8kUhZg6WLHQ+hov/o4M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CW4DJISVNzaRlqbo32kXG+vLoImAdNf1+QGhHyQFbJpknuesQkS+Q5CKHIxYJ0Btk
 pYU3AtNwnmVljg3zYoib8/lwLOBCUmnfoVA568n4hVwYZ/sHlwi0IhGl+O2SO5cJY+
 1fdn1/AfKbjaNSDy5VLUw6PAMBoxZ64Sy0sNh+SN6scozrc6qXFad9Z8Uy7kzcIunr
 /F7W20+Mvjtr4NSBjCUqZuVPOWDG1vjMO/Jk9KM5uetk0uOkMBHdxyjQmA5NZFf0wO
 RebmEbV/dGdtcPljZj0jodfl4mK0u0Ax/LVSIuuIMGeL00Iq1R5wkWRb1H4ymIc53V
 vxBEXQig1/ENA==
Message-ID: <sashiko-outbox-265059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>,
 dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:14:34 +0000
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
- [Low] dt-bindings: display: msm: widening resets loosens single-reset
  SoC schemas
--

commit 18f267f2cd32cb183e7c99584aa4dd245c80420c
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

dt-bindings: display: msm: mdss-common: describe additional block resets

This commit widens the resets property in mdss-common.yaml from one to up to
two entries and updates the qcom,sm8750-mdss.yaml example to list a second
reset.

> diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.ya=
ml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> index c6305a6e03346..116ce9cfae226 100644
> --- a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> @@ -84,8 +84,10 @@ properties:
>            - const: cpu-cfg
> =20
>    resets:
> +    minItems: 1
>      items:
> -      - description: MDSS_CORE reset
> +      - description: MDSS core reset
> +      - description: second MDSS core reset (DISP_CC_MDSS_CORE_INT2_BCR)

[Severity: Low]
Does widening resets in mdss-common.yaml loosen validation for the
single-reset qcom,*-mdss.yaml bindings?

None of the 30 platform schemas referencing mdss-common.yaml override
resets, so dtbs_check will now accept two resets on the roughly 20
platforms (such as sm8250 and sc8280xp) that only have one MDSS core
reset.

Following the convention used for clocks, interconnects, and
power-domains in commit 1c51cd5b7e5e ("dt-bindings: display: msm: Add
INT2 GDSC to Kaanapali DPU"), single-reset bindings should constrain
resets to maxItems: 1.

Also, the shared description hardcodes DISP_CC_MDSS_CORE_INT2_BCR, even
though sibling clock controllers such as drivers/clk/qcom/dispcc0-nord.c
use MDSS_DISP_CC_MDSS_CORE_INT2_BCR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212045832.2974=
122-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
