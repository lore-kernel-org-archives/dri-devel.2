Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D26F606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXyMvlem
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79CD310E197;
	Wed,  2 Dec 2026 09:22:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72EDA10E197
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:22:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1A6764034F;
 Wed,  2 Dec 2026 09:22:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9841F00925;
 Wed,  2 Dec 2026 09:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796203355;
 bh=2Mvw0QnKf3FxxxK/1Wt3RqMEesD+T/3cBlaLo9saiQA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XXyMvlemXI1llbDqMb6WzTJMga0bfQbSUTKMXbK0tFZVkbzZrxhGCaHxpgMPxGnlB
 aFVg1/dNL7aMEuKDGv4eNdqUptrqG/h/uEYdlw0m7kNtSk/J7Y4VeXkFYtfnm3Yceu
 nhmkkFMA/0A7XhX5U37vWnI7pB3QJyyq5l4mXQymRVhoO2nlo99nNZCtX+DvJoowh+
 TTNxnm1e+xS4L0Y/c4LkdAMtL3RQeGHe9bXwipXDh1FYATM7JHM3i7EuPINPMFy35N
 /sPIOw6DZk5eTIK0tGge0oVsyQ4tFgGQSXzDAfsGmq+2JI0rr9gDNej5RA1uKkaeOe
 eu3bFulbt5nFw==
Message-ID: <sashiko-outbox-245292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>,
 dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:22:34 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: msm: misdescribed MDSS_CORE_INT2 reset in
  mdss-common
--

commit c267506a213b04f1a6f8cf4d3153a4fc5c38aee1
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

dt-bindings: display: msm: mdss-common: describe additional block resets

This commit updates the MDSS common Device Tree binding to allow a second
reset entry for the MDSS_CORE_INT2 domain and adds the second reset to the
SM8750 MDSS example.

> diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.ya=
ml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> index c6305a6e03346..51ef4cc74e818 100644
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
> +      - description: MDSS core INT2 interrupt controller reset

[Severity: Low]
Should the second reset item be described as the second MDSS core domain
reset rather than an interrupt controller reset?

As noted in the commit message and defined in
drivers/clk/qcom/dispcc-sm8750.c, DISP_CC_MDSS_CORE_INT2_BCR resets the
second internal MDSS core domain (paired with mdss_int2_gdsc and the
disp_cc_mdss_mdp1_clk / disp_cc_mdss_ahb1_clk clock branches), not an
interrupt controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202090933.3989=
092-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
