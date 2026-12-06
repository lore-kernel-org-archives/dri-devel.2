Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE9F606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 00:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a-marquet.fr header.i=@a-marquet.fr header.a=rsa-sha256 header.s=gm1 header.b=P153ttzA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8822110E669;
	Sun,  6 Dec 2026 00:15:10 +0000 (UTC)
Received: from relay4-d.mail.gandi.net (relay4-d.mail.gandi.net
 [217.70.183.196])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46D6410E669
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 00:15:04 +0000 (UTC)
Received: by mail.gandi.net (Postfix) with ESMTPSA id 34BA33EC5A;
 Sun,  6 Dec 2026 00:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a-marquet.fr;
 s=gm1; t=1796516102;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=At93Iwhp9mXVix3A6cE0124ymtVjoUWrJu19/db/7zk=;
 b=P153ttzAYMgCfdoVwFzWY0oQglzZ4VZ8CuPbvjobZGl/80M+u0+G5eS1Fy67m6bcj8lJ5G
 PaNBl1B54ATKnse7RLkYu4nz6brDxvSxqKH7TbDDcISvBUQh7dShxuQIV0I6s7GOhkFBsN
 tTApDa716eEj7sJXC5ZOTzJ3iLE4YwcWDL4hXr3G2yu9rmiI1cHtpgeVrNmWSJdConp3px
 fZjintSV8pjI+twfHzmJjNw+II3ugAbsW/veRfhYE3cwH0fiyBfy/eThFrfMOAE9fBXE+g
 7JpDSQSk7EB1lVFu50hHBhTzlQRo+Wq8++M6LQqVzN8F+3EhIe1oP5+TpjZvpA==
Date: Sun, 6 Dec 2026 01:14:56 +0100
From: Alexandre Marquet <tb@a-marquet.fr>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>
Subject: Re: [PATCH] drm/exynos: dp: Enable pipe clock from encoder
 enable/disable callbacks
Message-ID: <axSpANDNaU8AEHuq@laptop-218>
References: <CGME20261119223849eucas1p1ead1f9ecc9bab76245a4cb6cb91d8e00@eucas1p1.samsung.com>
 <20261119223843.3694307-1-m.szyprowski@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261119223843.3694307-1-m.szyprowski@samsung.com>
