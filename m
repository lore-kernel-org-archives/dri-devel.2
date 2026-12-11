Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F99606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P6mX5p5i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD43F10E10C;
	Fri, 11 Dec 2026 08:23:45 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1246C10E10C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 08:23:40 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so311061f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 00:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796977418; x=1797582218; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mv3NiRMfUgwQKSXiqHwrgf59E5QZYZd2kYjuxWuVjTQ=;
 b=P6mX5p5iS3redBRw0XSKXTvFWRnREBYjKlTQWkfwr+AAFo3DP8mnI1wqy14fflzBc2
 acqMol/zO00UAzhNRwN6jDE1YUmMFto/MI9pFnfORzB8lPJR+mFC7PFTE6+7R9IRPMw2
 +YdagrVJ8CLVlqQ6ah8ezGsMsdLVIQJTueChYj5dJhAsswaP1N3VqU2xBpY8sFYLQHCH
 5k1KLBePUve7dDDhf1iA7LCSWpXMFTivQDzckUFHKeXH0OldNLs4LZ50MACcIFXKIpBv
 7et4KJqIk0tgi5ogGB/8z2TOVQc4SMTMMeP0rQP1pFky19HnbuBZVkcRUNH8bvmU9ts6
 ++qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796977418; x=1797582218;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mv3NiRMfUgwQKSXiqHwrgf59E5QZYZd2kYjuxWuVjTQ=;
 b=oYqvigVTyA6Pt3y1eitinQ3+L32K3QgONxicttbCwyhbpbGWUQOjq0rQEGgeth/ACf
 lWw2DQmPYLqAsPmI+uy3CDE8sFF+bDexXcq3k83UESvOFX6Oj7AVCPnNW1B4k2lbB22C
 Vv96HzkyQ2EpLpgOWFQjgdzg3ZfHWxSll7boeStqlPJ7vNtpU/ryvFwLrGNxPPCBFsB4
 jfUibu4nnXIuDuLhOj/TipqfjgYQguAs4/vEt5YPa5MrkAK/x5mRp4FSgJewL8GFuMBf
 xx9IVKYApVoLLlMLcyi9Udzdckj9Vz2irQu1urrfWULrAHp6QrBGTDlrJdbiTVJL0473
 raSw==
X-Forwarded-Encrypted: i=1;
 AL+hErGnbNfzcfcmuVyJMkMiuNKF9FKDHt11zVJIpcxjRQWF2cPqoz2eSt2f5PDK54j/vNeX/z5yJCDHWkE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+L0y+9bS/dlZO1T92LyW+X7exEvwT55OYPZpa5DgtM8X9emweW
 J/ZB8zcTJywiioJdiC7mboUmixRg3sOvx3nBevjkhlc6sz/hNDCaupBeccIqieu4AHg=
X-Gm-Gg: AZFdTZcKK8nVkXovlm4tbGJyjS89Ylt9SAWCc1F/CF5bWwfuAODzzI4fLEte2e/iiy1
 bGbzRtfCv7xd9IgqFLjd/Jec84Eg0thr73UfoIm0aRrT0LZMMNxRSRcElPLtyOhm1mUADPaFCRH
 f1fyJMWDlXHbbeR89GGnRDoSAEWOE3Q9zFqanelIG1oO7TZH4q2Sp/aJd9HtrvQ8Vt0NFWzD6Pm
 0laD6axg3ofHEiuC/OP3I83TsDt/sRHU3xt2Ruev7SJ36xP1+/UHX1iu74CfLtRiblUq2uD/z9n
 9n+zfceLsQ72LwD6+mu5Qethu0VkqlTcmuzZHdDJiokE5M/Q1TKKs90+aeX9Gh9+e7IfihX+83j
 nOZeOQmDcmNaEDcf/ABynjV0O4pVLU1nb1UhRBpwHz/Ct0xomixwzCzn1A3IlQnx9GxoR7edMcT
 oOdGGdib6M9cxHtV5cORT7DPVEekanJzbRmCaD5izhzCxaje9Z58x2ps/XOFUijoUgfYXHbZ9Mu
 tQoFoJW8D+hVU3gEacRj/fN8uL0Fr1d1CtK+VsyP63ayceRXTv7046qJvqo9D9/0YQjwRwUsv65
 2vLNjizMeT5OwUFYXk89QlCD9BezTdueIwNO9oJlWdM5gKY0Eh1DPlxEiWfp45JOzBPQafcRj0h
 yYoAzXjPiB4f93Bb7kbNrAQ67TX7ZQ6myFqEKGPiYa4wFMl0P
X-Received: by 2002:a05:600c:6995:b0:4bb:52d8:73ef with SMTP id
 5b1f17b1804b1-4bc27a54132mr33233645e9.34.1796977418244; 
 Fri, 11 Dec 2026 00:23:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:4f13:b985:acb:4d4c?
 ([2a01:e0a:106d:1080:4f13:b985:acb:4d4c])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3496sm3781601f8f.18.2026.12.11.00.23.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 00:23:37 -0800 (PST)
