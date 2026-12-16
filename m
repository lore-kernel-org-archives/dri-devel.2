Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCDC606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcT5k+eU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F785112A09;
	Wed, 16 Dec 2026 15:12:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0458D112A01;
 Wed, 16 Dec 2026 15:12:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF34444F29;
 Wed, 16 Dec 2026 15:12:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0415E1F00936;
 Wed, 16 Dec 2026 15:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797433958;
 bh=PjQQzHWuxqYWcnOLzgGblqGPjAKcva28PYFt0lLu5o0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=FcT5k+eU1dw3IwQ2Q6nQP7snk42P/JCw3z/fDVbWnY24u2LWZ+4fluwqRFdiq/y31
 z2dfGuRw3e7z5WdDMLhPZnJo3MprpACWVXlT8poA+MSpVM0s6Qpk69VkBJl8Itk8go
 7NlkFd9EIZTC4xB2AC33ZWYGB5O2/QKXJGPDAU84crt3m6sjVUcAJOAwDB9/iHR1su
 u9dZZW40Buxu/YHef4CmzWzdcOZW70ioYAHRw6aqOLc4PnSLEI2ilp6IREbSR7v/BT
 OgAsiu3N0Kpd/Io/optZZLJdhl6Bzfh92aUHSSCpM7yqN4cSLFKrEYeGXWEhtR/tue
 qVqpoxYZ/fh7A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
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
In-Reply-To: <20261216103243.345527-4-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
 <20261216103243.345527-4-admin@mswin.me>
Date: Wed, 16 Dec 2026 16:12:35 +0100
Message-Id: <179743395561.49586.8335390874503111344.b4-reply@b4>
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
> Both SC8180X DSI PHYs are v4.0, as described in the downstream
> SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
> the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
> MateBook E Go LTE this leaves the panel displaying noise even though
> both DSI hosts bind and the CRTC is active.
> 
> Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
> for both PHYs. The SM8150 v4.0 settings restore readable output at
> 1600x2560 at 60 Hz.
> 
> Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---
> v3: Put the SC8180X compatible first on both PHYs, as suggested by
>     Krzysztof Kozlowski.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
