Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E9F606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=PsP9vLjW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C622210F39E;
	Fri, 25 Dec 2026 09:35:24 +0000 (UTC)
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63D5510E24D
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com; 
 s=2016050301;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
 References:To:Subject:MIME-Version:Date:Message-ID:Cc;
 bh=bnfF9NGpXLz8/dvV095KTX75h7XPNk+C9sSQnGKmvvc=; b=PsP9vLjWPKeX+djTUC8OS7nKpP
 zdDpBIepIg5F9BqA/g+Pg9es7uN8J8e27TO5JXuSCSO/oZZTrC+fKW8YoFbchaTH3ttnG1ES/NHUH
 Stja2CDos37SruHKNXr70eFgyK/1oK15NQBjCt+/PpLnnqoQxpnU0Zl5SiVLN1HPK1KY=;
Received: from [2a00:23c8:5aa4:901:2011:13a3:8c88:a057]
 by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (Exim 4.100.3 (FreeBSD)) (envelope-from <dieselnutjob@tuxtab.com>)
 id 1xgQCz-00000000Dol-3p2Y; Wed, 23 Dec 2026 17:33:01 +0000
Message-ID: <099a18c3-2fcd-4fa6-b3fe-17defee0e85f@tuxtab.com>
Date: Wed, 23 Dec 2026 17:32:55 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 5/7] dt-bindings: iio: accel: Add MEMSIC MXC4005
 and MXC6655
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 David Lechner <dlechner@baylibre.com>, Heiko Stuebner <heiko@sntech.de>,
 Jagan Teki <jagan@edgeble.ai>, Jessica Zhang <jesszhan0024@gmail.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
References: <5cf7137f-7ff2-4476-b715-8d4ff0e23a99@tuxtab.com>
 <zLDeZOZ-Q8WcuO_e9__rhg@sntech.de>
 <80106852-1f82-4b0a-9ca1-11739d759a37@tuxtab.com>
 <20261223163938.75bda5aa@jic23-hlaptop>
Content-Language: en-GB
From: Philip Christian <dieselnutjob@tuxtab.com>
In-Reply-To: <20261223163938.75bda5aa@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

Hi all, looping the lists back in as requested.

For v2, Jonathan asked for vdd-supply to be required in the new
memsic,mxc4005 binding. There are two in-tree users:-

  - px30-pp1516.dtsi (MXC4005): Heiko has confirmed the supply is
    vcc_1v8, so v2 will add a patch for that board.

  - rk3566-higole-f8r.dts (MXC6655, new in this series): I have no
    schematics, and the vendor device tree gives no supply for the
    sensor, so I can't say for certain which rail feeds VDD.

What I can show is that the sensor's I2C bus runs at 1.8 V:-

  1. the vendor device tree puts I2C5 on GPIO3_B3/B4 (i2c5m0-xfer);
  2. the RK3566 datasheet puts those pins in the VCCIO5 domain;
  3. the vendor device tree and boot log give VCCIO5 as vcc_1v8.

The MXC6655 datasheet allows a VDD of 1.62-3.6 V and requires the
I2C level to be no higher than VDD. That fits either 1.8 V or 3.3 V
for VDD. Both candidate rails are always-on.

For the Higole F8R, I can see three options:-

  a) vdd-supply = <&vcc_1v8>, with a comment that this is inferred from
     the bus voltage, not taken from schematics;
  b) Jonathan's suggestion: a regulator-fixed node, with a comment that
     the real rail is not 100% certain;
  c) keep vdd-supply optional in the binding.

Which would folks prefer? I lean towards (a), because it points at a
real rail on the board rather than a node that describes no hardware.
I'm happy to do whichever maintainers think is right.

To address some other comments about the series that I hadn't signed 
with my full name, I'm happy to do that for V2 so that problem will also 
go away.

Thanks,
Philip

On 23/12/2026 16:39, Jonathan Cameron wrote:
> On Tue, 22 Dec 2026 18:32:19 +0000
> Philip Christian <dieselnutjob@tuxtab.com> wrote:
> 
>> Hi Jonathan,
>>
>> So now I have a slightly different problem.
>>
>> As Heiko has replied back about px30-pp1516.dtsi, I could now set
>> vdd-supply to be required in mxc4005, and then set vdd-supply =
>> <&vcc_1v8> in px30-pp1516.dtsi and px30-pp1516 will then be fine.
>>
>> Concerning the Higole F8R I have no certain way to know whether the
>> accelerometer is supplied 1.8 or 3.3V because the original vendor DTB
>> doesn't specify it. The chip data sheet says Min 1.62V, typical 1.8V and
>> max 3.6V, but it also says that the I2C bus must not be a higher voltage
>> than the chip supply.
>>
>> I can only infer that it runs from 1.8V in the F8R as well because:-
>> 1. the vendor DTB says that it uses pins GPIO3_B3/B4 for I²C5 (i2c5m0-xfer)
>> 2. According to the RK3566 datasheet those pins belong to VCCIO5.
>> 3. The vendor DTB and boot log says that VCCIO5 runs at 1.8 V (vcc_1v8).
>>
>> It's the best that I can do without schematics which I don't have.
>>
>> Are you happy for me to also put vdd-supply = <&vcc_1v8> in the Higole
>> F8R dtsi and document how I inferred that?
> If it's always on, maybe add a fixed power supply to the dt with a note
> saying we don't know what it is.
> 
> In general keep this discussion on list rather that private.
> That provides all the context to anyone else reviewing the driver.
> 
> In this particular case we would want the devicetree maintainers viewpoint
> on how we should resolve this.
> 
> Thanks,
> 
> Jonathan
> 
>>
>> thanks, Philip
>>
>> On 22/12/2026 14:00, Heiko Stübner wrote:
>>> Hi Philip,
>>>
>>> Am Dienstag, 22. Dezember 2026, 12:43:21 Mitteleuropäische Normalzeit schrieb Philip Christian:
>>>> Hello Heiko,
>>>>
>>>> Apologies if this arrives twice. I have had some mail problems (my
>>>> server shares a subnet with someone else's that got listed by
>>>> Spamhaus), so I'm not sure my earlier message reached you.
>>>>
>>>> I'm also new to submitting kernel patches, so please bear with me if
>>>> I get the process wrong.
>>>>
>>>> My series moves memsic,mxc4005 and memsic,mxc6655 out of
>>>> trivial-devices.yaml into a dedicated binding
>>>> (Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml), and
>>>> for v2 Jonathan has asked for vdd-supply to be required.
>>>>
>>>> arch/arm64/boot/dts/rockchip/px30-pp1516.dtsi is the only other in-tree
>>>> user (accel@15), and it has no supply property. Do you happen to know
>>>> which regulator feeds the MXC4005 VDD pin on that board?
>>>>
>>>> If you can confirm the rail, I'd be happy to include a patch adding
>>>> vdd-supply to px30-pp1516.dtsi, so that the new binding can require it
>>>> without a dtbs_check regression.
>>>
>>> vcc_1v8 is the correct supply  for the MXC4005 on pp1516.
>>> And thanks in advance for including that :-)
>>>
>>>
>>> Heiko
>>>
>>>
>>>    
>>
> 

