Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C64A606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDqVbyIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8oGhazI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F222810E528;
	Tue, 22 Dec 2026 15:12:21 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EFEA10E528
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:12:10 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMELQjN3716568
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:12:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yx7QZmM6s9uYGQArXY8HlTAertHgsbjuvrQFJbrgeE4=; b=lDqVbyInKJG+evg6
 Pmi76eLpECR6r6PWhh3+KH6v6bZLdSKdUkueqtjd4qVC+SE3FMJGdt3xtdG7LlPj
 QNs7TBId5xCaCBSSdyc9GAQEj+LfPNoojsicZXDsze223fRd8YY4ZyBBVjUGrCVD
 OQdhc144YFJh5brUOumeZ7+WBnfsL7dmIWhzcVUXuADI1Ogg8BsE4nPnUPqKKueu
 5+LmTYi/6P5fcnEJp2mk787kqHz6u4dDGuXNTxFYhm+zms4xvGPBRluo0uRKtqDG
 uF9qXB2xJbTQDkML9nIqOW4WFIvZY9K9HjSKbCbE967fVFxNH4dVSWAFXghB9Z5o
 hPduxQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj29a5jr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:12:09 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7db196d1845so620322137.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 07:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797952329; x=1798557129;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yx7QZmM6s9uYGQArXY8HlTAertHgsbjuvrQFJbrgeE4=;
 b=T8oGhazIDG4NEe7ZdOSNuP8gVUaVNXrlAsrZdXuhR/3LIL0yWAiUbv5DEYPUZbpZg1
 0/KuMXDIayqlVAW+BU9JZSKfApY2E5nuFeXQLMtrjPhQvh4/pCXq6WWsZf6GPFiXxKTg
 L+A2JYOb/4+/6CkdsE3lNL2RGheuVzCkMIprbHijgDYVu3x/vy7IxBYbuiJbINaVmU2Z
 kZdCrXL9PVzFSYLzkA+CMTrqa7C+Uzt0LE66k3zDvrKm5cUz/vebXWGF+y4LgkdRVp1d
 2sy8GOBVbMCHliTriAZxheeXCXoALnlkfNvimVm2e08lIUDf++cR6Hm44Dy6I/YerRUa
 lOyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797952329; x=1798557129;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yx7QZmM6s9uYGQArXY8HlTAertHgsbjuvrQFJbrgeE4=;
 b=pgIIHLuFCKBi4MaDs6rnvLk51D4oiL0TOncVG7OA8xH4TcfPPn8tAWDENBxPazzhbD
 oQtOXN5YsQ5g1npcPvcGfi9SRSXEEgqNkNs0f7R3+9kPdSs3SU8dMSaFhOzaLJ2v/9fx
 YPWQn6hbZPbUT2+VxOcwvo9QfplyAClA2yxN68aQrOmSMAIpIEpR46R4XnGREa2IWT3z
 PIj8PEUiQh90rgN2ozHlOUi9CLObtpWeC4X0vq/nHNdKyraegOc2mCgGvNjkY32gS1EZ
 YSjQ0BX830nDNKQHpcFX2DOxzTxfO/UOZbLLpZE7bKeBCS+5BY/ixxydgseTyjZoVTLj
 4rrg==
X-Forwarded-Encrypted: i=1;
 AL+hErFFGTt3ZmGXxIgsnJVWPADmqkcfGAgiHcLCaaIDlgLjOiHSBKlfYRbIfxjeTmrxWk9j01MquGYiKes=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGs1P7x6VcEd0tyVChIBsFa9u2+xnlJJM8W5AsiCtMuPBJenxz3
 e0HJ50lDXAY0q3dSfDheMkT7xviW3vQrt+QlWm+e7MLpRn5H7bgfg4CK0r4Xrd7YuABSktcl8Ok
 sptzPduJYfNU4lZDUqsODY4dnVFeALCQjLW7gKy83Sr1zOxrYRPzM02lr1jB1FEp1RpqAXh0=