Message-ID: <30798302-c7f0-44d2-bce2-127cd2fba93a@linaro.org>
Date: Fri, 11 Dec 2026 09:23:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 00/10] drm/panel: novatek-nt36672e: Add SM8450 HDK
 display card
To: Vladimir Zapolskiy <vz@kernel.org>, Jessica Zhang
 <jesszhan0024@gmail.com>, Ritesh Kumar <quic_riteshk@quicinc.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
 <40e699cc-62a7-4d78-9b3d-c3c41b4063da@kernel.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <40e699cc-62a7-4d78-9b3d-c3c41b4063da@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 09:17, Vladimir Zapolskiy wrote:
> Hi Neil.
> 
> On 12/8/26 09:34, Neil Armstrong wrote:
>> On 11/26/26 14:44, Vladimir Zapolskiy wrote:
>>> The series extends the NT36672E binding and driver to support the panel
>>> module, and adds a device tree overlay for the SM8450 HDK display card.
>>>
>>> The display card for the Qualcomm SM8450 HDK board carries an LCD panel
>>> module based on the Novatek NT36672E display driver IC. Unlike the panel
>>> module, which is supported by the NT36672E panel driver on the QCM6490
>>> IDP board, the display card panel is connected over 3 MIPI C-PHY lanes,
>>> has a resolution of 1080x2400, and it runs at 144Hz with Display Stream
>>> Compression, therefore a new panel configuration sequence is needed.
>>>
>>> The initialization sequence, the display timings and the DSC parameters
>>> of the display card panel are taken from the Qualcomm display device
>>> tree source for the panel:
>>>
>>>     https://git.codelinaro.org/clo/la/platform/vendor/opensource/display-devicetree
>>>     tag DISPLAY.LA.6.0.r12-02500-WAIPIO.QSSI17.0
>>>     display/dsi-panel-nt36672e-fhd-plus-144hz-video-cphy.dtsi
>>>
>>> The integrated touchscreen controller of the display card is not
>>> described, since there is no binding or driver support for it yet.
>>>
>>> Changes from v1 to v2:
>>> - updated the dt example instead of adding reset-gpios documentation,
>>>     and the GPIO polarity is now corrected by added gpiolib-of quirk,
>>> - moved allOf to the end of the binding (Krzysztof),
>>> - reworded the C-PHY link description in the overlay commit (Konrad),
>>> - rebased on next-20261125, and collected the gained tags.
>>>
>>> Link to v1:
>>> - https://lore.kernel.org/all/20261028095151.1682096-1-vz@kernel.org/
>>>
>>> Vladimir Zapolskiy (10):
>>>     dt-bindings: display: panel: novatek,nt36672e: Describe the reset GPIO as active low
>>>     dt-bindings: display: panel: novatek,nt36672e: Add bias enable GPIO
>>>     drm/panel: novatek-nt36672e: Fix the reset GPIO polarity
>>>     drm/panel: novatek-nt36672e: Make the AVDD and AVEE supplies optional
>>>     drm/panel: novatek-nt36672e: Support the bias enable GPIO
>>>     drm/panel: novatek-nt36672e: Verify the number of D-PHY data lanes
>>>     drm/panel: novatek-nt36672e: Add support of the C-PHY panel module
>>>     arm64: dts: qcom: sm8450-hdk: Add display card overlay
>>>     arm64: dts: qcom: qcm6490-idp: Fix the panel reset GPIO polarity
>>>     arm64: dts: qcom: qcm6490-idp: Describe the panel bias enable GPIO
>>>
>>>    .../display/panel/novatek,nt36672e.yaml       |  40 +-
>>>    arch/arm64/boot/dts/qcom/Makefile             |   4 +
>>>    arch/arm64/boot/dts/qcom/qcm6490-idp.dts      |  19 +-
>>>    .../dts/qcom/sm8450-hdk-display-card.dtso     | 144 +++++
>>>    drivers/gpio/gpiolib-of.c                     |   9 +
>>>    drivers/gpu/drm/panel/Kconfig                 |   8 +-
>>>    .../gpu/drm/panel/panel-novatek-nt36672e.c    | 604 +++++++++++++++++-
>>>    7 files changed, 772 insertions(+), 56 deletions(-)
>>>    create mode 100644 arch/arm64/boot/dts/qcom/sm8450-hdk-display-card.dtso
>>>
>>
>> I can pick patches 2,4,5,6,7 and leave patches 1&3 for the gpio tree and
>> the reste for Bjorn.
>>
> 
> I believe patches 1-7 are ready for picking up now, if it's not too late.

It's too late for v7.5 so if I apply them now they will go into v7.6, so I can
defer applying them if you need to do some changes.

> 

