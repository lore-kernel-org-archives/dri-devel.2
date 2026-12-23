Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E48F606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MnnKDGIM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C525210E633;
	Wed, 23 Dec 2026 18:54:15 +0000 (UTC)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CEBD10E0C8
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 18:54:09 +0000 (UTC)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8e18ee32ab6so1049625b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 10:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798052049; cv=none;
 d=google.com; s=arc-20260327;
 b=I2uxd/f4zjHDCP6srIX8qJ6xajCd4zMfTuRPRcjBPa+jH5YuK9698tehz056BZ74wk
 0aaAH4y+IPQpeRVI1aY2+mwo9gcjU6IfS9u9Sex6qFfduErB65xwO3ySHVfE0D6Z5UMG
 ZpSUdFMGdB6vEZRgNyEF4f1he7Ca07BTYRL8It9c7FrDYkR8T+Dk13Ov0c992o/XcgVn
 uT+eM66uyhcI7UAGnSEeldubVq5eeaMi3W9tz60YaemyjfDTZsjiz8uW0bHaZG7CtVXU
 iEzR1BPIaAzltuUzB6g3AN5v8GkC4cSQhy6hmECYVo0ljfeZ16MEyd3/PqDrsI/zaZeG
 YA/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
 fh=mjDX3wFpn+hltdh+osF5MK7JM/CjvpIMkOTdAMX6lsU=;
 b=L4aozwlcfXBsCqai5TbfAbos/vaQGRHjVM+DHTMOKcvxJlbiCi8vC0Hkl7I7l6WefS
 f6OrpQTLM5BofvB1VxUbu4RTkvf0WRun1mV+AO2nIsHzD99dSPKefaEC82tnjL1UTTCj
 V5Pp1r4R3LOGPVly1JrzZJhWUfvGTJ6X+XHBudrRvMOFOrn/zYX8YcgWZvRBjxJPHrx+
 lRSw1EjL4n0E2+oMbTBnP2kARy4fQ0ZDQgw783KL0fZWu7X9ryUOXWzABNA7kchAdAwF
 lBP9lXAcDF0iWDKq8C/lwe6SkoZGOvGTA3QFfN9+z6kfdX5eX3EoFFS6wMPHEI/cu0NS
 a2hw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798052049; x=1798656849; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
 b=MnnKDGIMFioeYZhrkLChNVMdxl0nA9T4eEaMoD2MtiIYyxjTU92on9JeYQRt60Cwim
 2hMRr6X6MPFH0bMs8B1cddIiuxaUbV3tZ+HJ9MobL1NjxzfqNmLayTG/MXFXRb8+/N6d
 emPjw9Dpcy/ypoQm8BA68yiQP6GNhO0QevK3eqdb3mlV2ozV/2RztNw0PI0j73Qygf0F
 bUjoRsQ5RANEa3o9LKB6wSF/bQSRXyWs0s5hJj1srkIxBGN0NrW8ymRipByVGukp/yzi
 qX8xPjyp4hRqErOcfUsrBapWcspNFT/Vc1es8QTM2DsfzQ7jsx6ro/c/5ZNJSHYpo3VM
 90Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798052049; x=1798656849;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
 b=SGX/W/mu8R+KeRPEeE7SZ/sa5DdePZ8hSlrpBGtYjEzDA1zf/jPmQDBVODmABfLbPr
 g32xqLtrc9byBv62rh2GX3ut929FHtAA1bOt/AriaJOyRLxmtAVeEhGzQsHwpM0ZXkdM
 U82pQ98tM6xnytJmM+ErKMfE4BET+iIp9pyQDnP+qlXEbZmhIsYC4e+y13RTdAaJ04Cx
 6tmbBGXQgfVA25TmaMwD72KAkrPVzGwvSahJuXdLUq9ajJks3hw5S/6evc451VRYN8aT
 H0OICHIqUEfS8W4EVclS/Ni8ITJECDpyKBYZWQZ/XMh5D/lyg3BhCsCyifgFbrfWfgW5
 8L0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGnuLhOJsvJNkdExcbjEmMcMYyD4QoVLs+romoPFGpyseUjrH1m/NEV16dcytYua1n0ha89ygQ7aAI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHT3JmpTO64TLsYc43q6yU98YluklO5ZrfkUeFbqcjoIFcFYSd9
 pSykO6MgR4/hjeqsaXGGrbjF3bI2FZr4Cb0NRTkEB9Ocz0g9+Apsxe1VCmE9a91YNZWs+eyGiYA
 UOwFTJZ5dzzc27JqW6dMFxwzM264wqsU=
X-Gm-Gg: AZFdTZcyZfvFNpDdC/7gyik7Q1HVE60lW3FsZy+y9IdpeAgtTVbHg6c5O38jAvhqj7Z
 ORL1TC9z5bugRVRsZVjjT4DOS1KIdV4jcCI0y1RRcgtYHPJqxAHF+sexgmvJhMt91UVQp7Hg4M+
 7YhHuPqb/1XgGeTIHuQhtLgaYmpBjNrGvx8VU5UoDNpglS0JkC5BlJrpeVeg5id7v/s9C3Xv1/0
 FTqTVQwiCMXurmhMyK08ZICfwz5PT/RdL0oW+i23TmU3xoycPPBC0u9U4cG3YWNztqvXg0imoO9
 IuzVx5Yq7Yu6hZZHVXdW21YwjNFvZVn4X8xWMIpXaIJ5V0iJ4tJT2Ykp/RFe55/ecNf5XFGWbGs
 dpuzznBygx4OPswmO6/jbCOMFPBTQ7autR/hgDaxi2U59MqMFbZuHRW+82ThcmNje06w5unc5xM
 Bn2pDD5OY/NXRcq6PV9u9DvnJxmXeH2D0AztUIj+1h4ojtPRbIvZ4lWrKXlt02kpBRhearca1oc
 ZUQuCD7XfjiqlDHrfoqI3k/9WFYGqh3/JUx8g==
