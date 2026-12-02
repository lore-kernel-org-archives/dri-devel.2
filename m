Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F43606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OHkg9tBz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E99510FF0A;
	Wed,  2 Dec 2026 08:10:55 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03ABE10E433
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:10:48 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so7574119f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 00:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796199047; x=1796803847; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i9qcbuQtYt0xPlnxCKIYAvqC1v9Q5FMpsx5ecglja+I=;
 b=OHkg9tBzcqjX+PDdA/XzWPAM6u5qfahGVr0YASksX8bGSklnCRWNsPnH5L/CKdZfC5
 OM0tLYtl6OZ+l3YSg1ovUqOfp+cfqydX+ZXFqThKOpWQOjCTx8+7SuU2+ueTXC1HIhJl
 vO4JW7+ACH41NrzdgK+VnAcH50sjHU07/ShQMPS0vnTEvwRwbX5krpfgkFp0A4yYwKQr
 BVJAHDPn3hzzMGGyUkwBIjYhzNyNdwJgJC2OVIEf9Tfyy4GChwDCaDTfk1nTM/f+3qmk
 zv/te3zERKzW32bz3SDIJDMORgXdYQGpYQHu9O7fkzx9DWhsd9yV9Yh2affQGniMop4Z
 /A3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796199047; x=1796803847;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=i9qcbuQtYt0xPlnxCKIYAvqC1v9Q5FMpsx5ecglja+I=;
 b=nctDPJMM9U9XDAZqx3vO9Ua2W4bBF2bBQ2ldom9OVpo+zv9BBhrmMiDeKGPJws4s2P
 vSfiki0eO+YrzGD0cWXhezz36SyJdYN3WdcmwXtRChjov6aYCrYRR9FY/p1Olvcyh/tr
 NBc2x1YwcRQxiEJ0ohfXD9ilcD/De4W4nyHPXDfCgm8a1sOBlc+yV1CJfDHj6jJt30AL
 pH2+LxvvQzDOcej1/ZUky71BJEaCVR02tjsvoZ3V1A/WIM8FRgWdOv2z23ptGjZbGk9d
 g1gVpIH55VA18A5xElEpKXi1O3HC8mU9srN8Lr+c4snDoOkWRUs1jVVYwsKZXUOq2gWl
 qnlA==
X-Forwarded-Encrypted: i=1;
 AL+hErHX2ni14ePRTJI7JP4vj2MnbBpbbjQ7A90MxSgvW/u94Imrkj4T4Dtr1ecKB8uCzYQfi7NGun4ELCI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9PejsFQfVVYqwaeUGB1pdTV0gr5u5uXMM3IJ82ap5QTRDKWfjn
 eYHCYEYwdDPfutcuZ3m0/8iNIUXfEbpiI4svkAp0AaL1p82xvT5prUJmuFRntmHOpj8=
X-Gm-Gg: AZFdTZdCZ9ClYZf+ElpjChWXQDwwaTrP13DvheWUW4StS7UhaRyXZDX4hTOkptbTp6L
 EZjdXsNLxD3kRqmV8Hh2ZB33YX9+TlTIyodVASLDhfJk5BC0j6bc5XXjqLbO1e9N3dsld8mJ9ff
 sFVQCqPc2/d1LjPDx4flOY135aAwxiaTs0P57lBhHTpfbeov0/mZXCQQQYLCXUcfBUy/jjOnHJd
 O5rNmyoRQcK/aFEtkVKCtty6OMb/epRXi/C8UuYcOuImq+SBDJK9iSZhLLQ7VHPKJRZ5zoQM+An
 CXlp+qykF3tBYtuAgnSP4UvPqTm+jMScwewGjPUk1Vrag/p/gPdiPPOLqcmOIsHZFp0ueFRGE8m
 dJRYZUo3nEJX2hKCOgR+RhS699BBSJ7XLpiETUVBK8mnaAzFZ5PFl8uCFM08ys7ySsHg4rOxnDD
 DLybipemS0p4Ry56Rhjc8qHztNuWS/u/R+c2B7hndT3oplxEjHCz8/w2bXBkh31pRhjQ9MZ7Ea8
 5XuV/k4FOHG33FT/qw+kwckwijXpqofgDt9rTxneEQ82JCyvdeohnR2S8xffpK4gb/1Sp65fKjy
 6NLpJAZa0rwQHvB+LwOcdhZuimdn+MTO8H7s9FY7zDXUsDE/6CR6n4GNpgsLQMqQHRrep4vLDwA
 5riX8zU4v
X-Received: by 2002:a05:6000:2385:b0:497:9e2a:b1e with SMTP id
 ffacd0b85a97d-4abb36787a4mr78754079f8f.9.1796199047053; 
 Wed, 02 Dec 2026 00:10:47 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:70ee:b799:4e14:5156?
 ([2a01:e0a:106d:1080:70ee:b799:4e14:5156])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c340df4sm85901416f8f.55.2026.12.02.00.10.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:10:46 -0800 (PST)
Message-ID: <fd93b20d-36ec-4105-8e99-6f0e9f528cc4@linaro.org>
Date: Wed, 2 Dec 2026 09:10:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v5 02/12] dt-bindings: phy: amlogic: document the Amlogic
 Meson HDMI TX PHY
To: Rob Herring <robh@kernel.org>, Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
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
References: <20261127-meson-drm-create-hdmitx-phy-v5-0-88c43eb95468@aliel.fr>
 <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>
 <20261130143715.GA412731-robh@kernel.org>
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
In-Reply-To: <20261130143715.GA412731-robh@kernel.org>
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

On 11/30/26 15:37, Rob Herring wrote:
> On Fri, Nov 27, 2026 at 04:27:03PM +0100, Ronald Claveau wrote:
>> Add a YAML binding for the HDMI TX PHY found on Amlogic Meson SoCs.
>> It covers the GXBB, GXL and G12A variants, which are described by
>> their own compatible strings:
>>
>>    - amlogic,meson-gxbb-hdmi-tx-phy
>>    - amlogic,meson-gxl-hdmi-tx-phy
>>    - amlogic,meson-g12a-hdmi-tx-phy
>>
>> The PHY is a child of the HHI system controller.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>> ---
>>   .../bindings/phy/amlogic,meson-hdmi-tx-phy.yaml    | 33 ++++++++++++++++++++++
>>   1 file changed, 33 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
>> new file mode 100644
>> index 000000000000..c5dd1036c375
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
>> @@ -0,0 +1,33 @@
>> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Amlogic HDMI TX PHY
>> +
>> +maintainers:
>> +  - Ronald Claveau <linux-kernel-dev@aliel.fr>
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - amlogic,meson-gxbb-hdmi-tx-phy
>> +      - amlogic,meson-gxl-hdmi-tx-phy
>> +      - amlogic,meson-g12a-hdmi-tx-phy
>> +
>> +  "#phy-cells":
>> +    const: 0
> 
> You have no resources here. Make the parent node the phy provider. You
> can use a auxillary device if you need a separate driver.

There's already an analog DSI PHY phy provided by HHI as a subnode.

> 
> Rob