X-Gm-Gg: AZFdTZeqRYvi8wWhoFHDp24ZNjGTQpTHHcf6OG1GH3PDd9SemiCcnaLQUFdww7KUD4p
 3+lxX/64SulMX4NeW9th/TL8rMLHVYRaNRXliOJm3z5v2I7xNtiQv5nbQwsjIuOkDfR04P+Lczf
 rHKpwItnVubJwMlCMFXFnHuxxWdQxYAPCNup8DqvcPRdxT/gas6IQ2T/2nyAsrkik5ppWYky93D
 YJgPz22wU9YwsqOcK6vFcG82CGPAJxcTT3iLgblS92BgeHt3OTJVl/SxAX5v8sSelfLs6KEtFtO
 IsceTsXAGLynxwZNJW6f61xYcI5eJyvlQXmyOCsP79+FytCXt9zeMrqwIdR5BVshGoZi2ENKqia
 iv6eAgam8XqR2bhpaxtNfLwz8S+aJcG9oXNVzZV3Slg4EusGZwmLLfJt3v9fZ9FnC1184O2Fd3v
 JqYV2nK466bffwk0fDIRKe/4zlIpYrPpajOwbf9IpAD6EOwnep8x+VqPRKn/FQQK5KkgY4pClj
X-Received: by 2002:a05:6102:5128:b0:7a1:f951:664f with SMTP id
 ada2fe7eead31-7ddc00a2151mr909562137.22.1797952328735; 
 Tue, 22 Dec 2026 07:12:08 -0800 (PST)
X-Received: by 2002:a05:6102:5128:b0:7a1:f951:664f with SMTP id
 ada2fe7eead31-7ddc00a2151mr909492137.22.1797952328018; 
 Tue, 22 Dec 2026 07:12:08 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57ea0825csm1982958e87.49.2026.12.22.07.12.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 07:12:06 -0800 (PST)
Date: Tue, 22 Dec 2026 17:12:05 +0200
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
Message-ID: <pok3spiklgcyp6j7wrenzhzelnnujmtlthmt3pb25hkr2h7kv3@7eabs3mb427q>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
 <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
 <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX7lAHNF+vrWBQ
 J4GNaI5SPAeBGeYYx4iPDQq0WqYJs+TDok5yxbvc0HGoX+qvLHyG+Imu1+X/vuHGymIbEu+HX12
 sPJ3WZJCrUXnoh6HH22XhUQoudBIDxw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX3jKvAkv0olbR
 iI+wmwdj/fPi4mWXFwnPn73gdl4+s8/TzKMD79pYPXiW0ljExRBLcUHo+gaKPpOC+wAMRILRWeq
 vckOGPYOCPlrdUSh00snr9K9XZT6osxs0Itmky8s7JSrB+4lpMW//660lHV9SNWIpr53hUuN494
 l0lmI7bXe878KXrgjsBGnM1JRlnYe9f+jUpGmLSoqE0GH6HWKnXFFKt5ZNYO+uZ9REHk5V/uzMm
 0YqD1rHMHkMh4af4Rhvy0IvC6QOEJNkygeN7XyEFhQavvMmm0DYODWOHfz1z/OSIW23XJ3dlsZd
 FOzOPs+k2iFtME50enBcjUb/qZDL2ZaLrOT7lTJ/59bt5kXt3jIElotGVLRQBqSMLrz8gxcQBcf
 wZCZSqPZhi23MhzYmovPbleknUIRJ0GfU0zb4FQaSzCOlRNKMyT/v9h3tiicQoS9OOD+N7fkyzt
 XKYv/oExVcV5p82WNZg==
X-Proofpoint-ORIG-GUID: ZdC_eQHnVDIL6MC-FbdkSUiK6-16MPpE
X-Proofpoint-GUID: ZdC_eQHnVDIL6MC-FbdkSUiK6-16MPpE
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a9349 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=6H0WHjuAAAAA:8
 a=nAL5nGvXzbGclLtuRvoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044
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

