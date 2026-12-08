Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BB0606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goX/bHOO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B6AE10FB21;
	Tue,  8 Dec 2026 15:01:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E264710FB25
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 15:01:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 99E7D4186E;
 Tue,  8 Dec 2026 15:01:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF2A1F0092B;
 Tue,  8 Dec 2026 15:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796742081;
 bh=EVlX6Hizu3W1YD/ETDcc1HM6qK5Xk3RMHNyjuOWIcak=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To;
 b=goX/bHOO05dzO8TLeNd7a8zfFmc6mJQC8yLQQVyEy56nudJOgBXuZmcRf/fErMWP1
 vxrkYxHi2GcgsV9/xv21CKJnpqGHO/pNQRMiliQnbHygQhOXnI3/durZC2XscNGqiK
 T4eYX3Nzp4rpOdbQ5ZcxJCZJAveApRsi7VGTsYlX4G/V4cRyFeApvTf8kQHLY1JU89
 drOHAeFGkfQjYNqMVs7jBJDZ3g/jATAMKeLqRz1rUVfVz3e6CTtpFA6+v3HScVdcUn
 R9Q2iG03honHYTahSc2IM5beGTdeyp0+YwZEbU+6/wyad/yRXuFNtx8CmhgASHc596
 bgkSlpKYkACJQ==
Message-ID: <ff9ab1b4-395b-4bc4-823d-5e0d98076fd5@kernel.org>
Date: Tue, 8 Dec 2026 17:01:16 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 03/10] drm/panel: novatek-nt36672e: Fix the reset GPIO
 polarity
From: Vladimir Zapolskiy <vz@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Ritesh Kumar <quic_riteshk@quicinc.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org,
 Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-4-vz@kernel.org>
In-Reply-To: <20261126134508.320700-4-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linus, Bartosz,

On 11/26/26 15:45, Vladimir Zapolskiy wrote:
> The RESET_N pin of NT36672E panels is an active low signal, however
> the driver drives the reset GPIO with inverted logical values, thus
> the reset GPIO has to be described as active high in device trees,
> which contradicts the panel hardware as well as the panel-common.yaml
> convention.
> 
> Fix the driver to assert the reset GPIO to put the panel into reset,
> and to deassert it to release the panel from reset along with adding
> a gpiolib-of quirk, which enforces the active low polarity of the
> NT36672E panel reset GPIO. With the quirk the reset signal levels
> remain unchanged for dtbs, which describe the reset GPIO as active
> high, and device trees, which describe it as active low, start to work.
> 
> To: Linus Walleij <linusw@kernel.org>
> To: Bartosz Golaszewski <brgl@kernel.org>
> Cc: linux-gpio@vger.kernel.org
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   drivers/gpio/gpiolib-of.c                      | 9 +++++++++
>   drivers/gpu/drm/panel/panel-novatek-nt36672e.c | 8 ++++----
>   2 files changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
> index 8bc4562608e1..2e14173196e9 100644
> --- a/drivers/gpio/gpiolib-of.c
> +++ b/drivers/gpio/gpiolib-of.c
> @@ -248,6 +248,15 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
>   		 * compatible.
>   		 */
>   		{ "sdw10217201000",	"powerdown-gpios", false },
> +#endif
> +#if IS_ENABLED(CONFIG_DRM_PANEL_NOVATEK_NT36672E)
> +		/*
> +		 * The RESET_N pin of Novatek NT36672E panels is an active low
> +		 * signal, however the panel driver and the device trees used
> +		 * the inverted polarity and described the reset GPIO as
> +		 * active high.
> +		 */
> +		{ "novatek,nt36672e",	"reset-gpios",	false },
>   #endif
>   	};
>   	unsigned int i;
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index 85902338f10d..364e0855280f 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -372,12 +372,12 @@ static int nt36672e_power_on(struct nt36672e_panel *ctx)
>   	 * Reset sequence of nt36672e panel requires the panel to be out of reset
>   	 * for 10ms, followed by being held in reset for 10ms and then out again.
>   	 */
> -	gpiod_set_value(ctx->reset_gpio, 1);
> -	usleep_range(10000, 20000);
>   	gpiod_set_value(ctx->reset_gpio, 0);
>   	usleep_range(10000, 20000);
>   	gpiod_set_value(ctx->reset_gpio, 1);
>   	usleep_range(10000, 20000);
> +	gpiod_set_value(ctx->reset_gpio, 0);
> +	usleep_range(10000, 20000);
>   
>   	return 0;
>   }
> @@ -387,7 +387,7 @@ static int nt36672e_power_off(struct nt36672e_panel *ctx)
>   	struct mipi_dsi_device *dsi = ctx->dsi;
>   	int ret = 0;
>   
> -	gpiod_set_value(ctx->reset_gpio, 0);
> +	gpiod_set_value(ctx->reset_gpio, 1);
>   
>   	ret = regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
>   	if (ret)
> @@ -544,7 +544,7 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   	if (ret < 0)
>   		return ret;
>   
> -	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>   	if (IS_ERR(ctx->reset_gpio))
>   		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio), "Failed to get reset-gpios\n");
>   

I kindly ask you to review/ack this change, which corrects the polarity
of panel's reset GPIO.

-- 
Best wishes,
Vladimir
