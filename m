Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9826606A699
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a8mWNVDt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C80C10E7D4;
	Thu,  3 Dec 2026 18:47:08 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC90510E7D4
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 18:47:02 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso1010035e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796323621; x=1796928421; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5BLXVCYwTd33WJbs/9zqq0gexpMGDviI6X8++Z36bjc=;
 b=a8mWNVDt8eTfVioBBO+fNBXBc0YaVu+awIiZdjWIbFxAc4V5751719E+b42HJSlmlE
 oNbTYgtVuzxGAQjUyhbWMBqmJRCyRZms2nmDgFHbYBaPyVuyk70CE8/YYu+CxeuVRXOM
 4uBfr53XBqhBmYALrfagcAmSDoa8fms2eE9VfLu6MYE+pkcKJUHAsy2zQJiZPO9os47j
 l/dwc8rwHjI8UQDCAhU42oTgpwcumwrsGtQEOs/cCaCpQthzw1BlukAEvpvJFMssoizJ
 UcGeDtP25Lsz96CJFAgAG8UbvTczWOyQod353VsStIuIgd/fCMT4V5fhf6Dq8cigDbl9
 Qdpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796323621; x=1796928421;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5BLXVCYwTd33WJbs/9zqq0gexpMGDviI6X8++Z36bjc=;
 b=XWzlHksI7/tAAuqh+FhHGRfdo+3me/MtkGuWIZz5/1lVJwzV1LLrKbhLYeqaQm5Nhc
 I7Nk/gflrnaCMSgCHdRJyW1y/nV0EmYFPPYO/sVaUyg070fkz+DQWB8a36sHjtwT0umr
 7rgc2mzmt3Lkk8GZnvfTS2cgPedUKcI71z20hYcJw7kVYwh1tK8rmfmFDxmr92MMf+FK
 mLGeKde8CgNYXqQVFprNMmrbuvQC44+NkmDWGrXAbBd7mMa/8+nzaR3iQh4zzPwizwk2
 6+zSJ0JHTZL+NU1UmkwZWWqRdQsXNPD0L3LQrgUz9ENwyvKiqdMB0B41jj1t4en1DPce
 Kmuw==
X-Forwarded-Encrypted: i=1;
 AL+hErHf6hoG7ssgi1Dvo6fRV/V5TzkUcFIr7T67zw7l3eWTp02uGV9i1zdWU13s/XC/OZX7T0+dFkHMysA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Jbns+l4cmRGEW/fvmEwUXGdwSwXIoYSbRU5l5vHfC8iUudADt
 foJvyVCa/bHPYq+k/np2w1uuzYVMgqIvWxy4zvBFDyywgKV3ru4hqhnTYn9z5VtzSpo=
X-Gm-Gg: AZFdTZePXcB4ugfox/87Tn6kLOWAe4uIrzg4cDJZXNgbFo0TwPF/U74bSeeYAW81K+q
 4bNVBgVNgkDoplo0ehRRM3ZR+LoNpmheFVTzVJSFrnSqHdfz9lqxUKgKfB19HjOENqtt0x5r3Z4
 zJjpeG340Xpnn9NbE5Yu6LN9VlDfmWYCz4XifaFOmDg0ueHacWS/GapwMJV38uTMWNcKXEprQJm
 HD/XkRDeL7HLRN3N+cPC1RCmdxuwbzRVAWr5lrp4u3PZ98xBvqlfwBcz92IRpRFUP3Nr7iTzsF5
 L1coL7inA3LvEZm0Cdyc04/pSbmCWWyFRoDVS1n1KAgn5cEh8LoA64GlX28TmHXxFH3LrvBqRG8
 3M1sWV3jljNqY/+kk8aTIeEbHh+JK5qzvKs+7gqgT2dMOMV5CKPgUScXl0mBQMB/EG+mSfbto+N
 ue9+uD7rybhPHbxZav02Gw8H4lyKjveA84xJ4MpyxnpMSnR5ZcDYmJo8UhH7vGybsBSEk6MAo1o
 kGBf6wJvskWyFqENQ/513a3CTjiS7LnvjOqZkX7NlQ7VLzo/EFsHPcohe0zcJN40ts1lt+4Uwyr
 8L4tSsB7X1EnsLYwRn5+3b60ppfowX8EMgEF6PXStoDbUYKplzqf/ldY3KS1FCjUSyomjyrqhGc
 XfcDwxCRE
