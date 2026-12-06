Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C8B606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykekj8OP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F50A10E03A;
	Sun,  6 Dec 2026 10:37:10 +0000 (UTC)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8577810E03A
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:37:04 +0000 (UTC)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8b67f25e6e1so1147010b3a.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796553424; x=1797158224; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SN0oZ3CBr+N0AbH5aD/a9lkS63+bHkjyVL0wkvm5lPQ=;
 b=ykekj8OPlPK8YOR/nPY85Cw05PaqE4TbQiMd2HxF3cWGjglpdDf4/IUIWyAqAALGCa
 RBUsttY2dJzk274TwKZKUKLx+m0RMIsqVBPGKEhOBFhz25EV5H8axI0lgDUWOHB5Kdz3
 P4xQ+UmMqezcOXcYOjqJayd5KbmZZpq7f0y0OxNpnJwhcSdP6Wuh7qoN7mhQ0lMckZTl
 I2NJzCV2VUYCYFvXI4/YyIFFfYhYXPwsQNhaILrPRDeMNpQDvQgEK7e5RcBbbBxP5XpO
 LWPgL908CSnNCcR61u1rYhnseMzzgRFLcppCq/aaZPkgm3Vu6IOY3ioOs7Zlf1Zi61M6
 gl3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796553424; x=1797158224;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SN0oZ3CBr+N0AbH5aD/a9lkS63+bHkjyVL0wkvm5lPQ=;
 b=XPLT+KVK7KLLQHtyOH2voguK8YDyRYvC55GytTFHKICsztvF61k2/gRsLI0LnVBe2Y
 jLBniI48TBaikzy8+imCDO8u34QRDrzDzOKsnGMNRgb4Uj9OGLv4iN+mRp3DhQ0CqHbO
 jQeFBSk6N+Y/ch2tS2SuSQrXk+2d7fprpVGk5GXFXiIkaJuplGsbMW0KPevdfkpgZDwi
 ZS2UIw6HKt+Qs6lJqxdgApi0qzZz9OlICFszGzdhBtF71djVB2om5O/fK41zFEaG+H1q
 6o+k0K4fAfEAQM+tIPhA07q1PU4VqssTulFDlwCw0q85I9UheFDUn7Dq4ENG3dwxJddp
 mBZw==
X-Forwarded-Encrypted: i=1;
 AL+hErHzEzPFE4Y5mALVkYQhIzpdAR9LVp6vPuEIL92ulcHnt0jAQA9S3X9XhicdbTLHj7S6byc3yxwf2ME=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEF4Pz5H6nmD4zoctzHGz6TEXqyEImkuw/1zqwdEqGfj0hDYrBi
 6b4QOO2ulMlqE1Cksa9ENJP+G0AsSa/jBBjiqhXsAwIrP7ww9Vnzd1C2
X-Gm-Gg: AZFdTZeiHZ6/SXtaNFxl7vtELMkG5ZNbhdBGnX/Q+J/uYZlFTB2EhFEnOmtnYEYeeu9
 N6g3IQqxoo3Tc2UPoAf1xlyD0/jfAoCm2IVl611FP6qOrPa9SS1hUJW/kOJUrWZ1J+/Q2fqEfkc
 EL7fNIGy89BAJPo21uGSXJ8K0Ib9GZL8dBxzXDKQGIZou0IJagK9kzB+frfEgY5OytrJ8bOrrbl
 fhsOKc4TJgUZwi9PIzaFLz6/Gzel5tUnqUTmKLcPoUxol3Jcrlr610j6mY0zkTS/jG77XLGXJqd
 E4arA2wNNU9Qtqn9HStNFzD1/p7vBRxQsEBjEe/BhHPmIzOYCnt2Zh0yrF5nQ001L302fXq0q/Y
 xIbppp0c/uAUHKL9H9St4a7FSg9CKlhyBWO4qSh6KwB9agLMzaNMUn4mrWRaBWk1kA3QNn2WPLC
 31Peapgb+QXGoxdEBJSAhrCqhMKiMBhoHZczMbf8k1cfSpRrrsQaeD5yCO0ey2MuZ6xZ3XC5VXK
 PJv5Aw1CAUmWTqi5LL03P4yO3hSvxfym6VR6FnHtusosqYjNX3Zgm2RDR4iYZJ0lL7MtihE9pDE
 RDsajXlx8eefjGUY1R3B4c0YmCiiByi9NMnwlx6a8cKC
X-Received: by 2002:a17:90a:e7d0:b0:3aa:548f:eb77 with SMTP id
 98e67ed59e1d1-3b5e06a674bmr6826723a91.56.1796553423888; 
 Sun, 06 Dec 2026 02:37:03 -0800 (PST)
