Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D5E606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QiS2BofY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A14BE10EA70;
	Thu,  3 Dec 2026 18:49:30 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 241FC10EA70
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 18:49:24 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso210715f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796323762; x=1796928562; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=;
 b=QiS2BofYYzeffExJEs+rXEzW71+QOBgAo1zBS30DFOjNX7s/sDKUIxU49E7xda1Df+
 8JEMF7o3IsVnY3b7OK3O6looBAKLu7N/dBuwcvZulyTwJsUTUl+ynI85z6w4E2o/glWX
 JkMzjdYVpOMd9RMLjEnofJZiZql+f+AIf8BEhQRgiRI8VCsFX7xA6EIYPfSXyiSR/TF8
 njt/LdH9wr0cCEzRKxB80Vtwa2khZ/tlWKK0gf37sUp+zpWQXbmN3zmQV1u9i9I9XeJ1
 rKkHpEmxh5uA0if6bHuk1cG+D84s5Tg3FR6HFr7BSdPJb5u17Lz8x048Z0NZnJks4bFF
 W3LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796323762; x=1796928562;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=;
 b=P0j1xJyzfkOYnZ0RHVNYb4ybOpOmC3xxVD5XClOX3r2mVe9Ai2nQfG4+irOhGlsdkV
 LA1lcpaeDQDcgx5SRdQQ3wslmjh8rJ1tEiCa+UsizQjdvXzCxlR74vyXCKfhO1ktYcZ1
 0Ca66zS/ZGo03mVWwdiTVVer3JcR2zt/FjcHS/AUKVKawtF6gK0eCRxjZdr9M94AIAKn
 xJ7l1J/eCwK/oLLxzQsPv2v4jrK30YcEaeSk7ExA3wbNVSq6/kCSqGikN5av58NtxlsU
 oGDFsQAGeQp5173NjZa6chdwcc3LmsdsIE/mAxiLEP0OYEVYjied0Qs5d9/g5U3OIbTU
 i4mA==
X-Forwarded-Encrypted: i=1;
 AL+hErF94P2Y4aKkOgqfWlVOK1rmQmgpb8JekmzydXAT5cBvKfePWZ0G0JtEYiXjNWOqKVO2Y4RIJjz6UYY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+tvVqrJKPLPAwGrOxC9SCS+ICtQJ45sGSMs/xTdGMAeMZpA+N/
 JaAUEEjlK6myBhu7yqs2sM+0n1okM8WOfeuVBUzxmJeeAHGU5aiwVfgiXmjijBbGr5s=
X-Gm-Gg: AZFdTZft2wgUAYll5TKBvz+Rx3J/c8ckTdhc5BOhJXPWRRJvq0kqKuPgTjyc/mZ9Amj
 Lx7k87yIEwQTNXApUmfaoQbJs72+tmKPAwogUiXTfwcVCWZVKT8ab2JKtbAjZn5bLdmyAmyMiHG
 /Z3QumPdeSFrh1qoGMwntkMgrr7GNV8z3ajqrySo044qZRYLn+Kqp+yYrMYvROSDK3XOZTSmSzN
 E0PJqTfYOejpjexaubFRX0dPBbANzstpqBWz9X8knRYne/Yem+NnDdA2dFrTOCpmsPqok58Tryy
 VDh5f8/pNoszAGBLn+16mUySgOSDKhAPylhCuRr/Nv1hSaLNdbqFmvdmCHUBfHrVIgIxMU09gMy
 garT2ri+cJ3+rY272cfI4QyS8A7tFb3qVyh0P/l4rUTgLdxIcUQClEYHEn9fA8gVj2ybS0dWpBy
 AyP9q5pB4T9U3+cvujf93U8FIIMwuksRvzNK7U9e2E2RfnyUx9wUzrBgI4BYeOWIFDGACq/lgnl
 Wyf+PDP2nnjnNHBI+8olVeRVoPBHu9o9PAxkGHc7O5Zcae0o02VWyX9V+asL+lCeNvuXlxSUrB/
 JMDJfcjXCHWJXuKAYJpUWkW5jTTQDIdtk7UcB4zWPc6tP6ddhLF/cIdAad5UhXGfEozJXdFLMwT
 4PtTq+XYb
X-Received: by 2002:a05:6000:45c7:b0:49d:7da6:7d4a with SMTP id
 ffacd0b85a97d-4abb3956500mr56552185f8f.34.1796323761998; 
 Thu, 03 Dec 2026 10:49:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174d08a6fsm800452f8f.56.2026.12.03.10.49.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 10:49:21 -0800 (PST)
Message-ID: <6ffb6ebb-dd57-4ff1-bb02-f4ac2ea08878@linaro.org>
Date: Thu, 3 Dec 2026 19:49:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Add #phy-cells
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
 <20261202-nostalgic-cherry-caiman-e0b82e@quoll>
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
In-Reply-To: <20261202-nostalgic-cherry-caiman-e0b82e@quoll>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 15:25, Krzysztof Kozlowski wrote:
> On Tue, Dec 01, 2026 at 09:12:50PM +0100, Ronald Claveau wrote:
>> The HDMI TX PHY found on GXBB, GXL, GXM and G12A SoCs is controlled
>> through registers of the HHI system controller and has no resources of
>> its own. Instead of describing it as a child node, let the HHI system
>> controller act as the PHY provider, so that the HDMI TX controller can
>> reference it with "phys = <&sysctrl>". The PHY itself is instantiated
>> by the meson-gx-hhi-sysctrl driver as an auxiliary device.
>>
>> Add the "#phy-cells" property (const 0) and forbid it for the other
>> system controller variants. Add it to the example.
>>
>> The HDMI TX PHY registers differ between SoC families, so the driver
>> needs to know which family it is running on. Add SoC-specific
>> compatibles (amlogic,meson-gxbb-hhi-sysctrl, amlogic,meson-gxl-hhi-sysctrl,
>> amlogic,meson-g12a-hhi-sysctrl) to select the PHY variant.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>> ---
>>   .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml       | 17 +++++++++++++++++
>>   1 file changed, 17 insertions(+)
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

I disagree, this is messed-up, you can have the top HHI exposing the HDMI
phy and have a subnode for the DSI PHY, and there's a CSI PHY which is also
present in this pile of registers.

So either we move to `#phy-cells = <1>` and a single driver can register all the
PHYs and we also register the DSI phy to the subnode and mark it as deprecated,
or we add the HDMI phy as subnode like the DSI phy.

Neil

> 
> Best regards,
> Krzysztof

