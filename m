Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42876606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WgcKBi2a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5B7210F628;
	Mon, 21 Dec 2026 13:34:25 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B41110ED8B
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:34:19 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd999df950so30146725e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797860058; x=1798464858; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=;
 b=WgcKBi2abtGoZKJmfDWWFZTFeApvUFWXYarKmpxEjZs//vF8sibumOkFOXdg8Ia9gI
 pjhTJuf5af4bb6UD3WXH41uu/b7+UoNuVBbKMswsX0W9g2b3xQ13cJE4A7P1u6e1eLeW
 HSuqNOGq/vtdAvEb1JPugsuKrQG3lSC+0Mcozi6J4Ya3SPJWRnK+B5DQQCWmvjKMj0Fe
 h9mh1wreL3hnfS+HY8DK2hR5Rj/yiVE3v2g6JfaC7uhbdcJfHcKDqw4t808wnMvjIVOn
 qSMwy2vgV4G39n8RIKJg/77VwINSlR1NahescnFudmCqmhgX3LhI2g3hHDVph2IDUSXB
 MwFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860058; x=1798464858;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=;
 b=mNrr0UhAPPiseBSsd0YcU0ez6zGfFPAzf3psV2JB4xa+ADjVhVNc0E40dCa25NElxj
 KCcx7CjukR5aZqcT+rWeFtNKtWkO6v2oJwz3JqBHmu9E+lojRmqjdhr4yDrqILDttZkW
 Tfco0K7YNTspzUK6VNEBHGotOedkckypCgSydb7UaAr22m1ZbX8O+oyBlql7tQcuWzy8
 QMHS/fMMwIS+EXWJUDxHTPP7mwRQogMfWMmlxPFkQlTzEJS4Yi3jPHaNXD6BXcJPsogZ
 1tjlepT9voR78JWZXt9BaBM5MMDEs8SVx8FYS1uKY/AckaQJPtCWilk8lZxghqQwBy1C
 st0g==
X-Gm-Message-State: AB4q+uHdT8D1+xcdQvrmFkWlj/vXiat4RMljQHNJc+pjSrWwTXtMeyvc
 SPCicpT4I63bChvj/I/ly7lPryF4v8ffMXqXdiJxXabxyNMZGIMRh/Ijmvg6gUC19Zk=
