Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D96606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHfwE/9B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E75B7112A00;
	Wed, 16 Dec 2026 15:12:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2006D10E9CA;
 Wed, 16 Dec 2026 15:12:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 916054086D;
 Wed, 16 Dec 2026 15:12:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F721F00936;
 Wed, 16 Dec 2026 15:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797433945;
 bh=CLjkSnpZJlP9yk1hC3riMg8hUfup2dJAugBTGxwa6nA=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=HHfwE/9BuKbnOfk55wZq9H4Hc7HJemVQ+iyeHcA1agaQ0HK+q7t98rASNq5hrHCrk
 5ezaFbRv1GUGVFQ6eyryRZd7vvENTy+pwf0E0JYL5O6iM9b3o4C633Wzlr28j4MYBM
 yV3g7vpWn97xu8oJnoHsGr8kHZZOGHDpP7f5m0GDUWe2CidEw4672+yAJVOIVWXtsT
 8TyS70A/5SpWSeZ/AUaSD/otWceqCJJFyCGmAcDZ0tk5UbK/u1zhmzemvoclwZTPEw
 s1yEQSHp7O331zcOPrWZcFcM+F2MvtHDQNFxXrQCmVpcF1P9y6r1yubhz+0XhrCRq0
 GiL3u6PqXhUCA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] dt-bindings: display/msm: Fix SC8180X DSI PHY
 selection
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Linev <admin@mswin.me>
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, 
 mani@kernel.org, linux-phy@lists.infradead.org, jonathan@marek.ca, 
 lumag@kernel.org, freedreno@lists.freedesktop.org, 
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run, 
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216103243.345527-3-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
 <20261216103243.345527-3-admin@mswin.me>
Date: Wed, 16 Dec 2026 16:12:22 +0100
Message-Id: <179743394200.49586.7289874037228928914.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 13:32 +0300, Roman Linev wrote:
> The SC8180X MDSS binding requires qcom,dsi-phy-7nm, which selects
> v4.1 PLL and lane settings. Both PHYs are v4.0. With the v4.1 settings
> the Huawei MateBook E Go LTE displays noise instead of a readable
> image. Neither in-tree SC8180X board enables DSI: Qualcomm Primus and
> Lenovo Flex 5G both use eDP.
> 
> Require the SC8180X PHY compatible and update both examples. The PHY
> binding specifies the SM8150 fallback.
> 
> Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---
> v3: Require the SoC-specific compatible instead of retaining the old
>     value as deprecated. Explain the impact on existing boards.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
