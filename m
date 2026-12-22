Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22FF606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iV/PtiNt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjHS1JME
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4723810E584;
	Tue, 22 Dec 2026 14:51:54 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 072F510FB2D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:51:42 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMELfDe3484140
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:51:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=4f54Tg8M8EdTUknAnL/K6VLg
 5WoczKywe1E4rtUG5Vw=; b=iV/PtiNtNghCQao7Fc8Mqql2BCLqh7O+ZUdAnV88
 WPMccy/Qixw+/kNqEhg6Pqkqjyo4vQkjCpwyUyo7iHJpnZCK4jZivK3BnKOCHnW6
 CqLLmEMQH/p2Di0KdzTQG2ptIgCtZx3oMQMZq9gdN4WZHaSAdsb9zR/aeqGQvToD
 OV8usGCf7eihLEPKAmJJHWNJ9Y+mn3QLwpxR1R0WtDkZKtAj6wg6ydkv8uiLQc3o
 S5Tg0hzIRRQV7ru7WAdK1NIifxFgLk9+wyXRzH8cQW4Xmak/kp+VpnMQWSjqmXBb
 384jPOBxA+i4MUXQplnzGYNfYUlqICg8pMa8AjbIoArdLQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6kb57-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:51:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9525571f5ccso200461885a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797951101; x=1798555901;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
 b=OjHS1JMEWEFv1Drrn/2PM437qBkJn0o0p8HwT9Btej8LVamHawyooujN45pHJhp2Hz
 qJkgS+BagPbvpqkPEnK/nAJPqyW16b6Hm/rF0SVxq8+S7v8NK40Asc46P83ChHQNxEMx
 tHJSNlResSnR6PK+W808P56RV/yhifov1NFPvz71GL6Aicw8GKqcu7oUdCCPQ3jL9WgV
 EInq/IZZ3wyv2LIICL/b16Uou2adREmDCzt87T3+ovepu2oj6DrjR58sS9vTuksprL0X
 jU1Q4rXN1ZFXe8/6cI5q94ZIwW8/kM/LRSoV7ol3jVP7fCxa5Ez7K9l5wdJ2MXLgo17s
 84XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951101; x=1798555901;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
 b=l9ghQxgTiLEx7MOXr0toFEo6FFzz9cP9Zy3dX8MaZ03Bxq1q/80gi+t3Kchq5Qt2IW
 gLh2uaVIo+eLbPttuWCzeea0rfgK8XWELDJR4OtFsCgwPYXMx2QFruTEBg82IMim80IK
 4l8tryBoWDyd4nhR4wmaMWOuVf7JpOPzcG9qXG3JxXbqxd8jnr4McTUq5Gbu86F9v+72
 r0L8W9cnmMHLZHjwJKkjWvXYXhhezH5+RvBEEvm6r54gOWqe7pl2l0AzQtWI1pU9Ocmx
 idkwr818n6L6YB8cVBrCfXKAtc2nxsNW5O4qz6mOzUAXplPd2FyHX55VhIokRZLMbnTu
 ZcmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH2JbPDpAv0GOqDsZNM5NVZE/5XkOPiqwZPZfs4KGsp9GqQLBsDDKn1IaaEOuJXhl9xAxoMTcSIfkw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkD4IuepNQocAlknC9GYUz3sikLUcaKFkTwc8seMljikiEJvb/
 5pZ7yskd1mNpBdudA0eS0qCi5sSTmBP2A2CAesejy/iUHzJ4hvMh+9EW+7j7Dfmrka95dxwvxB6
 MRxuNjxj7Zy969RrmxXKrLTsNN2CSoaNSzzoUcd3dIiVr4LNEApd6t1sB04Hqmnfdeh6uuZU=
X-Gm-Gg: AZFdTZcBlQk4ZeBTl/ya5h3bDG0R38K4fX1vKloNJkVuwtJLCzWIWdtYj/UGWDAj2tr
 e2oIwE1t2bu0WI9WlZmd4GCM0kzJDIID4aMbQw/o9ts9uL3ftu5GhdgQ9kvsIY1fCuKdksEWa19
 mp3B+A0nvp7tr7/BRIT7gtadaX3H0CvNR2RM9306Q1sZrWFFVPWXtfW00LC8KZMLPxdbzajS9Ea
 16N+ZNe30RMm0kd9jUi6rlvdElR7GBkadkQAb9P3095rv9c4mUupPCxSL8ux87Pbx6gEQuLO+9k
 +PPP9KeLBe925CxD65tRPw+XJ1heibCHoGIW6RENxPND0s5ZGOjHoeG0Kr2zpx5hKVpQzImeslQ
 dIjVOXi8CoKjuEu3AkvUc2tQX/bVwuGn05FRfiQwwO4UNl4PaD0HJHu62/s0jkBvPudL54Jn129
 ZebdzEYx0+BN5OeoX0zdH42i0rOrBkn5RVjqAQITuYDUApz+YPNmqHaLJc1Hm0Gx3jw+S4JrvQ
X-Received: by 2002:a05:620a:a7ce:10b0:93c:7040:bf7b with SMTP id
 af79cd13be357-95627c1ed46mr283485985a.9.1797951101008; 
 Tue, 22 Dec 2026 06:51:41 -0800 (PST)