On Tue, Dec 22, 2026 at 04:03:36PM +0100, Luca Weiss wrote:
> On Tue Dec 22, 2026 at 3:51 PM CET, Dmitry Baryshkov wrote:
> > On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
> >> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
> >> and the display panel. It can support lots of functionality for various
> >> kinds of 'display enhancements' and can be controlled via a one-wire
> >> protocol (via the 'wakeup' GPIO) and via I2C for different
> >> functionality.
> >> 
> >> The basic version of the driver makes sure the resources are managed and
> >> the chip gets enabled and disabled properly when the display panel is
> >> turned on and off, to make sure the IC doesn't use power unnecessarily
> >> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
> >> without further configuration.
> >> 
> >> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> >> ---
> >>  drivers/gpu/drm/bridge/Kconfig             |   8 +
> >>  drivers/gpu/drm/bridge/Makefile            |   1 +
> >>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++++++++++++
> >>  3 files changed, 236 insertions(+)
> >> 
> >> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
> >> index 43f4e0cc9bd2..e970614e523f 100644
> >> --- a/drivers/gpu/drm/bridge/Kconfig
> >> +++ b/drivers/gpu/drm/bridge/Kconfig
> >> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
> >>  	  The PS8640 is a high-performance and low-power
> >>  	  MIPI DSI to eDP converter
> >>  
> >> +config DRM_PIXELWORKS_PX8618
> >> +	tristate "Pixelworks PX8618 DSI bridge"
> >> +	depends on I2C
> >> +	depends on OF
> >> +	select DRM_KMS_HELPER
> >> +	help
> >> +	  Pixelworks PX8618 DSI bridge chip driver.
> >> +
> >>  config DRM_SAMSUNG_DSIM
> >>  	tristate "Samsung MIPI DSIM bridge driver"
> >>  	depends on COMMON_CLK
> >> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
> >> index 15cc821d85b7..597c443da235 100644
> >> --- a/drivers/gpu/drm/bridge/Makefile
> >> +++ b/drivers/gpu/drm/bridge/Makefile
> >> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
> >>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
> >>  obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
> >>  obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
> >> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
> >>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
> >>  obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
> >>  obj-$(CONFIG_DRM_SII902X) += sii902x.o
> >> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> >> new file mode 100644
> >> index 000000000000..eb0ca8941a83
> >> --- /dev/null
> >> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> >> @@ -0,0 +1,227 @@
> >> +// SPDX-License-Identifier: GPL-2.0
> >> +/*
> >> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
> >> + */
> >> +
> >> +#include <linux/cleanup.h>
> >> +#include <linux/clk.h>
> >> +#include <linux/delay.h>
> >> +#include <linux/err.h>
> >> +#include <linux/gpio/consumer.h>
> >> +#include <linux/i2c.h>
> >> +#include <linux/iopoll.h>
> >> +#include <linux/module.h>
> >> +#include <linux/of.h>
> >> +#include <linux/regulator/consumer.h>
> >> +
> >> +#include <drm/drm_atomic_state_helper.h>
> >> +#include <drm/drm_bridge.h>
> >> +
> >> +struct px8618_bridge {
> >> +	struct drm_bridge bridge;
> >> +	struct device *dev;
> >> +	struct gpio_desc *reset_gpio;
> >> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
> >> +	struct gpio_desc *ready_gpio;
> >> +	struct regulator *vdd;
> >> +	struct clk *xin_clk;
> >> +	bool enabled;
> >> +};
> >> +
> >> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
> >> +{
> >> +	return container_of(bridge, struct px8618_bridge, bridge);
> >> +}
> >> +
> >> +static int px8618_bridge_attach(struct drm_bridge *bridge,
> >> +				struct drm_encoder *encoder,
> >> +				enum drm_bridge_attach_flags flags)
> >> +{
> >> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
> >> +		return -EINVAL;
> >> +
> >> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =
> >> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
> >> +	if (IS_ERR(next_bridge))
> >> +		return PTR_ERR(next_bridge);
> >
> > Should it be using bridge->next_bridge for storing the bridge?
> 
> I'm really not sure what would be better.
> This at least doesn't seem to be a requirement from the DRM core since
> this works totally fine.
> 
> I also used this initially, but my clanker said the following:
> 
> > There is one refcounting subtlety to watch with storing the result in
> > px->bridge.next_bridge inside .attach(): drm_bridge only calls
> > drm_bridge_put(bridge->next_bridge) once in __drm_bridge_free() when
> > px->bridge itself is destroyed, whereas drm_bridge_attach() already
> > takes its own reference on the downstream bridge while attached. If
> > .attach() runs more than once during the lifetime of px->bridge—for
> > instance, if a later MDSS component returns -EPROBE_DEFER during bind
> > and unwinds the encoder chain, or across component
> > unbind/rebind—assigning px->bridge.next_bridge again overwrites the
> > previous pointer and leaks that reference.

That was my second question, why can't it be resolved in probe()? I
think current code would leak references to the next bridge.

> > 
> > Because px8618 does not use next_bridge outside
> > px8618_bridge_attach(), keeping it as a local pointer with
> > __free(drm_bridge_put) (which ignores ERR_PTR values in
> > drm_bridge_put()) avoids any leak on re-attach, matching the upstream
> > nwl-dsi conversion:
> 
> Regards
> Luca

-- 
With best wishes
Dmitry