Received: from [192.168.1.100] ([161.81.242.236])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d47c4fsm18176802a91.8.2026.12.06.02.36.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 06 Dec 2026 02:37:03 -0800 (PST)
Message-ID: <d647f921-dc9e-485a-bcee-bde0fd2fa72c@gmail.com>
Date: Sun, 6 Dec 2026 18:36:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/panel: summit: Reject out-of-range max brightness
 values
To: Janne Grunau <j@jannau.net>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: Thorsten Blum <blum@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <lumag@kernel.org>, Neal Gompa <neal@gompa.dev>,
 dri-devel@lists.freedesktop.org, asahi@lists.linux.dev
References: <20261127131258.682952-2-blum@kernel.org>
 <7fb2fe74-bcc7-45f6-9457-bf440b91ad19@linaro.org>
 <20261203105433.GA6047@robin.jannau.net>
Content-Language: en-US
From: Nick Chan <towinchenmi@gmail.com>
In-Reply-To: <20261203105433.GA6047@robin.jannau.net>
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Janne Grunau 於 2026/12/3 下午6:54 寫道:
> On Thu, Dec 03, 2026 at 11:31:54AM +0100, Neil Armstrong wrote:
>> On 11/27/26 14:12, Thorsten Blum wrote:
>>> device_property_read_u32() reads the "max-brightness" property directly
>>> into the signed int max_brightness field. Therefore, values above
>>> INT_MAX are interpreted as negative.
>>>
>>> Read the property into a temporary u32 and validate it before assigning
>>> it to the signed max_brightness field.
>>>
>>> Values above INT_MAX now cause probe to fail with -EINVAL instead of
>>> registering a backlight with a negative maximum brightness.
>>>
>>> Fixes: 40115947b59f ("drm: panel: Add a panel driver for the Summit display")
>>> Signed-off-by: Thorsten Blum <blum@kernel.org>
>>> ---
>>> Found by code inspection and compile-tested only.
>>>
>>>   drivers/gpu/drm/panel/panel-summit.c | 9 ++++++++-
>>>   1 file changed, 8 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/drivers/gpu/drm/panel/panel-summit.c b/drivers/gpu/drm/panel/panel-summit.c
>>> index 84435be52424..2d6fb9e08ddb 100644
>>> --- a/drivers/gpu/drm/panel/panel-summit.c
>>> +++ b/drivers/gpu/drm/panel/panel-summit.c
>>> @@ -1,6 +1,7 @@
>>>   // SPDX-License-Identifier: GPL-2.0-only
>>>   
>>>   #include <linux/backlight.h>
>>> +#include <linux/limits.h>
>>>   #include <linux/property.h>
>>>   #include <drm/drm_device.h>
>>>   #include <drm/drm_mipi_dsi.h>
>>> @@ -67,6 +68,7 @@ static int summit_probe(struct mipi_dsi_device *dsi)
>>>   	struct backlight_properties props = { 0 };
>>>   	struct device *dev = &dsi->dev;
>>>   	struct summit_data *s_data;
>>> +	u32 max_brightness;
>>>   	int ret;
>>>   
>>>   	s_data = devm_drm_panel_alloc(dev, struct summit_data, panel,
>>> @@ -78,9 +80,14 @@ static int summit_probe(struct mipi_dsi_device *dsi)
>>>   	mipi_dsi_set_drvdata(dsi, s_data);
>>>   	s_data->dsi = dsi;
>>>   
>>> -	ret = device_property_read_u32(dev, "max-brightness", &props.max_brightness);
>>> +	ret = device_property_read_u32(dev, "max-brightness", &max_brightness);
>>>   	if (ret)
>>>   		return ret;
>>> +
>>> +	if (max_brightness > INT_MAX)
>>> +		return dev_err_probe(dev, -EINVAL, "Invalid maximum brightness: %u\n",
>>> +				     max_brightness);
>>> +	props.max_brightness = max_brightness;
>>>   	props.type = BACKLIGHT_RAW;
>>>   
>>>   	s_data->bl = devm_backlight_device_register(dev, dev_name(dev),
>> It's pity the property bindings doesn't provide a maximum value...
> The only two users have a "max-brightness" of 255. It's extremely
> unlikely that there will be additional devices with this panel.
> So we could add this to the dt-bindings an use the much narrower bound
> in the driver.

The "max-brightness" for this property is unlikely to exceed 2047. A brightness of 2047
is seen on summit panels of some iPhone displays.

I expect AI-assisted patches for such hardware to start flowing in, given the general
activity and other patches already on the list

Best Regards,
Nick Chan

>
> Janne