X-Received: by 2002:a05:620a:a7ce:10b0:93c:7040:bf7b with SMTP id
 af79cd13be357-95627c1ed46mr283480485a.9.1797951100440; 
 Tue, 22 Dec 2026 06:51:40 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e8d66c3sm1992211e87.7.2026.12.22.06.51.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:51:39 -0800 (PST)
Date: Tue, 22 Dec 2026 16:51:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
Message-ID: <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a8e7d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=6H0WHjuAAAAA:8
 a=CevhCPv49VB_4WOXI44A:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX31VGIwoPJTCE
 Ds+j0jzLQ6IoXc4wGeyMW068PsSfTIiEAGdgP5EY8IozDz8E4QfoUHEVJ/+quBJTLN23rQEudMr
 El7qsPDB6fYV0bUd6oHStCK8NGH1RDU=
X-Proofpoint-ORIG-GUID: Be_fM_9Rd8XCCNCTi8ljaDogYMM--ASJ
X-Proofpoint-GUID: Be_fM_9Rd8XCCNCTi8ljaDogYMM--ASJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX2gOXKA0+R/d+
 d8JKEJjfHatdjnfGzsh1M98B19vEr9L9WrhjtIHhEKxRD/1WWvcCe3sSJVIjjXeI+kVicjW31zz
 ZhjETHQiEHrZckaN7K7PyWxpQKhM/Tqe3CJcyPCK+wOH2nds4g/JnedXLYu/MYbsIKQ7V2X2xA+
 6FXCFcRVhLLpX5PTJjq9RGlsxl/9SIPUMuePC83otiZQoprolw0Ovu9Wymym+8WYYZXLgKGCf58
 eHaxuY/BWsUN3zEk+Ybeo/MzgtyLZOUt4uRphfXankRnOcmjmSfoSnMdMxXK2uGQSq4b8JdGDr7
 cCe20n5j52bjnKcEk/8LHfxfC2dq/nf45bR/AvKIhq5GP1ufRroiY38s6smIGMXCvjTrWz3YPu/
 5IzTDeRl4JQxJqURhOvWprn+Q8GHbhFs/ojLy/19BJS1RliSuKO10ZY+ACnIusxfCBzYEKJLf9+
 H9v94Ut30eghA8tkTdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043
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

On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
> and the display panel. It can support lots of functionality for various
> kinds of 'display enhancements' and can be controlled via a one-wire
> protocol (via the 'wakeup' GPIO) and via I2C for different
> functionality.
> 
> The basic version of the driver makes sure the resources are managed and
> the chip gets enabled and disabled properly when the display panel is
> turned on and off, to make sure the IC doesn't use power unnecessarily
> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
> without further configuration.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>  drivers/gpu/drm/bridge/Makefile            |   1 +
>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++++++++++++
>  3 files changed, 236 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
> index 43f4e0cc9bd2..e970614e523f 100644
> --- a/drivers/gpu/drm/bridge/Kconfig
> +++ b/drivers/gpu/drm/bridge/Kconfig
> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>  	  The PS8640 is a high-performance and low-power
>  	  MIPI DSI to eDP converter
>  
> +config DRM_PIXELWORKS_PX8618
> +	tristate "Pixelworks PX8618 DSI bridge"
> +	depends on I2C
> +	depends on OF
> +	select DRM_KMS_HELPER
> +	help
> +	  Pixelworks PX8618 DSI bridge chip driver.
> +
>  config DRM_SAMSUNG_DSIM
>  	tristate "Samsung MIPI DSIM bridge driver"
>  	depends on COMMON_CLK
> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
> index 15cc821d85b7..597c443da235 100644
> --- a/drivers/gpu/drm/bridge/Makefile
> +++ b/drivers/gpu/drm/bridge/Makefile
> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
>  obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
>  obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
>  obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
>  obj-$(CONFIG_DRM_SII902X) += sii902x.o
> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> new file mode 100644
> index 000000000000..eb0ca8941a83
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> @@ -0,0 +1,227 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
> + */
> +
> +#include <linux/cleanup.h>
> +#include <linux/clk.h>
> +#include <linux/delay.h>
> +#include <linux/err.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/i2c.h>
> +#include <linux/iopoll.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <drm/drm_atomic_state_helper.h>
> +#include <drm/drm_bridge.h>
> +
> +struct px8618_bridge {
> +	struct drm_bridge bridge;
> +	struct device *dev;
> +	struct gpio_desc *reset_gpio;
> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
> +	struct gpio_desc *ready_gpio;
> +	struct regulator *vdd;
> +	struct clk *xin_clk;
> +	bool enabled;
> +};
> +
> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
> +{
> +	return container_of(bridge, struct px8618_bridge, bridge);
> +}
> +
> +static int px8618_bridge_attach(struct drm_bridge *bridge,
> +				struct drm_encoder *encoder,
> +				enum drm_bridge_attach_flags flags)
> +{
> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
> +		return -EINVAL;
> +
> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =
> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
> +	if (IS_ERR(next_bridge))
> +		return PTR_ERR(next_bridge);

Should it be using bridge->next_bridge for storing the bridge?

> +
> +	return drm_bridge_attach(encoder, next_bridge, bridge,
> +				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +}
> +
> 

-- 
With best wishes
Dmitry
