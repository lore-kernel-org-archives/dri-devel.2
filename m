Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09329606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uHPRRPl2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67D4510E26F;
	Tue,  8 Dec 2026 07:35:09 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 382F910F7B0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 07:35:02 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so32854715e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 23:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796715300; x=1797320100; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oiXt16l/zZ13p9UV+DIQdiS7Kdp79SCze1ggV9buo0c=;
 b=uHPRRPl2XNATopA5rGBs6XxGJmFW4zjUXylb5B5lErs7gPZEpkiLQlu/hvD5DpqVA6
 ENIj9CcCU9DfPCnxydFsDodMe1KB4+QfdSKK7eoA1R1/OnGFyNzzC/QdohLPpRD+xJZ3
 6nz7X31x7nt5C8HHQrm/RTmd6NfdxQpOH5WTKdY+hUZLvyzV5/RePZbkzHt4Mf5+fisS
 NCZC9OEn1khwa1Cd1+rjII9+p3lmX+lKYY7eMVBIUerRhGJ5ohOY6yQHNNAROo9nPuZO
 0Pw6YBryqsKU3S7rsqyyJKCQBKHNOS0YWlt0hVZwQ2ff5NpJoNCphogKOl3zmN2i9a99
 onnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796715300; x=1797320100;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oiXt16l/zZ13p9UV+DIQdiS7Kdp79SCze1ggV9buo0c=;
 b=hc2yex5EL6th1pXOUyRa6CBK2qGVEGWw/tPqhT5yPlLK2KS3hbI6G7fC9SIz+jXktm
 56b3WWuyTRl/432JmnwACbteQYaLIC+rAtHPVLuNik0sbRUikI7rTNsUC0G30RW6D/WR
 wBpb4ne9rU+OAadKpVSdBQ4odBe15YlnmFpUA0uJhTnTdPKm0tSKONapsyT3S8mLIKj0
 DmUDdMx5o+xKK0/ij2PAf9+m8rjrM53WAm+TFKHQ2q6gfW1PxRQsr15rG0HoZYXAZgIK
 CJgKKZKrbEeOQ87rdXLNLQblfMqZoXNNAjFM3ww4A4pv9QXGHkiVsn6wm9svx3BhDosK
 YIJw==
X-Forwarded-Encrypted: i=1;
 AL+hErHNEvQ1+AXFPHvJ9enO2Sl9xzrCtkFyjzfBh17iwgPixT/LGCb30+SFGytdon/VZxhVl+GBgoxXEUc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9c21Ox/1zHe07GYxun6FQSZN0SuR35SJtPhKZukl/3/8x+IsV1
 gIw5GWyo3EwmO6H8xsye4aMXLgWil6IuXnoxq51aMfnh+U+GQce0M1XxUxMqp94E9P0=
X-Gm-Gg: AZFdTZc69uHpNuz5J+qdSKsc9A1PjTrxeVwIdCZJcfhx8NQhaPTkUDwXmohR/OHwrgb
 j8zMT0a1YOH/+MibvWng8M/QmWD8Hoo8kBaTuoyZG1FFKBd2r3D73VrEM3RJ6CTmlFhvZtAws8j
 YjE0ep4Mj/iXYSHERgdtih0UX5FM4JSn3SPD5AwglzUsqmZTZwNPl7tjLixTjctj/nIJ20pEVze
 Iwr3d4Ag4kjQHUpRmlRI5295PpATuuPuEPSCxrwwWXyHcO6dYLUPLThYI+9P8m7UOV461nuF7oI
 JFi5nCrmi+aDb3OVmzlB2YcFDIb0sPp2xCUN7bXROk9YEhQUfyYr0hcSjFMEMWQO0lKaBN7UCQ0
 cx0wRuHEJ7vIG5As8liX3B/1oCNBm68zm4I+Xs2hed248yC1D47+/4ekB43dDBGG9EKze+yYG3W
 TTBS+7qqPdRJgOWCKX9Z1iK/5NiCqOjUCw2IE/ASDREf9wVQprNQXU8PGKLdN0qLtmkPfeqGMTR
 ebc+Tf2O2tq/HQEXSNA7zKk864QshS9j+ziOJ/rZNGfHA6remp1wTvVwsYcl2RCaEzAy9aBn2vw
 8jVTHCKqx/AwX6MmedI+xG1x0vArs1hzG5QZVkaB+jlPJMAkjg9xPH4x/yqzcexzQrbzvjBfo/X
 kDBDm+qhUpSh8ULHbZaYmbMkTafpC
