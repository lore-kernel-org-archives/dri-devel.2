Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788B2606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q4rGfgpv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D754110F184;
	Fri, 18 Dec 2026 14:10:41 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4999D10F184
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:10:35 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so1450361f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797603033; x=1798207833; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=;
 b=q4rGfgpvJXW3BY4TBNLDWJsJ5GSuZjVA4dHU62EEWp+34iXpOi8azgFWKev+mPMxkC
 WC5Z5XARt8Q/bxvixzW+XLFAQJeozx5xzV3bXvzpiShkNQVsKfSC8OaTmtZzzIYCDKmF
 iRNvBvAJSXMp8SiWgGFmZ0m1b4xGeSd7iwkZ+KRx7yfneCFGr49z4dZhCrKTF1N7pYog
 YTFhdTlzu/dQYTZcNSwaiHx3gBD2NMlc5wCeUA5K0CuHIqvzIamK0Yu8BAbepceQjF1c
 DJzqtOEirDEkOS9AOi5OVtaOXAy1tckFjpXkJca1bGuAXPeCSjEz1CssSyNOk6g9JtV7
 PFiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797603033; x=1798207833;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=;
 b=tGwFgYEHKMuGTIvGMVjq60KukQekDCCE+iZNCUFGCdJG1DZy97UbM3sRcW/U5Gxd82
 12+s19MERfImP2MUqMe8cy4VqbBK4zwmtHc5GfnflCP6pvcsXoHEYxSZA5iTslxk1r/9
 OKJ3BmyK7qR6AKWv8NfVa1uvC1OjzVruFeuxBrY9UGSNKGVlD5zFYWoNjhOz96xqo1+K
 UaYhZNbhsfDGtsnNC4J8xJbsGpE6pB2KD/3QdGnNUnXvhZXYR3JUIVT0ET6cqe7qIXZh
 P/T0KiIUc4cKMBl6HDg/Or1nzX/rYi+XQhBXdeuYwWLbuXHMiL9rRZYROqP6qCvFU6Q1
 k1vQ==
X-Gm-Message-State: AB4q+uEDJ5vOWtggDYB7Y5Ky5p32V1LsHwPgvPXSd5oTgv7gdOtOpptC
 S7+e2m7jAgiQK5ijBJ5Db2G4eSzvegQQDRaq5H1efDvPcQuPqS89UfIop0ei9jW79Gs=
X-Gm-Gg: AZFdTZec+wdAoGIluqvJS7Fq75xUvHjUQTBCIhlMTc5gbCU8d61bNWAoh9BV/CLCxI4
 x+7xfVj8uJmaTCIpMzuSSTVmPF3jvLCNJisrUEW8iNmNOAMejS6gExq75yesmBx8/V0GQeml6bD
 EFQwmAGGtXaAJ6l+tHakkUXIPGXaFmmmCRgEHoEO2ylkW+Aqk906AgqWYigYHzSu/JXNcvlylSg
 w7yK7ssdrKVN75zVTKUR3iHzVdYc/W8+3Bli99GCU8NbWWS6CwBZ3qtF4AYf7Ix07KLP9YhbERs
 D0ofUapurNatXZWEXnnplcjZ2pOE49omPWzsa+srQ47yAYxxlMc0eJhHRtO5qUf0PEvF2Qr0lap
 SVE2K914H6J8zKA2Iz8MlXfMaSTKZsawxEY49B3JWQPQPQChVJ0hXO49eI5vgijMjdC4eLK8lGS
 hRzGtGn4zMpwvoVMLjYW700AfA6gfvbdHObwd/wykMXTvNYS5WGzxfoNbi1ngTJh9zpjII3GpCn
 HBzW3SWUkKNTefTVSqesavXdvg6mfe6IK2kJAzcKd6oxviz/6AGdVXT4nSGjJlcyYO3Uy6r8KxC
 Hxftr7wfcrna4tKfi/vzccJBsSemR6LUFBkqzBQyt7CCzDQYTjeN2yskw+K9e+ePppyIPSz+nSK
 UsSX2LDTDm30Oq5n1+kkJJdYE2xKhODxJwFOBX/H5za6VO8J8e4I=
X-Received: by 2002:a05:6000:3109:b0:4e4:64f9:46d6 with SMTP id
 ffacd0b85a97d-4ec205e7a68mr9668155f8f.49.1797603032287; 
 Fri, 18 Dec 2026 06:10:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1?
 ([2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb639015a1sm15017159f8f.25.2026.12.18.06.10.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 06:10:31 -0800 (PST)
Message-ID: <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
Date: Fri, 18 Dec 2026 15:10:30 +0100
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
In-Reply-To: <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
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

Hi,

On 12/18/26 13:41, Ao Xu wrote:
> Sorry, please ignore this patch series. The subsequent RDMA and VPU pipeline refactoring will be combined into a single patch series.

I did a quick review, and why the current RDMA code is completely ignored.

Please take in account the current RDAM code using channel1 to write the OSD
afbc on on G12s with the Mali AFBC IP block.

So if you introduce an extended RDMA support, which is great, also move the
current use to use the new RDMA implementation.

Neil

> 
> 在 2026/12/18 16:09, Ao Xu via B4 Relay 写道:
>> [ EXTERNAL EMAIL ]
>>
>> Hi all,
>>
>> This series adds RDMA (Register DMA) channel management support for the
>> Amlogic Meson VPU driver, along with the necessary device tree bindings
>> and DTS updates.
>>
>> The Amlogic VPU embeds a Register DMA engine that can replay register
>> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion interrupt
>> is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
>> interrupt (SPI 3). The current binding restricts the VPU node to a single
>> interrupt, and the driver has no infrastructure to manage RDMA channels.
>>
>> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
>> ---
>> Ao Xu (5):
>>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>>        drm/meson: Add RDMA channel management
>>        drm/meson: Add RDMA register buffer management
>>        drm/meson: Add RDMA channel hardware configuration
>>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>>
>>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>>   drivers/gpu/drm/meson/meson_drv.h                  |   2 +
>>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++++++
>>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>>   6 files changed, 652 insertions(+), 4 deletions(-)
>> ---
>> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>> change-id: 20261218-meson-rdma-f12131ce35b1
>>
>> Best regards,
>> -- 
>> Ao Xu <ao.xu@amlogic.com>
>>
>>

