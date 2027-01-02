Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F111F606A687
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 08:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAM3Ut6x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36A4110E56B;
	Sat,  2 Jan 2027 08:51:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21B5510E503;
 Sat,  2 Jan 2027 08:51:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BFEB443C8F;
 Sat,  2 Jan 2027 08:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 720C61F000CA;
 Sat,  2 Jan 2027 08:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798879896;
 bh=pHj3ni+GwX61Ao+cRWTkB9umaRQzs/Um2/uoAMHNGRY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LAM3Ut6x01cebCKRQpbzpXoValSRltr2F2YFJViHiuazN6IM9F7oWZsWP43/j5Llt
 jcLXdGtKhXe+ppou0H8Hor6cZPGUF3g830eRrXAwE1eaFAFDjVrAohg05NXyNq7E/R
 Ws14FBw/iLT+u8s0LqEMGd8+Kzy0upLd1/Q7WWXpR/C5mZcY/UtfNTZDJB64O26hFv
 LktV7P66BogUT7SLBW5vFGsGlEH/c1COXxzbXfzC2CxxfPDckixpcSNzQJG1c7sAxn
 3hkX5C0bqh12YEQwtOnxlZwX+68XHzP1pBZALmlb24/Qns71I5SbfMVs22dwVxfUbu
 CEl4rXuxRwGAA==
Date: Sat, 2 Jan 2027 09:51:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, lumag@kernel.org,
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 freedreno@lists.freedesktop.org, konradybcio@kernel.org,
 linux-arm-msm@vger.kernel.org, 
 Simona Vetter <simona@ffwll.ch>, Bjorn Andersson <andersson@kernel.org>,
 abelvesa@kernel.org, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 dri-devel@lists.freedesktop.org, Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v9 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Message-ID: <20270102-fanatic-faithful-nuthatch-2f74b1@quoll>
References: <20261226032022.2058653-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261226032022.2058653-2-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261226032022.2058653-2-xiaqinghuan@mail.ustc.edu.cn>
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 26 Dec 2026 11:20:20 +0800, Qianhui Xu wrote:
> Some SoCs provide more than one reset for the MDSS hardware block.  On
> SM8750 the display clock controller exposes a second one,
> DISP_CC_MDSS_CORE_INT2_BCR, for a second MDSS core domain that dispcc
> models with its own GDSC (mdss_int2_gdsc) and its own clock family
> (disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).  Other dispcc
> drivers also define a second MDSS core reset, but their device trees do
> not describe it yet and converting them is out of scope for this
> series; only SM8750 needs it here.
> 
> Describe the property as one or two resets in the shared mdss-common
> schema, then state the count in each platform schema: the other 29
> consumers set maxItems: 1 and SM8750 sets minItems: 2.  The shared
> two-entry items list is also the upper bound, so a node listing three
> resets is rejected while each single-reset platform is limited to one.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  .../devicetree/bindings/display/msm/mdss-common.yaml        | 4 +++-
>  .../devicetree/bindings/display/msm/qcom,eliza-mdss.yaml    | 3 +++
>  .../devicetree/bindings/display/msm/qcom,glymur-mdss.yaml   | 3 +++
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