X-Received: by 2002:a05:600c:c4a7:b0:4bc:8f7:5e4c with SMTP id
 5b1f17b1804b1-4bc08f75f2bmr18192775e9.16.1796715300493; 
 Mon, 07 Dec 2026 23:35:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:921e:cf14:d44a:cdf7?
 ([2a01:e0a:106d:1080:921e:cf14:d44a:cdf7])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc078c209asm40567875e9.1.2026.12.07.23.34.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 23:35:00 -0800 (PST)
Message-ID: <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
Date: Tue, 8 Dec 2026 08:34:59 +0100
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
In-Reply-To: <20261126134508.320700-1-vz@kernel.org>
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 14:44, Vladimir Zapolskiy wrote:
> The series extends the NT36672E binding and driver to support the panel
> module, and adds a device tree overlay for the SM8450 HDK display card.
> 
> The display card for the Qualcomm SM8450 HDK board carries an LCD panel
> module based on the Novatek NT36672E display driver IC. Unlike the panel
> module, which is supported by the NT36672E panel driver on the QCM6490
> IDP board, the display card panel is connected over 3 MIPI C-PHY lanes,
> has a resolution of 1080x2400, and it runs at 144Hz with Display Stream
> Compression, therefore a new panel configuration sequence is needed.
> 
> The initialization sequence, the display timings and the DSC parameters
> of the display card panel are taken from the Qualcomm display device
> tree source for the panel:
> 
>    https://git.codelinaro.org/clo/la/platform/vendor/opensource/display-devicetree
>    tag DISPLAY.LA.6.0.r12-02500-WAIPIO.QSSI17.0
>    display/dsi-panel-nt36672e-fhd-plus-144hz-video-cphy.dtsi
> 
> The integrated touchscreen controller of the display card is not
> described, since there is no binding or driver support for it yet.
> 
> Changes from v1 to v2:
> - updated the dt example instead of adding reset-gpios documentation,
>    and the GPIO polarity is now corrected by added gpiolib-of quirk,
> - moved allOf to the end of the binding (Krzysztof),
> - reworded the C-PHY link description in the overlay commit (Konrad),
> - rebased on next-20261125, and collected the gained tags.
> 
> Link to v1:
> - https://lore.kernel.org/all/20261028095151.1682096-1-vz@kernel.org/
> 
> Vladimir Zapolskiy (10):
>    dt-bindings: display: panel: novatek,nt36672e: Describe the reset GPIO as active low
>    dt-bindings: display: panel: novatek,nt36672e: Add bias enable GPIO
>    drm/panel: novatek-nt36672e: Fix the reset GPIO polarity
>    drm/panel: novatek-nt36672e: Make the AVDD and AVEE supplies optional
>    drm/panel: novatek-nt36672e: Support the bias enable GPIO
>    drm/panel: novatek-nt36672e: Verify the number of D-PHY data lanes
>    drm/panel: novatek-nt36672e: Add support of the C-PHY panel module
>    arm64: dts: qcom: sm8450-hdk: Add display card overlay
>    arm64: dts: qcom: qcm6490-idp: Fix the panel reset GPIO polarity
>    arm64: dts: qcom: qcm6490-idp: Describe the panel bias enable GPIO
> 
>   .../display/panel/novatek,nt36672e.yaml       |  40 +-
>   arch/arm64/boot/dts/qcom/Makefile             |   4 +
>   arch/arm64/boot/dts/qcom/qcm6490-idp.dts      |  19 +-
>   .../dts/qcom/sm8450-hdk-display-card.dtso     | 144 +++++
>   drivers/gpio/gpiolib-of.c                     |   9 +
>   drivers/gpu/drm/panel/Kconfig                 |   8 +-
>   .../gpu/drm/panel/panel-novatek-nt36672e.c    | 604 +++++++++++++++++-
>   7 files changed, 772 insertions(+), 56 deletions(-)
>   create mode 100644 arch/arm64/boot/dts/qcom/sm8450-hdk-display-card.dtso
> 

I can pick patches 2,4,5,6,7 and leave patches 1&3 for the gpio tree and
the reste for Bjorn.

Neil
