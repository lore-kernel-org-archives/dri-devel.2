Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF32606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTk8KLl9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8289210E282;
	Tue, 15 Dec 2026 10:39:25 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 998D410E282
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:39:18 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd8494aa62so5242085e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331157; x=1797935957; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
 b=iTk8KLl92AaseTR2Q4LszqRgupQlZHg8bUMukA//i3mxp8Qly4lKL88XkpVdCQOHpH
 MB7DHz0Ihd+jo+knUDdbJ6TYuW0rT6RsAmpidv01FpItJ4FCsbBw0bU2Lx9C1eva38VE
 ozUpAn+ZrY6tOdh4MWDWKFbl/Epe3YIZbrOwaQkL3lVFi8zd5I+0IjFkBVFbmDATYtay
 9MyRS4mkMAtHv2DU/aHgVdAqHZEKuno93xRRw+CStqM9qtXDEUKSbQe2Dkz3QuE4KzIz
 elTVgNl0XmB9E0Yi2S2yCL2/y8LKA+rha1bYNiCL+cRXoQWUfDWYy1ljpCD2lG09Lhlb
 Eo0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331157; x=1797935957;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
 b=aDlJyZ+XIHN2fgmuwX8GgyeDWDPgmVKfIc1FspuvGYXm/avJSDUnK5CEBTwI5vVh/7
 NhxgJOxkrCje4g1Iy0mmAv8wosGPX6I1O8qIKQogy9HPPlLZvfVoz+w0rsze9lVkscJg
 8xklJhhp+zBw58mzRsaaj1L57W++m8iqLUdEpf1xMPrdTpf+JQV0BL7CVD41bfnTHrFu
 JOJMHKjoueDy2MPMDFGXnqbp5ARw7hsa4+0raAD6QKekIv92yBL5eXrQjkeYx8zhmitv
 pIDdhop1gTKmeZ7lWHFSV6TMG/DkQKOpSptCiCsv1c/E9wvIOGlPl3i/5Ck97Y0+m8mQ
 zwfw==
X-Forwarded-Encrypted: i=1;
 AL+hErGSmcKJoSf7QOzWOdmmgTcIxs8mrIN8PFU03jDBS948lOrfBOoB4Huaf8mO3WSmlRh4f3evLjv+X30=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/EkTpYZy79a/Yosk51UHlOcpuWiboEwIRSrHIxMieQ8Ck96G/j
 0IqJpCDrjXlV0Tkesme6AYnax54M2IpPI3HDAx3GEipSl/MQOYzviaA=
X-Gm-Gg: AZFdTZfFIP6an7GbRo6LuvBb1dNyrT3bxk2uIaMgd/V4B1ekU7301u4Z0WcOLCmpQXi
 UJlh+4ZhbhgSJYHa0YM2gXtL69DrAwBMLNXnex611b6S64chTBGgFcgsz/W/zeNi8W5DhMHYhYy
 +ntqNI4TIN69DmcTw1gfLec68i5nri0aPQshEBDqRZ16noNC01+pn3BGnUXwoBloI7iGCBCKQjj
 avZcwnbdI2wLqkD8R4cCWKBDRWp66my16YmNQwQ8EYj25tf5hpfI1RpA8OOmkSoCvX0GCJCwnEn
 2qtOIrqWTW+MAzxcwb3j03/gpSpZbw7dvvN/roFbzT9fDR1JGD0549XIwBVS8jytk5wu9i89PJ4
 fo2DPnH5iOfkUZoktstKBsVWqTDv2eGCtyf4O4ytBxxCZ7zu1O5ofqzV9FsXCgIdiOmLrLj/agm
 5AJUKKb4QQgT5pjqQ1Qe38PWMewDdjk7fwDblaQ5I/akCDANa82tNltYNnK8XXLtAdwQT84L0gh
 uKfWgBhSY6lgdWYNzv5olnThQp00SCZ7i9kec32iMyzB5fEaF8VP/rOBVrZEtYPUwdN3o++O8Hy
 F8zUtgD7gliex6mgrOPmMZcBl7QFPRaX/NWHj3GWRJUXeqIHtqjGm0boYJ0Z+mHE/YtYMipHGsf
 i4yRuSiWo7e/JvlBd8/Bs6v2XGTeCxMixjjwWAM9l
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id
 5b1f17b1804b1-4bc368d8cd1mr166083515e9.35.1797331156916; 
 Tue, 15 Dec 2026 02:39:16 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it.
 [94.89.17.99]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm72021595e9.7.2026.12.15.02.39.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:39:16 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Laurent.pinchart@ideasonboard.com, airlied@gmail.com, conor+dt@kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 gianfranco.mariotti94@gmail.com, heiko@sntech.de, jernej.skrabec@gmail.com,
 krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
 luca.ceresoli@bootlin.com, lumag@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 neil.armstrong@linaro.org, rfoss@kernel.org, robh@kernel.org,
 simona@ffwll.ch, tzimmermann@suse.de, u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Date: Tue, 15 Dec 2026 11:39:13 +0100
Message-ID: <20261215103913.10914-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
 <20261214183334.133780-3-gianfranco.mariotti94@gmail.com>
 <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

On Tue, Dec 15, 2026 at 02:30:12PM +0800, Chaoyi Chen wrote:
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 1);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +
>
> Wrap this code with if (r628->reset_gpio) {}

Makes sense, that also avoids the 40 ms delay when reset-gpios is not
present.

> > +static void rk628_cru_init(struct rk628 *rk628)
> > +{
> > +	unsigned int val = 0;
> > +	bool mcu_mode;
> > +
> > +	regmap_read(rk628->regmap, GRF_SYSTEM_STATUS0, &val);
> > +	mcu_mode = !(val & I2C_ONLY_FLAG);
>
> The mcu_mode is very likely 0? In this case, no additional read is needed.

True, when driven from Linux over I2C it is always in I2C-only mode, so
I'll drop the GRF_SYSTEM_STATUS0 read and just check rk628->version.

> > +	if (rk628->version != RK628D_VERSION)
> > +		return 0;
> > +
> > +	if (adj->clock <= 0)
> > +		return -EINVAL;
> > +
>
> Do we really need this check? It seems no one does that.

Agreed, mode_valid() already checks the clock range so I'll drop it.

> > +static void rk628_bridge_atomic_disable(struct drm_bridge *bridge,
> > +					struct drm_atomic_commit *state)
> > +{
> > +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> > +
> > +	if (!rk628->powered)
> > +		return;
> > +
> > +	rk628_lvds_disable(rk628);
> > +	regmap_write(rk628->regmap, GRF_SCALER_CON0, SCL_EN(0));
>
> I think it's rk628_post_process_disable()? Add a simple helper inline
> function for it?
>
> > +	regmap_update_bits(rk628->regmap, HDMI_RX_DMI_DISABLE_IF,
> > +			   VID_ENABLE_MASK, VID_ENABLE(0));
>
> And rk628_hdmirx_disable()?

Will add both helpers in v3.

Thanks,
Gianfranco
