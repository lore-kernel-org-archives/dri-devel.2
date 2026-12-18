Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCCE606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+iAoi6h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAF1810F1CA;
	Fri, 18 Dec 2026 04:46:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1C9610F0AE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:46:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 79E1743773;
 Fri, 18 Dec 2026 04:46:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29C651F000D9;
 Fri, 18 Dec 2026 04:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797569204;
 bh=Fs4kWgMwtcNOX9JWCg9D/ph1gL7rua7zSwb+I0tYHNo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Z+iAoi6hrBcCS8CdYN0Fd0ZSHEMkC3/NrZjdAcU9f5eetz6ZTQ/YJYCGkQbbuhRlJ
 RVenWRI0aXYCIFkG8rnNEKIUfLHXk9jXUJCpO/NY24SbKI7yDILrs09NphsaZBfMQ/
 TLexVe2hlHT5dxz0inKArPYXp0SEduVGsyqTI5/CiePGc1Af55AAS7igiAqw8g7RR5
 LTEcy4hMeq2pFWiTwzt5TJTyMtNeLybLcXLS98sTbEQ3JqrpoiHJ/p18sEszeZXh0r
 kaCcuNa5YQWGmRGdVkOAhWIqnVcCDqrn77wdwZpyDYvdEiGIt37PUv8nAV9HOJ8lF0
 pksU4Hj1y0iMQ==
Message-ID: <sashiko-outbox-276733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>,
 dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218043240.1908744-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261218043240.1908744-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261218043240.1908744-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:46:43 +0000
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
- [Low] dt-bindings: display: msm: false SM8750-only reset claim for 9
  INT2 SoCs
- [Low] dt-bindings: display: msm: omitted qcom,sm7250-mdss.yaml resets
  constraint
--

commit 92c203ae67fd4ba22b0d17fe00ba7c3ab76fd1e8
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

dt-bindings: display: msm: mdss-common: describe additional block resets

This commit expands the resets property in mdss-common.yaml to allow one or
two resets, adds resets: maxItems: 1 to 28 platform MDSS bindings, and
requires two resets in qcom,sm8750-mdss.yaml.

> (disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).  Only SM8750 has
> this second reset, so every other platform must keep allowing one.

[Severity: Low]
Is this hardware claim accurate?  Nine other platforms capped at
maxItems: 1 here also expose DISP_CC_MDSS_CORE_INT2_BCR and a second MDSS
core GDSC in drivers/clk/qcom/dispcc-*.c: eliza, glymur, kaanapali, milos,
sar2130p, sm8450, sm8550, sm8650, and x1e80100.

Keeping maxItems: 1 on those schemas prevents them from describing the
second reset in DT without further schema edits.  If only SM8750 is meant
to be converted here, the commit message should say that rather than
claiming only SM8750 has the reset in hardware.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.ya=
ml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> index c6305a6e03346..9ec6927adf8cc 100644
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
> +      - description: second MDSS core reset, if the SoC has a second MDS=
S core domain
> =20
>    memory-region:
>      maxItems: 1

[Severity: Low]
As reported by Krzysztof Kozlowski on v7 [1], should
Documentation/devicetree/bindings/display/msm/qcom,sm7250-mdss.yaml also
restrict resets to maxItems: 1?

There are 30 schemas referencing mdss-common.yaml, not 29, and
qcom,sm7250-mdss.yaml was omitted from this patch.  Without a resets
override it inherits the widened two-item limit during dtbs_check, and
the commit message count of 28 other consumers is off by one.

[1] https://lore.kernel.org/r/20261215-married-asp-of-artistry-bc5aed@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218043240.1908=
744-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
