Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAB0606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBiRYwIe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA9D110EFAD;
	Fri, 18 Dec 2026 04:42:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDACE10F00C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:42:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7215360102;
 Fri, 18 Dec 2026 04:42:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5F41F000DD;
 Fri, 18 Dec 2026 04:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797568964;
 bh=3jhqsIKXeLAvE8Oi8N+TWw/59+uG6acfa01tlpf2q90=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lBiRYwIelPcXwP+hChpUJyg6TUNyoorqNOVGgWwXZArykGhGnh8XEfvbXvtHBxnj6
 lt5ml57zZ4mASKuFYbJ6aW9d/kf+FZiYtj+GLpR+kGc5ibhPI1Riv/4tJJ1Ykd9eRK
 SFC5GMBF0DYmiWS5LLNJK27TKlfkinAKVJr9z37Oe6TYZgFV8axcbd3a7oRF6Vtln0
 KvAWDdpFUajHpubrr2+pRUqLlXA64hxKaHPm44C2JKTwTmXFGf+rP2ZSU2wPsU3wPP
 /OAG6lQs/QxONaEAFNoY+foBCXoDQ21AwC6b/Jj1XHpAgI6t+9I+9Jl/aCnGk/ZeId
 1Uq5dSh4DWL2w==
Message-ID: <sashiko-outbox-276709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/3] arm64: dts: qcom: sm8750: describe the second
 MDSS block reset
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>,
 dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218043240.1908744-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261218043240.1908744-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261218043240.1908744-4-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:42:43 +0000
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
- [Medium] arm64: dts: qcom: sm8750: two-reset MDSS fix untested after
  dropping RSCC
--

commit ecad759e32b6b855fb68cc5765e65a61249804bf
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

arm64: dts: qcom: sm8750: describe the second MDSS block reset

This commit adds DISP_CC_MDSS_CORE_INT2_BCR to the resets property of the
MDSS display-subsystem node in sm8750.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/q=
com/sm8750.dtsi
> index cf947acc57602..0f3e649787315 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -3359,7 +3359,8 @@ mdss: display-subsystem@ae00000 {
>  				 <&gcc GCC_DISP_HF_AXI_CLK>,
>  				 <&dispcc DISP_CC_MDSS_MDP_CLK>;
> =20
> -			resets =3D <&dispcc DISP_CC_MDSS_CORE_BCR>;
> +			resets =3D <&dispcc DISP_CC_MDSS_CORE_BCR>,
> +				 <&dispcc DISP_CC_MDSS_CORE_INT2_BCR>;
> =20
>  			interconnects =3D <&mmss_noc MASTER_MDP QCOM_ICC_TAG_ALWAYS
>  					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,

[Severity: Medium]
Has this two-reset configuration been verified to fix the cold-boot
display failures without DISP_CC_MDSS_RSCC_BCR?

The 15/15 clean-boot test also asserted DISP_CC_MDSS_RSCC_BCR.  The mdss
node only uses MDSS_GDSC and primary domain clocks, not MDSS_INT2_GDSC or
INT2 clocks, while disp_cc_sm8750_critical_cbcrs in dispcc-sm8750.c keeps
the RSCC AHB and VSYNC clocks enabled at boot.

If RSCC rather than INT2 was what prevented the cold-boot command DMA
timeouts and panel init failures, this leaves display bringup
intermittently broken while committing the qcom,sm8750-mdss binding
(minItems: 2) to an unverified reset list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218043240.1908=
744-1-xiaqinghuan@mail.ustc.edu.cn?part=3D3