X-Gm-Gg: AZFdTZdUfB34HmCWUK7v+yDhlOJTS6+xFUlrJ5Ig07NXf2WfB0wdRIo7J04qRvsFkUV
 GUhpoaPqHH83+LdZSqPLiFSVbrOeknW8E4w+0jiL1JTeJqhnxV9coWuEENUIbfg5wNn+g8O/KYc
 zYrnBcPupYeznyDA4qWmkX/39uBB9No+Yc6CEJctMtEzPn6nGXKAtjJXvEfqcFzVVyAOlGD8x7U
 dhVUdP1AprDvffrbba/bprLy1VuhAY9bSWcGhLU7LTMvpRmsR2/TUMpPAy7LO0TSO76rvfROTzf
 izpNzHTJOEDnmfZuhYJQBrY0LFct/5oNL6yYVvOK6ApciZgl7nFonNvl4J1x6WoyW7/OdNd8wtF
 nuAIjX+p7xn2tLIpP6TiNevQELaC/Ao3MasB/T4nYhq5QnRVwEm224tyHi5lyloIIcd1Xa9c5tn
 r04ZcROqOwg3s0Oj8Zol/9etX3ezlBuNdl4YmBYYwJ9D5V/kJNs1wXdUaqWiNIaU6dZC3sUcELb
 MbDvUOeNnUp0FB5fH2g7OvipzeW4nuG69lj5gO6w2lXSo/xjkNBEiiWpQHLrFUnr8JrXG22pEq1
 WTkMz2NEJIuFQ6LbGVwgt3RJCyIa+LESOhiOFRuadAuvwkAwTz/DP7EQ/0dAK6xMrkljwc/G7lb
 mfNa19O8yhJG7/gh3b20s0YxDUVSZCQ==
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id
 5b1f17b1804b1-4bdb7873e21mr92786595e9.12.1797860057883; 
 Mon, 21 Dec 2026 05:34:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5?
 ([2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdadf61d5esm223235525e9.0.2026.12.21.05.34.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:34:17 -0800 (PST)
Message-ID: <be1dd84f-899e-47ab-9a14-65c7c36e0e40@linaro.org>
Date: Mon, 21 Dec 2026 14:34:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/5] drm/meson: Add RDMA channel support
To: Ao Xu <ao.xu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
 <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
 <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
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
In-Reply-To: <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 12:41, Ao Xu wrote:
> Hi Neil,
> 
> Thanks for your review.
> 
> The motivation for this RDMA refactoring is not limited to Mali AFBC.
> 
> On newer Amlogic SoCs, some RDMA control register bits have changed. Also, different VPU modules may need to use different RDMA channels, so I introduced RDMA channel management to accommodate these hardware differences.
> 
> In addition to Mali AFBC, other blocks in the OSD and video pipelines will also use the new RDMA interface for register writes.
> 
> Looking ahead, VDIN may be implemented using the V4L2 framework and will likely need RDMA support as well.
> 
> Given that RDMA may be shared by both DRM and V4L2 drivers, I'm wondering whether it would make sense to move the RDMA implementation outside the DRM directory, similar to the existing Meson Canvas driver.

Yes probably, not sure where it could be appropriate to move the RDAM since it would not really fit the DMA framework.

Most of the HW vendors provides a similar RDMA HW, like Mediatek (drivers/soc/mediatek/mtk-cmdq-helper.c), so perhaps
a new RDMA framework would be necessary to describe such HW.

In the meantime yes it could be added in drivers/soc/amlogic like canvas

Neil

> 
> I'd appreciate your thoughts on this approach.
> 
> 
> 在 2026/12/18 22:10, Neil Armstrong 写道:
>> [ EXTERNAL EMAIL ]
>>
>> Hi,
>>
>> On 12/18/26 13:41, Ao Xu wrote:
>>> Sorry, please ignore this patch series. The subsequent RDMA and VPU pipeline refactoring will be combined into a single patch series.
>>
>> I did a quick review, and why the current RDMA code is completely ignored.
>>
>> Please take in account the current RDAM code using channel1 to write the OSD
>> afbc on on G12s with the Mali AFBC IP block.
>>
>> So if you introduce an extended RDMA support, which is great, also move the
>> current use to use the new RDMA implementation.
>>
>> Neil
>>
>>>
>>> 在 2026/12/18 16:09, Ao Xu via B4 Relay 写道:
>>>> [ EXTERNAL EMAIL ]
>>>>
>>>> Hi all,
>>>>
>>>> This series adds RDMA (Register DMA) channel management support for the
>>>> Amlogic Meson VPU driver, along with the necessary device tree bindings
>>>> and DTS updates.
>>>>
>>>> The Amlogic VPU embeds a Register DMA engine that can replay register
>>>> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion interrupt
>>>> is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
>>>> interrupt (SPI 3). The current binding restricts the VPU node to a single
>>>> interrupt, and the driver has no infrastructure to manage RDMA channels.
>>>>
>>>> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
>>>> ---
>>>> Ao Xu (5):
>>>>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>>>>        drm/meson: Add RDMA channel management
>>>>        drm/meson: Add RDMA register buffer management
>>>>        drm/meson: Add RDMA channel hardware configuration
>>>>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>>>>
>>>>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>>>>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>>>>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>>>>   drivers/gpu/drm/meson/meson_drv.h                  |   2 +
>>>>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++++++
>>>>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>>>>   6 files changed, 652 insertions(+), 4 deletions(-)
>>>> ---
>>>> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>>>> change-id: 20261218-meson-rdma-f12131ce35b1
>>>>
>>>> Best regards,
>>>> -- 
>>>> Ao Xu <ao.xu@amlogic.com>
>>>>
>>>>
>>

