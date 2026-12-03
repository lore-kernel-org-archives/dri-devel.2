Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2044460A3807
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cNeoQ0UJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B399112B56;
	Thu,  3 Dec 2026 19:37:00 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A2E6112B4E
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:36:52 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so820255e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326611; x=1796931411; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
 b=cNeoQ0UJ/ESq8WbCZFD+J1FhvNzZnmCR3yhmxhlibvSFFpRYMvRQqXhHVEj6/e3pUQ
 OTgMXo/6GzWndeZGsQltPAFadDW1vsB/UyT6QQIVxTFsWjOHiuL2nRqFQQOHH6zf0cZp
 jhLjvTUpBd0p+jOroC1TKxt96YWBk9tS5bk9fGdcU9TLgV9AT4dn/uF5VMH0fyOFHUCK
 AS47yJNgL283CWlQxZzL1i+QlzJYArY5VG/WaYUyFPKfsleujRN6furvWfStBfM5pLUX
 T4niWstM3I39+/B86UBLpGu4tfHrATzZMUWgKC9xktjO7189Cj6uMDANwMN6nxSlb5VK
 NC4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326611; x=1796931411;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
 b=rGsZtt60tGFcH591yhFhBxJzD/yyVjSdvbXcFiGJyO4lOsOHqya7jGi5V39/zjRcs7
 eLPU6KFxJpKi7QPIXdy3cVB79KlEGtOEA7IR0hjHlQ6s/+4eiEhtn7jVl6ZDyxchS/vt
 v3V498uxfnH8WDZcutj280umhwlXWmKaTnpVPQAEl1rvHQWp9YhvfHZ2sTYLBQSHT83t
 kuUyoU2eyG6mixBr+3hJzRxyuclMTAvB5LfNzizyA8I7bSLOElRXUwJBtJHGm6dkJ392
 mnXBmDxnLrOC0X2iyosR4W1k7qrB9fea8Ra8ynT0/HcIN/g8RhUDFoiSLMF13yjhY0sq
 PyOw==
X-Gm-Message-State: APuU4Z9akIaWc+asjr5/cyxju841yS5vUNMWtQNn3Jxr6rXLD+0UwW1W
 zyyJaJIGV9ljieUlynBvNI90MUCKL8EqJUZYlDBQHJWLEZiCPoNbjwv5Y1aP1+9aygk=
X-Gm-Gg: AZFdTZeVCGj8E8H34vUqmy8mnjUoaH9kBOCCVxBMZG2asbCiTibp+j4lOE2qrvuHH+y
 b3/Cye3iwiirDbmDwB4fggLCgoRONzeFjXOucoYCLBnNGBccuyExKEViYAuhm4cQ3xiW+TqH60/
 IKIFtbAN+IydtQJOPPQ0027Zmv05krCvoxbz9c7ABlvY2qcg6I5i3NMg6b7uJwPbr8zqrckyb61
 XdChhPwH+ET6KIZwRWczes7gk1JjAoj8DlGs4XqerM3AmznEaGnftOc61QPgmATgXWIDr6YqIHg
 3cjJf2AmZFCqE53MOCu+AW7/DHH4sMCDed2mxVt1MO1hqwrm+NA/MS+tA/HzDOx7NIkP3EIfLPb
 r21VIXUa42rS+rA0TjZ3KORks8JV1DLHeypAc5BNe9FMXMoRNTKwReQd/AX1+zxdypj/+o64hkN
 x+kIUEZlWZQ+YrGsgzfyVmqxO3rJI4tPef+K2mvh9fByrZclqT+FNO8jU92UGvqMW8V2K90hMCb
 mFMBISDJ7vqvRKuENFmnkATGqMOPnY95ffsTf0hPU1G7ElauTBowXkmKEsMl6A2OpTzu6hkYhIs
 LVCG6dVK3JjoNSU17TV5FrB05NwcBN+G3nBBabLKZoPnroh3WQ==
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id
 5b1f17b1804b1-4bb887c9fbamr919847495e9.3.1796326610851; 
 Thu, 03 Dec 2026 11:36:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:36:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261123-vantage-panel-v4-0-e9c2f15b318d@yahoo.com>
References: <20261123-vantage-panel-v4-0-e9c2f15b318d@yahoo.com>
Subject: Re: [PATCH v4 0/2] Add support for the BOE ILI97680A AMOLED panel
 of the Motorola Signature
Message-Id: <179632660999.1541542.11754613581696231926.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, 23 Nov 2026 00:38:33 +0530, Venkat Yadlapati wrote:
> The Motorola Signature uses a 1264x2780 BOE AMOLED panel driven by an
> Ilitek ILI97680A. It is a MIPI DSI command mode panel with DSC 1.2
> compression on four lanes. This series adds the devicetree binding and a
> driver for it.
> 
> Two things are specific to this panel. The DSC picture parameter set is
> written to a vendor register on command page 7 instead of being sent as a
> standard PPS packet, and the brightness range is 0 to 16180 over DCS.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/2] dt-bindings: display: panel: Add Ilitek ILI97680A
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/188876601fd211ea57c8507634410bdfaec7cb0d
[2/2] drm/panel: Add Ilitek ILI97680A DSC command mode panel driver
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a5646fb87c1c70c9da9f2f173029d5b6cd4773cf

-- 
Neil