X-Received: by 2002:a05:600c:8b11:b0:4a1:df52:3e36 with SMTP id
 5b1f17b1804b1-4bb8881d194mr915343365e9.27.1796323620697; 
 Thu, 03 Dec 2026 10:47:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90655f5asm870082355e9.1.2026.12.03.10.46.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 10:47:00 -0800 (PST)
Message-ID: <16a5430d-592f-48f7-9625-12ae53d75450@linaro.org>
Date: Thu, 3 Dec 2026 19:46:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Add #phy-cells
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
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
 <07f3e282-f83b-4c89-9ec0-6887f63c1882@linaro.org>
 <20261202-rough-furry-bird-6bae58@quoll>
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
In-Reply-To: <20261202-rough-furry-bird-6bae58@quoll>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 15:30, Krzysztof Kozlowski wrote:
> On Wed, Dec 02, 2026 at 08:57:33AM +0100, Neil Armstrong wrote:
>> Hi,
>>
>> On 12/1/26 21:12, Ronald Claveau via B4 Relay wrote:
>>> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>>>
>>> The HDMI TX PHY found on GXBB, GXL, GXM and G12A SoCs is controlled
>>> through registers of the HHI system controller and has no resources of
>>> its own. Instead of describing it as a child node, let the HHI system
>>> controller act as the PHY provider, so that the HDMI TX controller can
>>> reference it with "phys = <&sysctrl>". The PHY itself is instantiated
>>> by the meson-gx-hhi-sysctrl driver as an auxiliary device.
>>>
>>> Add the "#phy-cells" property (const 0) and forbid it for the other
>>> system controller variants. Add it to the example.
>>>
>>> The HDMI TX PHY registers differ between SoC families, so the driver
>>> needs to know which family it is running on. Add SoC-specific
>>> compatibles (amlogic,meson-gxbb-hhi-sysctrl, amlogic,meson-gxl-hhi-sysctrl,
>>> amlogic,meson-g12a-hhi-sysctrl) to select the PHY variant.
>>
>> There's multiple PHYs in the HHI register zone, you can't consider the HHI zone
>> exposes an HDMI PHY and keep the dsi phy subnodes.
> 
> Heh, bindings should be rather complete so we see entire picture... but
> there is a phy already, so what is that for? DSI phys you speak of?

HDMI, DSI and CSI phy

> 
> 
>>
>> I disagree with Rob, the HDMI phy subnode is a continuity of the
>> actual bindings design, the current solution is wrong.
> 
> The existing phy subnode is wrong, because it has no resources.

Well, it's here already

> 
>>
>> In subtance, HHI is a "system configuration register zone" which is
>> mix of registers for core system functions like clocks, power domains,
> 
> And mix of registers means it is not a separate, dedicated and re-usable
> device. If it was a device re-usable among different blocks/SoCs, then
> it would have a fixed/constrained reosurces like reg. There is plenty of
> such examples in case of PMICs (which are also modelled as MFD): they
> consist of main regulator function and RTC/32khz clocks often on their
> own I2C address.
> 
> If your addressing is mixed up with parent and you have no single other
> resource, then IT IS the parent device.
> 
> 
>> DSI analog PHY, HDMI phy (and plenty of other core registers).
>>
>> As of today, the bindings is:
>>
>> hhi: system-controller@0 {
>> 	compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
>> 	reg = <0 0 0 0x400>;
>>
>> 	clkc: clock-controller {
>> 		compatible = "amlogic,g12a-clkc";
>> 		#clock-cells = <1>;
>> 		...
>> 	};
>>
>> 	pwrc: power-controller {
>> 		compatible = "amlogic,meson-g12a-pwrc";
>> 		#power-domain-cells = <1>;
>> 		...
>> 	};
>>
>> 	mipi_analog_dphy: phy {
>> 		compatible = "amlogic,g12a-mipi-dphy-analog";
>> 		#phy-cells = <0>;
>> 		...
> 
> Nothing more for the phy, at least according to DTS example.

Can you elaborate ?

> 
> Best regards,
> Krzysztof

