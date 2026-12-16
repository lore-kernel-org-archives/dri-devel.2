Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA06606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOHsBXqk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 867791125BD;
	Wed, 16 Dec 2026 08:55:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42DAC1125BD;
 Wed, 16 Dec 2026 08:55:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 125C242A71;
 Wed, 16 Dec 2026 08:55:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13C1B1F00936;
 Wed, 16 Dec 2026 08:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411328;
 bh=x5vcKfSyU8S2Iufe7EXRMRD6paRMpMyxQ9nLr4m67e4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ZOHsBXqkiEkfE/msj/0VY1GKRlT/wzVxy6nPo9d/T1tZ+rymq16cURFsrSbJf038r
 1y07WhwPR3cEgMx+TQSqWVcjUumhZZ7cVbY+Bu+INEYS0e+RJmd7aN5USi2LPh8K/r
 te1yg6bZ9O10TAiZxexzh2LK2t3hbnCOtc+UMo/uTDNTvrvovilzNSEyza6dj4DF95
 Hyqv03pipxFy+qMTxAkb233fv+WL4WCuMAiK/QTsIrYIZB0/3SdkKd+hZufW9lCdC4
 wWSv61Q+SWDeiTnsixQs0brQ94y6dE5vvokOgRcTokgghri7If8AKyfIg6pzin3zok
 81Acb8OMqXheQ==
Date: Wed, 16 Dec 2026 09:55:24 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Linev <admin@mswin.me>
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 lumag@kernel.org, jonathan@marek.ca, freedreno@lists.freedesktop.org, 
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, 
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Message-ID: <20261216-sassy-delectable-griffin-f9c09a@quoll>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
 <20261215115827.1302369-3-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215115827.1302369-3-admin@mswin.me>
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:58:27PM +0300, Roman Linev wrote:
> Describe both SC8180X DSI PHYs as v4.0, as identified by the
> downstream SDMshrike device tree.
> 
> The generic qcom,dsi-phy-7nm compatible selects the v4.1
> configuration in the MSM DSI PHY driver. On the Huawei MateBook E
> Go LTE (gaokun2), this results in a noisy image despite both DSI
> hosts binding and the CRTC being active.
> 
> Use qcom,dsi-phy-7nm-8150 for both PHYs to select the existing
> v4.0 configuration. This restores readable display output at
> 1600x2560 at 60 Hz.
> 
> Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---
> An OpenAI coding assistant compared the sources, prepared this patch
> and message, and ran the automated follow-up test.
> 
> The visual comparison used an out-of-tree board DT on v7.4-rc3.
> A follow-up RAM boot used this patch unchanged on linux-qclaptops
> b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
> matched the patched Qualcomm tree byte for byte. The live DT showed
> qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
> and enabled at 1600x2560, 60 Hz. The second run did not independently
> verify the image on the panel.
> 
> A probe-time PLL lock warning remained during the visual comparison.
> 
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -3183,7 +3183,7 @@
>  			};
>  
>  			mdss_dsi0_phy: phy@ae94400 {
> -				compatible = "qcom,dsi-phy-7nm";
> +				compatible = "qcom,dsi-phy-7nm-8150";

So this should rather be qcom,sc8180x-dsi-phy-7nm + qcom,dsi-phy-7nm-8150


Best regards,
Krzysztof

