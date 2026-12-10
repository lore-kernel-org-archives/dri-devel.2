Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34CE606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:43:59 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60F9E1129F7;
	Thu, 10 Dec 2026 11:43:59 +0000 (UTC)
Received: from bg1.exmail.qq.com (bg1.exmail.qq.com [114.132.67.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEFD310E87E
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 11:43:57 +0000 (UTC)
X-QQ-mid: esmtpsz10t1796903017t7d9287ce
X-QQ-Originating-IP: UWBdos/nlNJSXvl2wSnkfkTTEDaWQrJ/m3x4/Z1hayQ=
Received: from [127.0.0.1] ( [180.159.160.209])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 10 Dec 2026 19:43:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13464666976083004731
EX-QQ-RecipientCnt: 32
Message-ID: <33BEAC2641A440DC+ecaacc1f-d13f-4fea-b6b5-2bbc79135190@radxa.com>
Date: Thu, 10 Dec 2026 19:43:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] arm64: dts: qcom: sc8280xp: add Radxa Dragon Q8B
To: Christopher Obbard <chris.obbard@oss.qualcomm.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Bartosz Golaszewski
 <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-gpio@vger.kernel.org, Stephen Chen <stephen@radxa.com>,
 Junhao Xie <bigfoot@radxa.com>, dragon@radxa.com,
 Daniele Briguglio <hello@superkali.me>
References: <20261029-q8b-dts-v4-0-e8e7438f5545@radxa.com>
 <20261029-q8b-dts-v4-3-e8e7438f5545@radxa.com>
 <179581156894.3905807.15541615145912093878.b4-review@b4>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <179581156894.3905807.15541615145912093878.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MGJGmSOirBlJzFzu0ArF+s1Nec6QfQJXNR6/sxFZQvj9q6hSKSGu/soB
 QXiR7hQzVaVCbnApLbpFO4UD6nMbc+fsbuI9Qkp50Vh30Ue3tkdoYtCJ+EkXJ4jBLgjqMzg
 nx8yvGiLvANkagXfseIsHsEYA79we4sUKTShPB/R+trwwC4oNW3RqX6wDXmSDx1+A18ySOI
 UpjAXaBv/jMfyP3imb1EbNqeOBxw6SKtuR2qEUPj7uphsfxEfNCgMl88ev6YcQ04QWy+3TQ
 SglgYiQOkD95rKHnEtCGjF3bsjoWHOYKsz1YXX9vsM7w/x6osKRNC42+AwF7rJoWWikZLWJ
 tRi38FPLwAhU8IO2SwHrCwnK25CYb8yvNI6kuuXCBEWTWpBol8qZAyxTXqC5AIXWXEwfmlW
 7ghZTCTQe82G8B6OvYSDsWu6/d+HDe5gC2Zr6mDuz0PTozIRIQx0QJN+qV6CXVzw1uWJwKv
 xixFM1JOvTxxOQyWpwyr851SHPbRjGk0forN4E7ZRG3HKK5Wy2QN4+tuLVe16y+WMV3XMe4
 R4A3D/ZqHRiZtHKfT7RJQUr6fTtqxQvkHGLrz42oN0LzTe0f021xDRWRKDftTLYM5f6nvuc
 jDhzCUmcQKO/xrj3UC6OhYthZyhllWIpYxYXw/zXeXgF0tilQ4TnaVD10cR1TCoA8Tc9v4k
 Q/FusEjw/IPUfEf7ESxH2DBhYeI6gGJzgPrn+PdbFxLAKBglaWGiC185o4CwTjWEcjXmKxA
 yVXQ97ukMiDJvtgFjuuBhyVVoTuRXmpzKLlo4JLvnXJTljpH2e73P4JLTJPgwUy3keCLNaF
 0X+brFnBTK3UsBVLz2cUddtKPjVWb34hGQk4D54j3rTzIIh6r2FIx9OZ5VFOAfZb1UIZXcR
 7IWTU8iKPCl3Tm1MBtFB/IaRB/l0HqaPB+QXFBsv0hV7NKigvZeI075vjC5hza3PXxzjZ0I
 hWIq6cheSMDGP6NviQxY2tuvkIs/KHRBgbHjbv1vDMCpZoExJ4HPmtqoQQsSZmmQ6+EX4NB
 sT2dWJwXw/rx/CwRMpDLb1MEngy1A=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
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
Reply-To: sophon@radxa.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/2026 4:32 AM, Christopher Obbard wrote:
>> Add initial device tree support for the Radxa Dragon Q8B,
>> a single-board computer based on the Qualcomm Snapdragon 8cx Gen 3
>> SC8280XP platform.
>>
>> Describe the following hardware:
>>
>> - UFS and microSD storage
>> - Two M.2 M-key PCIe connectors
>> - An M.2 E-key connector for Wi-Fi and Bluetooth
>> - The TC9563 (QPS615) PCIe switch and its downstream topology
>> - Two USB-C ports with DisplayPort alternate mode
>> - USB Type-A ports
>> - HDMI 2.1 output through the Chrontel CH7218A bridge
>> - WCD9385 headset audio
>> - GPU, video, ADSP and CDSP remote processors
>> - RTC, EEPROM, thermal sensors and the 40-pin expansion header
>>
>> Co-developed-by: Stephen Chen <stephen@radxa.com>
>> Signed-off-by: Stephen Chen <stephen@radxa.com>
>> Co-developed-by: Junhao Xie <bigfoot@radxa.com>
>> Signed-off-by: Junhao Xie <bigfoot@radxa.com>
>> Tested-by: Daniele Briguglio <hello@superkali.me>
>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>
>> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
>> index 88230c4e00ea9..cab70c36e420b 100644
>> --- a/arch/arm64/boot/dts/qcom/Makefile
>> +++ b/arch/arm64/boot/dts/qcom/Makefile
>> @@ -335,6 +335,8 @@ sc8280xp-microsoft-arcata-el2-dtbs	:= sc8280xp-microsoft-arcata.dtb sc8280xp-el2
>>   dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-arcata.dtb sc8280xp-microsoft-arcata-el2.dtb
>>   sc8280xp-microsoft-blackrock-el2-dtbs	:= sc8280xp-microsoft-blackrock.dtb sc8280xp-el2.dtbo
>>   dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-blackrock.dtb sc8280xp-microsoft-blackrock-el2.dtb
>> +sc8280xp-radxa-dragon-q8b-el2-dtbs	:= sc8280xp-radxa-dragon-q8b.dtb sc8280xp-el2.dtbo
>> +dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-radxa-dragon-q8b.dtb sc8280xp-radxa-dragon-q8b-el2.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)	+= sda660-inforce-ifc6560.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-lenovo-tbx605f.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-motorola-ali.dtb
>> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragon-q8b.dts b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragon-q8b.dts
>> new file mode 100644
>> index 0000000000000..e0fae337ab667
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragon-q8b.dts
>> @@ -0,0 +1,2053 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) 2026 Radxa Computer (Shenzhen) Co., Ltd.
>> + */
>> +
>> +/dts-v1/;
>> +
>> +#include <dt-bindings/gpio/gpio.h>
>> +#include <dt-bindings/leds/common.h>
>> +#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>> +
>> +#include "sc8280xp.dtsi"
>> +#include "sc8280xp-pmics.dtsi"
>> +
>> +/delete-node/ &pil_video_mem;
>> +/delete-node/ &pil_nsp1_mem;
>> +/delete-node/ &remoteproc_nsp1;
>> +
>> +/ {
>> +	model = "Radxa Dragon Q8B";
>> +	compatible = "radxa,dragon-q8b", "qcom,sc8280xp";
>> +	chassis-type = "embedded";
>> +
>> +	aliases {
>> +		serial0 = &uart17;
>> +		serial1 = &uart2;
>> +	};
> 
> It would be good to include stdout-path so that userspace knows the
> default serial console.
> 

I believe that would slow down the boot process even when the serial 
console is not needed.

-- 
Best regards,
Xilin Wu <sophon@radxa.com>