X-GND-Sasl: tb@a-marquet.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTEjj7Uj/g92UCQa0QVDu2tb5lC8DNe3I2sxJjFJkxAezsvZBIVDh7BVI63sYXhx/G2yQkt6wZm+2g9R9ypXLlkkmYqwRGoMpZFZ6qi63J8Z0tdrIvCTW7j4fK+9aUMEcLCW7ybH0EsJO4f7oCsCphsUb/zjBWVBtVvfMnzIUaZNujaMUqe/8PPJBXhPFH0WofQxc4mmWF1POq8lO8oDaVGbBtnSaWXVCsgbNGopdPtWF9snbwTjdGQ/ce0S4Mc2ymrq2EC1ci3aQ/QmmpgPg0W4l3M9ma6TDQHOLw2izo3iEGxPn//kb0ONa7DiW45p2Gsa+pWZYG53s++C7T+YzmOEL0EJG6jrrLF/inIweO3ZHyoUPY0k0w1BOd0+mShjhM74kfVOLUQ9/4/zB2iLz7YrwTXpupxi/bbPeCpSTm0bOi9b3BAmhN1gkqthOw/1K7fLUzoSu5UlKaoxIgkTbXyfGp0SREFZa173lcovJm60p3wIggwu7ALlVwC6CwMsw7Gt9BZWJnPrCdljSjpvS5ODrOm7l9M4XPKEYi8lXxSymRCO7kdNu86z3lbJ2d1X+Cd5irgG0QUT1R6BLm4ArJgtd2WRlu0Q97lOruGmLgiKXnR2PcSl1nyHsdyNbAkO9IgGY9bdjAUnzVMZrx2mXT2gCBIUlw9now7qMKb7fV6GEw
X-GND-State: clean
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le Thu, Nov 19, 2026 at 11:38:42PM +0100, Marek Szyprowski a écrit :
> The FIMD -> DP video (pipe) clock is switched from the analogix_dp
> runtime PM callbacks through plat_data->power_on()/power_off(). This
> only works if the DP device runtime suspends while the encoder is still
> attached to the CRTC, i.e. synchronously from the bridge disable path,
> and runtime resumes from the bridge enable path. Otherwise power_off()
> bails out with -EPERM because encoder->crtc is already NULL, the FIMD
> driver keeps its cached dp_clk_enabled state set, and after FIMD loses
> power during system suspend the clock is never enabled again. Enabling
> the bridge on resume then fails on Exynos5250 Snow:
> 
>   exynos-dp 145b0000.dp-controller: Timeout of slave video streamclk ok
>   exynos-dp 145b0000.dp-controller: unable to config video
>   [drm:analogix_dp_bridge_atomic_enable [analogix_dp]] *ERROR* dp commit error, ret = -110
>   exynos-dp 145b0000.dp-controller: failed to set bridge, retry: 0
>   ...
>   exynos-dp 145b0000.dp-controller: too many times retry set bridge, give it up
> 
> This happens whenever the DP device stays runtime active across the
> display disable, for example when runtime PM is blocked by writing "on"
> to its power/control sysfs attribute. Since commit f2b556e3dad6 ("PM:
> runtime: Update last_busy before calling rpm_suspend() in rpm_idle()")
> it also happens by default, because pm_runtime_put_sync() in the bridge
> disable path now only schedules an autosuspend after the 100ms delay and
> the device is runtime suspended only later by
> pm_runtime_force_suspend().
> 
> Tie the pipe clock to the display state instead of the DP device power
> state: enable it from the encoder .enable callback and disable it from
> the encoder .disable callback. The atomic helpers call them after the
> CRTC is enabled and before the bridge enable, and after the bridge
> disable and before the CRTC disable, so the FIMD is active, the clock
> is running when the analogix DP configures the video input, and
> encoder->crtc is valid in both cases. This also matches the other Exynos
> DRM drivers, which switch the pipe clock from their enable/disable
> callbacks.
> 
> Fixes: 3424e3a4f844 ("drm: bridge: analogix/dp: split exynos dp driver to bridge directory")
> Fixes: 73f613908eb1 ("drm/bridge: analogix_dp: move platform and PHY power handling into runtime PM")
> Closes: https://lore.kernel.org/all/av9AkwQDhB7O4wgl@google.com/
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
> This patch has been developed with LLM assistance and have been tested
> on the real Exynos5250-based Snow Chromebook device.
> 
> Best regards
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland

Tested-by: Alexandre Marquet <tb@a-marquet.fr>

Works fine on Google Nexus 10 (using this patch as a drop-in replacement
for PATCH 2/4 of [1].

[1] https://lore.kernel.org/all/20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr/

> ---
>  drivers/gpu/drm/exynos/exynos_dp.c | 41 +++++++-----------------------
>  1 file changed, 9 insertions(+), 32 deletions(-)
> 
> diff --git a/drivers/gpu/drm/exynos/exynos_dp.c b/drivers/gpu/drm/exynos/exynos_dp.c
> index 4db7400c8a23..8beae1132dfa 100644
> --- a/drivers/gpu/drm/exynos/exynos_dp.c
> +++ b/drivers/gpu/drm/exynos/exynos_dp.c
> @@ -32,8 +32,6 @@
>  
>  #include "exynos_drm_crtc.h"
>  
> -#define to_dp(nm)	container_of(nm, struct exynos_dp_device, nm)
> -
>  struct exynos_dp_device {
>  	struct drm_encoder         encoder;
>  	struct drm_device          *drm_dev;
> @@ -43,39 +41,20 @@ struct exynos_dp_device {
>  	struct analogix_dp_plat_data plat_data;
>  };
>  
> -static int exynos_dp_crtc_clock_enable(struct analogix_dp_plat_data *plat_data,
> -				bool enable)
> -{
> -	struct exynos_dp_device *dp = to_dp(plat_data);
> -	struct drm_encoder *encoder = &dp->encoder;
> -
> -	if (!encoder->crtc)
> -		return -EPERM;
> -
> -	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable);
> -
> -	return 0;
> -}
> -
> -static int exynos_dp_poweron(struct analogix_dp_plat_data *plat_data)
> -{
> -	return exynos_dp_crtc_clock_enable(plat_data, true);
> -}
> -
> -static int exynos_dp_poweroff(struct analogix_dp_plat_data *plat_data)
> -{
> -	return exynos_dp_crtc_clock_enable(plat_data, false);
> -}
> -
>  static void exynos_dp_mode_set(struct drm_encoder *encoder,
>  			       struct drm_display_mode *mode,
>  			       struct drm_display_mode *adjusted_mode)
>  {
>  }
>  
> -static void exynos_dp_nop(struct drm_encoder *encoder)
> +static void exynos_dp_enable(struct drm_encoder *encoder)
> +{
> +	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), true);
> +}
> +
> +static void exynos_dp_disable(struct drm_encoder *encoder)
>  {
> -	/* do nothing */
> +	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), false);
>  }
>  
>  static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
> @@ -84,8 +63,8 @@ static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
>  
>  static const struct drm_encoder_helper_funcs exynos_dp_encoder_helper_funcs = {
>  	.mode_set = exynos_dp_mode_set,
> -	.enable = exynos_dp_nop,
> -	.disable = exynos_dp_nop,
> +	.enable = exynos_dp_enable,
> +	.disable = exynos_dp_disable,
>  };
>  
>  static int exynos_dp_bind(struct device *dev, struct device *master, void *data)
> @@ -170,8 +149,6 @@ static int exynos_dp_probe(struct platform_device *pdev)
>  
>  	/* The remote port can be either a panel or a bridge */
>  	dp->plat_data.dev_type = EXYNOS_DP;
> -	dp->plat_data.power_on = exynos_dp_poweron;
> -	dp->plat_data.power_off = exynos_dp_poweroff;
>  	dp->plat_data.ops = &exynos_dp_ops;
>  
>  	dp->adp = analogix_dp_probe(dev, &dp->plat_data);
> -- 
> 2.43.0
> 
> 
