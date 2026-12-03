Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339A1606A33E
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Yiek6VIj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B00B0112D27;
	Fri,  4 Dec 2026 07:59:54 +0000 (UTC)
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E24910E4D0
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:58:54 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b0ca1ebc8bso1560727b3.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796327933; x=1796932733;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=99I528MsA6bjPgayuua7RMYeJBXG7xBjmWq+NCUNlPk=;
 b=Yiek6VIjd9WCAusFOkLryGQ/j2+Vj2TbJThGq0vcXE3AcKi/0Y+Txkp3//ZsVmC4+a
 WG2LPgpgw5EnMF6siFDZUgq5hStoNYtvFmZDrFRR9JVCtg9kOjjvsvxiAxHLo/umdZai
 tUmoAtGiT5MD0B5bf/g1ePrXS9RkZs12oQQVmtuv5XUyjBBZTJzhWhiX+YZ5sbjLeJ/+
 Z2YOF2L5wWlpl58bZlnFT17zm5gxQc58sCVRZzp9RGeLx3ae5qTFC5hEyWXoTStMoaAo
 RO4XdtI2zVBJKIxfZiV+xvH4l4KLP+oQMovSWU9GCP+QnA+v+6bcLf/yhM4U3x5/eVKE
 gOPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796327933; x=1796932733;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=99I528MsA6bjPgayuua7RMYeJBXG7xBjmWq+NCUNlPk=;
 b=2uTfAHdgLN0sV4MOM34i2V5PX7thoKGD9kiEUDdBheNdF22zUEDoOPgA8vbIzyHQ5w
 TWNq571QrGKU/2nHGEQvZUrb8NKW4Ves9xa10FBosKsJHRymymfq9d1TvWDbZ/jKpQl4
 5/yaUTgesbM5k8AdaR8miDJbanY/j/YmA6yV4riQWxrzIo5kidZ33Hj4XUVjZbhA9/sT
 mvj3eQHi2e1uCgp6Wax4CiUgVDVCu3Q7AUw8Td8TRUxcr/JQ01ziBsaxH4vRKssEoAnz
 fKrMCH3wFCKTZ118wmPmDyzLpT4UB/ZEFMNI9G+/PB1lAMQVWHuCnQtUEnsUg7Ja/ZVX
 1t/A==
X-Gm-Message-State: APuU4Z8RF++v0+LyZz7BMJCz5K/gE6k1bLeDgYjOHBKC+tiq/8n4Dy+a
 R9h9hcIn6xBK0NYM+THz4W432Jxy6le//xApSBORqrkQs9FSBiemD7NMwd92a3PDrVk=
X-Gm-Gg: AZFdTZeO5bTRVDgRfbG7E+sGIVMspt1QF4w8FQlE6XZylFLkzEcTMPm8VFyM/uJnfFM
 XMiyU2LiITRrJLNfpUJm5tgQHvC8jEt6jpMyN1b+7U9R7ei7i9vtyO3Tba6uZp4Fs899LF1nZvM
 iOfiYtaEi98FNcEWPGMck8dWplAwh1IIkTMUTyDYOWyHXXiTmvQmksycAvIcHXeAOGECwsuUVec
 bLondHWZDTt6GQn5BrCI9uc4T34XGGrnD/711L5Bjyh+FZSgSVosTjPOksPzq4FdYyjY5hhxUcd
 EWx6/zP4i+fmRlPxbD7kxP8MXRf/bXl+fRctCD13HvH+9t1W9utZNI82vxTFBgnjEPBPBPnmE+f
 +TNz52w8AbepL4eAP6pthQVtJCL2cswNOCDwHWS8BnvfG0ZeIOplEgNWopARI6fdSiijE4rELhm
 rTha2Gg8Hye7JOazLqG/BlAWv7Jk6wY6cTk1z4BECKIjsv7/dYy4f3qRUVGNExSIjkN42zbTYFY
 F+KxqYKqTr/5BdY7Qa5B6qBV9VY/EZ13X3vszzYYrTwygqhPg6D5Fnn/EZ64rDa0c3xmCPFf+2t
 ij3ZqjX9zZpKJHy2YC9qjJ2ENjWgOq8G9WJ5HPEol6JrQ1APezMc/W8/01Pk3MfDMICafFQfgT+
 zl//9bZ3AuTjCaGzZsec8leWav4U=
X-Received: by 2002:a05:690c:6512:b0:8b1:60a1:cd3c with SMTP id
 00721157ae682-8b5204dd9bbmr249705797b3.41.1796327933624; 
 Thu, 03 Dec 2026 11:58:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b5202dd36dsm174215667b3.26.2026.12.03.11.58.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:58:53 -0800 (PST)
Message-ID: <734f3ab8-9569-4cac-8ea0-d33edd9e6af3@baylibre.com>
Date: Thu, 3 Dec 2026 20:58:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <f6fd5020-f64f-484b-a922-e8ff207c3626@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <f6fd5020-f64f-484b-a922-e8ff207c3626@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:45 +0000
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 03/12/2026 à 20:38, Neil Armstrong a écrit :
> Please rebase on drm-misc-next
>
> Neil 

ops sorry i send v3


Guillaume