X-Received: by 2002:aa7:8885:0:b0:8f2:453b:5b72 with SMTP id
 d2e1a72fcca58-8f274e05239mr5344379b3a.42.1798052048960; Wed, 23 Dec 2026
 10:54:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-2-a00c3e230898@gmail.com>
 <2ipmidVaTPeMzhICxvxcVA@collabora.com>
In-Reply-To: <2ipmidVaTPeMzhICxvxcVA@collabora.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 23 Dec 2026 19:53:57 +0100
X-Gm-Features: Aa3M54q_XuJwDN9LGGD8iWOTrSMt2qvzaxxypLBkb8icvqZRvIDzRQbGm0ek1R4
Message-ID: <CAPSPb=sj1Eyhr-eXvbiHNaGLvqfN4SsYHas6isQ_uM9TL9nELA@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] drm/bridge: synopsys: dw-hdmi-qp: Attach the next
 bridge in the chain
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

On Wed, 23 Dec 2026 at 18:26, Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Tuesday, 1 December 2026 17:34:42 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Implement the drm_bridge_funcs attach function so dw-hdmi-qp will attach
> > to the next bridge in the chain. This will allow the properties on the
> > next bridge be used. In the case of hdmi-connector this will make
> > properties like ddc-i2c-bus and hpd-gpios can override the on-chip
> > functions in dw-hdmi-qp.
> >
> > Select DRM_DISPLAY_CONNECTOR to ensure the functionality is present.
> >
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/Kconfig      |  1 +
> >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 30 ++++++++++++++++++++++++++++
> >  2 files changed, 31 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/bridge/synopsys/Kconfig b/drivers/gpu/drm/bridge/synopsys/Kconfig
> > index a46df7583bcf9..16360325c50fb 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/Kconfig
> > +++ b/drivers/gpu/drm/bridge/synopsys/Kconfig
> > @@ -55,6 +55,7 @@ config DRM_DW_HDMI_CEC
> >
> >  config DRM_DW_HDMI_QP
> >       tristate
> > +     select DRM_DISPLAY_CONNECTOR
> >       select DRM_DISPLAY_HDMI_HELPER
> >       select DRM_DISPLAY_HDMI_STATE_HELPER
> >       select DRM_DISPLAY_HELPER
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > index eed249aca1e23..200229e5d9afc 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > @@ -16,6 +16,7 @@
> >  #include <linux/module.h>
> >  #include <linux/mutex.h>
> >  #include <linux/of.h>
> > +#include <linux/of_graph.h>
> >
> >  #include <drm/bridge/dw_hdmi_qp.h>
> >  #include <drm/display/drm_hdmi_helper.h>
> > @@ -39,6 +40,9 @@
> >  #define DDC_CI_ADDR          0x37
> >  #define DDC_SEGMENT_ADDR     0x30
> >
> > +/* OF graph port carrying the output towards the HDMI connector */
> > +#define DW_HDMI_QP_OUTPUT_PORT       1
> > +
> >  struct dw_hdmi_qp_i2c {
> >       struct i2c_adapter      adap;
> >
> > @@ -1024,7 +1028,33 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> >               hdmi->phy.ops->disable_hpd(hdmi, hdmi->phy.data);
> >  }
> >
> > +static int dw_hdmi_qp_bridge_attach(struct drm_bridge *bridge,
> > +                                 struct drm_encoder *encoder,
> > +                                 enum drm_bridge_attach_flags flags)
> > +{
> > +     struct dw_hdmi_qp *hdmi = bridge->driver_private;
> > +     struct device_node *remote __free(device_node) =
> > +             of_graph_get_remote_node(hdmi->dev->of_node,
> > +                                      DW_HDMI_QP_OUTPUT_PORT, -1);
> > +
> > +     /*
> > +      * The HDMI connector node is optional. When present, chain its bridge
>
> Is it? rockchip,rk3588-dw-hdmi-qp.yaml, ports property. required.

No, you are right.

> Besides, wouldn't you want to act on the DRM_BRIDGE_ATTACH_NO_CONNECTOR flag?
>
> What's the actual thing you're trying to solve here? It seems to involve hpd
> and ddc properties on the connector rather than the dw_hdmi_qp bridge, but I'd
> like to know why they're there.

The goal was to override the internal DDC and swap it out with a gpio
i2c because
the internal ddc didn't work properly, and this patch was the only way I managed
to do this. Without this patch the ddc property on the hdmi connector
was ignored.

Note; by fiddling the pinctrl for ddc scl it was possible to make the
internal ddc on
H96 [1]. So if you don't see the value in this patch please don't
spend any time on it.

But I think I would be nice to override the internal ddc by specifiy
another i2c in the
hdmi connector properties. But this approach might be wrong. I am not
very familiar
with the drm subsystem.

[1]: https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html

best regards,
Joachim Eastwood



> > +      * so that properties such as ddc-i2c-bus, hpd-gpios and supplies are
> > +      * honoured by the DRM bridge connector.
> > +      */
> > +     if (!remote)
> > +             return 0;
> > +
> > +     struct drm_bridge *next_bridge __free(drm_bridge_put) =
> > +             of_drm_find_and_get_bridge(remote);
> > +     if (!next_bridge)
> > +             return -EPROBE_DEFER;
> > +
> > +     return drm_bridge_attach(encoder, next_bridge, bridge, flags);
> > +}
> > +
> >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> > +     .attach = dw_hdmi_qp_bridge_attach,
> >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> >       .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> >
> >
>
>
>
>
