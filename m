Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CBA606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=mhaooTZ/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0F05112AAA;
	Wed, 16 Dec 2026 16:28:08 +0000 (UTC)
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazon11011041.outbound.protection.outlook.com [52.101.70.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0FEC10EDE2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:28:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pfQlJxwXSQCO/nQPDE/QXXVMP2pqNV58k08Aee2ExLJTQ75fon1cW+6uIg1pBR9sA4fPFFmPKTCGCZe1f58ZMILyFMqlqHGuzyTmbIvYPPPsimETJrPwK6EEIyVbV1F/fzszm5X6c6LUolxhcJQVg/RmfvV5nnxeXIzJ9+sdbW95vPQWavAEFCXPfdO/v2UYgqK8ROsW62HmUXWNo8q9edpu2M3I2e+RQL9utJ+kzc17mHBYOn8vC2AOccKKDCvXeJKgBBimsWvOCnEqVtG6lVgziFS9Ktjod/nX3r6nZcuuor9leLlCakc6oTvj2FadB6b9Snd8O/KEpfZToMBRDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LBaXKtq5c5uxH6EoBzcOc4thNNeqIvlsBxL2dc9sO8Q=;
 b=wMmaE7U9jKgHiEZrD1Mt241IBsjnKd+/b8jusHnbMWV597meIcszDuAnTTLhNAeKjXWlESGvEuG0QWX4x/73/8D9gHIGwj8F8MrabB7PDMW0cL+DzR2G3T+jOgZgl51+ZwFwShmYgfgU2RoAhm6bQukGdLxcL3Aa46yvluwGvQ/H0uKfb3X+nt2betFgcJVXoSQz9lVm9dL5jcyK1rwIVXDKMb/4j7vYsiu40AWskbdzfnGZQwSnMEnUrZDZEqO8OsZhu1RBGRdsDVQsc/CXwcqiDdm516VOVUXrK4l9YNzfKZDkXoSqkSIN03U2rslU3wjUnZu4kHlkhYfdn/CG0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LBaXKtq5c5uxH6EoBzcOc4thNNeqIvlsBxL2dc9sO8Q=;
 b=mhaooTZ/7oGUtsrjYgF8uGme9xOKL0vXNFyMGU2S1oMim9CX3zkUvpmRmsjkPj7mmXBGxWsDhGZJC72F0KWPeqZkyR+T4j+v9dhxH4Nr3gmzXxottbY47a8N/+vSrouBUlWA2R0LYtx9f3D3T8eUJaVE2gBx2g2G81LFpCWBsqyqw0MQlMYpCHwjYFKh5JlMnEqVPqbLjSDuCTyASu1NgYqj1kBcTZRHl3iRbepOJmrl0D4ZxrpeZVlYMRcEdrEshbCkPb6kepzja7LXHkAByuCDO98GY+U5HGS9UgscpKhtwFxfG1ws0qiT61JEVwQ+Qi0hkirjixShxdltKB8W7Q==
Received: from AS4P195CA0027.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5d6::16)
 by AM0PR10MB3266.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:183::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 16:27:54 +0000
Received: from AM2PEPF00070CF8.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d6:cafe::47) by AS4P195CA0027.outlook.office365.com
 (2603:10a6:20b:5d6::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:27:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM2PEPF00070CF8.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:27:53 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 17:29:28 +0100
Received: from [10.252.17.104] (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 17:27:51 +0100
Message-ID: <6c9a9a78-efb2-462d-83ac-459335fab323@foss.st.com>
Date: Wed, 16 Dec 2026 17:27:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/11] dt-bindings: iio: adc: add stm32mp2 mdf filter
To: Conor Dooley <conor@kernel.org>
CC: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy
 Shevchenko" <andy@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 "Sumit Semwal" <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, "Arnaud
 Pouliquen" <arnaud.pouliquen@foss.st.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Fabrice Gasnier
 <fabrice.gasnier@foss.st.com>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-sound@vger.kernel.org>
References: <20261118-upstream_mdf_v2-v2-0-7939d3c3720a@foss.st.com>
 <20261118-upstream_mdf_v2-v2-1-7939d3c3720a@foss.st.com>
 <20261123-barbecue-trickily-4ae8d9f01b3d@spud>
 <a11d734e-3c08-405b-86ac-96cc10bd6a34@foss.st.com>
 <20261203-acuteness-front-db9dccc3746e@spud>
Content-Language: en-US
From: Olivier MOYSAN <olivier.moysan@foss.st.com>
In-Reply-To: <20261203-acuteness-front-db9dccc3746e@spud>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF8:EE_|AM0PR10MB3266:EE_
X-MS-Office365-Filtering-Correlation-Id: 63a580f2-adc0-40ed-4fbc-08df5b91892d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|7416014|376014|1800799024|56012099006|4143699003|11063799006|261009223027099003|6133799003|3023799007|13003099007|22082099003|18002099003|261022075727099003|261022105027099003|261022113327099003|261028144727099003|261021135927099003|261026121527099003|261021123027099003|261102123227099003|261022115727099003|261021130227099003|261021121427099003|261026130827099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: /ow6fsDWfQln3btKycldSPWrG6IRkwT/dFx5r3TZNRUhBly7Wwvjz8r+pTeBBCB1YS5CxfMbOuZn5hyqF3iAkjnj4bbzrF7bgmEoywwkOEaiSZ/AXJznuSzWggnksoFxEtlRpyJfPY4ozDH9SBNTTJQO+8yZhLTbWBlu62zdKG8TbPx9q+fmjV6GryvccLDtr0umURSihNAcelMb2JZ4tWWAXhoqSpgY7YXRM4cbROwtGr8Q2Z1cS5bIQEz2izzhF0uehfdw2uyz10F4wuihlHe1Tbn9zBGKHj0f1S74kcAfQOjY9T30nMos9RIUfgnBXuirzww7SdiCa8jsYzHwlH03YxzC1bDeXHSOqT3DCTnXG+Sk+nWyG39AC6tJsulh6FByapTi3aaCSHlP8Kdu7EWexiDeHdL8wYheDlid5gKys+GqcQ+TTjwYxhF2cnhtC4d24PeSGHOs+V5x3NXtP2ylRFlkkJLWpquO13W4eRPFBZnI3O5IMjCOCNgpNqHXMvmxHFCvtWUj8ilWWYF0A9nlLf//gG6RthFIyWEVLW2vvi+99XXThD2oMCgxsoEld//B0UG5pKe4mDEfP8tQmf0G03qOpTXG11On8W/5JbR2UVq65Clsd42zqSbNazFIuAHeebzfiXlzuHAIbic8lw==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(7416014)(376014)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(3023799007)(13003099007)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261022113327099003)(261028144727099003)(261021135927099003)(261026121527099003)(261021123027099003)(261102123227099003)(261022115727099003)(261021130227099003)(261021121427099003)(261026130827099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xY45mU8VIGPoGLlIm2PsW7qb4Uw3/bBA4SIQTumS9/4Q+UXx0LuonSZpl2tCl6aZt5e6l4BZ4BxIrzVvw/fA1gVlLCOT1KgGAkHKIfOHGwDY77IEGtQxud0GNL8ZJIhrRifDXzZssQDR/kVOk1h9AwluVfQlEq+XPbmKXKfoJRp+ZfVUIgUpVJg8zRIEouV1OMsJPqfSl3XufeWV58VxU08Q1hai9H29dsLgJHmxJrOQrkHBWSVaZqBG2I3aHHmF39q7FQbIO+FzIw/yMx1WrsNNl66FOtQCirpBOCbeSRICsRnTfbIm70wRo8Nru7iCgYbQrCInhMKNAV0BhSrODcAhip/Y28DdkVDeKdYuf7JbiPqjkt+9xFF/R2UV32Vpsph4NZSgvMd13az4TA95FQkU5hMIPYIsBA2FvpZ4V9FJ5Yu81mKB6UiAcXfH/Sj2
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:27:53.8935 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 63a580f2-adc0-40ed-4fbc-08df5b91892d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3266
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Connor,

On 12/3/26 18:07, Conor Dooley wrote:
> On Wed, Nov 25, 2026 at 04:58:22PM +0100, Olivier MOYSAN wrote:
>> Hi Conor,
>>
>> On 11/23/26 18:30, Conor Dooley wrote:
>>> With an eye to accepting something of this nature, rather than a rework,
>>> I have some initial questions before suggesting some remodeling of what
>>> is here.
>>>
>>> On Wed, Nov 18, 2026 at 04:17:46PM +0100, Olivier Moysan wrote:
>>>> Add bindings that describes STM32 MDF settings to support
>>>> digital filtering for Pulse Density Modulation (PDM) microphones
>>>> and analog sigma delta modulators, on STM32MP2 SoCs.
>>>>
>>>> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
>>>> ---
>>>>    .../bindings/iio/adc/st,stm32mp25-mdf.yaml         | 341 +++++++++++++++++++++
>>>>    1 file changed, 341 insertions(+)
>>>>
>>>> diff --git a/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
>>>> new file mode 100644
>>>> index 000000000000..e4925a38012d
>>>> --- /dev/null
>>>> +++ b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
>>>> @@ -0,0 +1,341 @@
>>>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>>>> +%YAML 1.2
>>>> +---
>>>> +$id: http://devicetree.org/schemas/iio/adc/st,stm32mp25-mdf.yaml#
>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>> +
>>>> +title: STMicroelectronics STM32 Multi-function Digital Filter (MDF) ADC
>>>> +
>>>> +maintainers:
>>>> +  - Olivier Moysan <olivier.moysan@foss.st.com>
>>>> +
>>>> +description: |
>>>> +  STM32 MDF ADC is a sigma delta analog-to-digital converter dedicated to
>>>> +  interface external sigma delta modulators to STM32 micro controllers.
>>>> +
>>>> +properties:
>>>> +  compatible:
>>>> +    enum:
>>>> +      - st,stm32mp23-mdf
>>>> +      - st,stm32mp25-mdf
>>>> +
>>>> +  reg:
>>>> +    minItems: 1
>>>> +    maxItems: 2
>>>> +
>>>> +  clocks:
>>>> +    maxItems: 1
>>>> +
>>>> +  "#clock-cells":
>>>> +    enum: [0, 1]
>>>> +
>>>> +  clock-output-names:
>>>> +    description: |
>>>> +      CCK0 and CCK1 are optional output clocks, which share the same clock frequency,
>>>> +      but can be gated independently to save power.
>>>> +    minItems: 1
>>>> +    items:
>>>> +      - enum: [cck0, cck1]
>>>> +      - const: cck1
>>>> +
>>>> +  "#address-cells":
>>>> +    const: 1
>>>> +
>>>> +  "#size-cells":
>>>> +    const: 1
>>>> +
>>>> +  ranges: true
>>>> +
>>>> +  resets:
>>>> +    maxItems: 1
>>>> +
>>>> +  access-controllers:
>>>> +    maxItems: 1
>>>> +
>>>> +  power-domains:
>>>> +    maxItems: 1
>>>> +
>>>> +  st,interleave:
>>>> +    description: |
>>>> +      Number of interleaved filters, starting from filter 0. For a value N,
>>>> +      filters 0 through N - 1 participate in interleaving. Their samples are
>>>> +      multiplexed into a single channel and retrieved through the device
>>>> +      associated with filter 0. Filters 1 through N - 1 must be enabled and
>>>> +      inherit their configuration from filter 0. If absent, interleaving is
>>>> +      disabled.
>>>> +    $ref: /schemas/types.yaml#/definitions/uint32
>>>> +    minimum: 2
>>>> +    maximum: 8
>>>> +
>>>> +required:
>>>> +  - compatible
>>>> +  - reg
>>>> +  - ranges
>>>> +  - clocks
>>>> +  - "#address-cells"
>>>> +  - "#size-cells"
>>>> +
>>>> +additionalProperties: false
>>>> +
>>>> +patternProperties:
>>>> +  "^sitf@[0-9]+$":
>>>> +    type: object
>>>> +    description: |
>>>> +      Serial interface configuration, managed by the MDF core. Pin control
>>>> +      states for the serial interface pins belong to the MDF parent node.
>>>> +
>>>> +    properties:
>>>> +      reg:
>>>> +        description: Specify the SITF serial interface instance
>>>> +        maxItems: 1
>>>> +
>>>> +      clocks:
>>>> +        description: |
>>>> +          Serial interface clock (optional depending on interface mode)
>>>> +        maxItems: 1
>>>> +
>>>> +      st,sitf-mode:
>>>> +        description: |
>>>> +          Select serial interface protocol
>>>> +          - spi: SPI mode
>>>> +          - lf_spi: low frequency SPI mode for low power applications
>>>> +        $ref: /schemas/types.yaml#/definitions/string
>>>> +        enum:
>>>> +          - spi
>>>> +          - lf_spi
>>>> +
>>>> +    required:
>>>> +      - reg
>>>> +      - st,sitf-mode
>>>> +
>>>> +    additionalProperties: false
>>>> +
>>>> +  "^filter@[0-9]+$":
>>>> +    type: object
>>>> +    description: Digital filter path child node
>>>> +
>>>> +    properties:
>>>> +      compatible:
>>>> +        enum:
>>>> +          - st,stm32mp25-mdf-dmic
>>>> +          - st,stm32mp25-mdf-adc
>>>
>>> These two compatibles don't represent different hardware, just different
>>> roles from the same hardware, right?
>>>
>>
>> Yes, both compatibles refer to the same MDF filter hardware. They
>> distinguish two uses of that filter: IIO data acquisition and digital
>> microphone audio capture through ASoC framework.
> 
> Different compatibles for the same hardware for different use cases like
> this is not something we permit. Seems like you should be able to
> differentiate use case based on whether you have dai or iio properties
> in the node. The main iio or w/e driver should be able to set the kernel
> up to deal with whether not the iio or asoc code paths should be taken
> without probing individual drivers from DT for each node. On top of
> that, compatibles for channels like this isn't something we want either.
> 

Ok. The #sound-dai-cells property is mandatory in audio use case, to 
declare the node as a DAI. I think, that this property can be used to 
discriminate between audio and analog UC.

>>
>>>> +
>>>> +      reg:
>>>> +        description: Specify the MDF filter instance
>>>> +        maxItems: 1
> 
> I also wonder if this reg property is implemented incorrectly.
> It feels like this should be size cells of 0, address cells of 1, to
> match the numbering in the documentation. Binning compatibles for these
> nodes, and therefore not actually probing a mmio driver based on them,
> means the driver could translate a 1 into whatever offset that actually
> represents.
> It's the same for the SITFs too. Numbers matching the docs are also much
> more natural for anyone actually implementing something using this
> binding, rather than having to look at the register map to figure out
> what the right reg entry is for the setup they have.
> 

SITFs and filters both use hardware indices from 0 to 7.
I wonder how to preserve this numbering without duplicating unit-addresses.
Would separate sitfs and filters container nodes be acceptable ?
Or may I keep current binding ?

Something like:
     sitf {
         #address-cells = <1>;
         #size-cells = <0>;

         sitf0: sitf@0 {
         }
     }

     filters {
         #address-cells = <1>;
         #size-cells = <0>;

         filter0: filter@0 {
         }
     }

>>>> +
>>>> +      interrupts:
>>>> +        maxItems: 1
>>>> +
>>>> +      dmas:
>>>> +        maxItems: 1
>>>> +
>>>> +      dma-names:
>>>> +        items:
>>>> +          - const: rx
>>>> +
>>>> +      "#io-channel-cells":
>>>> +        const: 1
>>>> +
>>>> +      '#address-cells':
>>>> +        const: 1
>>>> +
>>>> +      '#size-cells':
>>>> +        const: 0
>>>> +
>>>> +      st,cic-mode:
>>>> +        description: |
>>>> +          Cascaded-integrator-comb (CIC) filter configuration
>>>> +          - 0: MCIC & ACIC filters in FastSinc mode
>>>> +          - [1-3]: MCIC & ACIC filters in Sinc mode order 1 to 3
>>>> +          - [4-5]: Single CIC filter in Sinc mode order 4 to 5
>>>> +          For audio purpose it is recommended to use CIC Sinc4 or Sinc5
>>>> +          This property is mandatory for filter 0 or filters not used in interleave mode.
>>>> +        $ref: /schemas/types.yaml#/definitions/uint32
>>>> +        minimum: 0
>>>> +        maximum: 5
>>>> +
>>>> +      st,delay:
>>>> +        description: Filter delay in samples
>>>> +        $ref: /schemas/types.yaml#/definitions/uint32
>>>> +        maximum: 127
>>>> +
>>>> +      st,rs-filter-bypass:
>>>> +        description: Bypass RSFLT reshaping filter.
>>>> +        $ref: /schemas/types.yaml#/definitions/flag
>>>> +
>>>> +      st,hpf-filter-cutoff-bp:
>>>> +        description: |
>>>> +          High Pass Filter (HPF) cut-off frequency expressed as a fraction of the PCM sampling rate.
>>>> +          Cut-off frequency = st,hpf-filter-cutoff-bp x Fpcm / 10000.
>>>> +          If this property is not defined the HPF is disabled.
>>>> +        enum: [625, 1250, 2500, 9500]
>>>> +
>>>> +      st,sync:
>>>> +        description:
>>>> +          Synchronize to another filter.
>>>> +          Must contain the phandle of the filter providing the synchronization.
>>>> +        allOf:
>>>> +          - $ref: /schemas/types.yaml#/definitions/phandle-array
>>>> +          - maxItems: 1
>>>> +
>>>
>>>> +      st,sitf:
>>>> +        $ref: /schemas/types.yaml#/definitions/phandle-array
>>>> +        items:
>>>> +          - items:
>>>> +              - description: Phandle of the serial interface connected to the digital filter
>>>> +              - description: |
>>>> +                  The phandle's argument selects the bitstream on the falling or rising edge
>>>> +                  of the serial interface clock:
>>>> +                  - 0: rising edge
>>>> +                  - 1: falling edge
>>>> +                enum: [0, 1]
>>>> +                default: 0
>>>> +        description:
>>>> +          Should be phandle/bitstream pair.
>>>
>>> Can this ever be more than a single phandle?
>>>
>>
>> Each MDF filter selects a single bitstream from one serial interface. The
>> property contains only one phandle plus one argument that selects the rising
>> or falling clock edge.
> 
> How does this differ from what the channels property is doing? I don't
> understand what the channel property actually represents, since this
> seems to be pointing at the mdf input that this filter uses.
> 

In audio mode, the channel node mainly provides an optional label and 
settling time. I plan to remove the explicit IIO provider/consumer link 
from the DT. I wonder whether the channel node should also be removed, 
as its purpose may indeed be confusing. For audio, perhaps a default 
settling time could be hard coded instead.

>>
>>>> +
>>>> +      mdf-dai:
>>>> +        type: object
>>>> +        description: Audio interface for the MDF filter
>>>> +
>>>> +        properties:
>>>> +          compatible:
>>>> +            const: st,stm32mp25-mdf-dai
> 
> The "mdf-dai" node doesn't seem like it actually even represents a
> device and exists just as another convenience for probing a linux driver.
> 

Yes, the mdf-dai node does not represent a real hardware.
I will remove the st,stm32mp25-mdf-dai compatible and move audio 
properties (e.g. #sound-dai-cells) and audio graph port to the filter node.
This should not avoid to preserve the IIO/ASoC driver separation.

>>>> +
>>>> +          "#sound-dai-cells":
>>>> +            const: 0
>>>> +
>>>> +          io-channels:
>>>> +            description:
>>>> +              From common IIO binding. Used to pipe external sigma delta
>>>> +              modulator or internal ADC output to MDF channel.
> 
> Especially if the example is accurate and this just points to its own
> parent node...
> 

Currently in audio mode, io-channels property allows the AMDF driver to 
retrieve the filter’s IIO device and its IIO channel. AMDF driver uses 
the IIO consumer APIs to configure the sampling rate, control 
acquisition and set the buffer watermark.
An IIO device is associated with each filter to share the acquisition 
control between analog and audio use cases. (DMA management ...)

I think that an internal IIO mapping could replace the self-referencing 
io-channels property while retaining the existing consumer APIs.

>>>> +
>>>> +          power-domains:
>>>> +            maxItems: 1
>>>> +
>>>> +          port:
>>>> +            $ref: /schemas/sound/audio-graph-port.yaml#
>>>> +            unevaluatedProperties: false
>>>> +
>>>> +        required:
>>>> +          - compatible
>>>> +          - "#sound-dai-cells"
>>>> +          - io-channels
>>>> +
>>>> +        additionalProperties: false
>>>> +
>>>> +    required:
>>>> +      - compatible
>>>> +      - reg
>>>> +      - interrupts
>>>> +      - dmas
>>>> +      - dma-names
>>>> +      - "#io-channel-cells"
>>>> +      - "#address-cells"
>>>> +      - "#size-cells"
>>>> +      - st,sitf
>>>> +
>>>> +    patternProperties:
>>>> +      "^channel@([0-7])$":
>>>> +        type: object
>>>> +        $ref: adc.yaml
>>>> +        description: Represents the external channel which is connected to the MDF.
>>>> +
>>>> +        properties:
>>>> +          reg:
>>>> +            maximum: 7
>>>> +
>>>> +          io-backends:
>>>> +            description:
>>>> +              Used to pipe external sigma delta modulator or internal ADC backend to MDF
>>>> +              channel.
>>>> +            maxItems: 1
>>>> +
>>>> +        required:
>>>> +          - reg
>>>> +
>>>> +        unevaluatedProperties: false
>>>> +
>>>> +    allOf:
>>>> +      - if:
>>>> +          properties:
>>>> +            compatible:
>>>> +              contains:
>>>> +                const: st,stm32mp25-mdf-adc
>>>> +
>>>> +        then:
>>>> +          patternProperties:
>>>> +            "^channel@[0-7]$":
>>>> +              required:
>>>> +                - io-backends
>>>> +          properties:
>>>> +            mdf-dai: false
>>>> +
>>>> +    unevaluatedProperties: false
>>>> +
>>>> +examples:
>>>> +  - |
>>>> +    #include <dt-bindings/clock/st,stm32mp25-rcc.h>
>>>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>>>> +    mdf1: filter@504d0000 {
>>>> +      compatible = "st,stm32mp25-mdf";
>>>> +      ranges = <0 0x504d0000 0x1000>;
>>>> +      reg = <0x504d0000 0x8>, <0x504d0ff0 0x10>;
>>>> +      #address-cells = <1>;
>>>> +      #size-cells = <1>;
>>>> +      clocks = <&rcc CK_KER_MDF1>;
>>>> +      #clock-cells = <1>;
>>>> +      clock-output-names = "cck0", "cck1";
>>>> +
>>>> +      sitf5: sitf@300 {
>>>> +        reg = <0x300 0x4>;
>>>> +        st,sitf-mode = "spi";
>>>> +        clocks = <&mdf1 0>;
>>>> +        assigned-clocks = <&mdf1 0>;
>>>> +        assigned-clock-rates = <2048000>;
>>>> +      };
>>>> +
>>>> +      filter0: filter@84 {
>>>> +        compatible = "st,stm32mp25-mdf-dmic";
>>>> +        reg = <0x84 0x70>;
>>>> +        #io-channel-cells = <1>;
>>>> +        interrupts = <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>;
>>>> +        dmas = <&hpdma 63 0x63 0x12 0>;
>>>> +        dma-names = "rx";
>>>> +        st,cic-mode = <5>;
>>>> +        st,sitf = <&sitf5 0>;
>>>> +        #address-cells = <1>;
>>>> +        #size-cells = <0>;
>>>> +
>>>> +        channel@0 {
>>>> +          reg = <0>;
>>>> +        };
>>>> +
>>>> +        mdf-dai {
>>>> +          compatible = "st,stm32mp25-mdf-dai";
>>>> +          #sound-dai-cells = <0>;
>>>> +          io-channels = <&filter0 0>;
>>>> +        };
>>>> +      };
>>>> +
>>>> +      filter@104 {
>>>> +        compatible = "st,stm32mp25-mdf-adc";
>>>> +        reg = <0x104 0x70>;
>>>> +        #io-channel-cells = <1>;
>>>> +        interrupts = <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>;
>>>> +        dmas = <&hpdma 64 0x63 0x12 0>;
>>>> +        dma-names = "rx";
>>>> +        st,cic-mode = <2>;
>>>> +        st,sitf = <&sitf5 1>;
>>>
>>> Is this a realistic example, with multiple devices connected to the same
>>> sitf? I assume it is technically possible, given what I have seen in the
>>> docs but would anyone do this in reality?
>>>
>>
>> Yes, sharing the same SITF clock and data line for stereo audio capture is a
>> realistic use case. The microphones drive the data line on opposite clock
>> edges, so two MDF filters can capture the two channels independently. This
>> use case is documented here:
>> https://wiki.st.com/stm32mpu/wiki/MDF_device_tree_configuration#MDF_audio_example
>>
>> What is probably not realistic in the example, is to mix audio and analog
>> use cases (through st,stm32mp25-mdf-dmic and st,stm32mp25-mdf-adc). This was
>> done to shorten the example. Maybe it would be worth splitting the audio and
>> analog use cases.
> 
> Perhaps it would, wouldn't be a big change either so no harm in doing
> it.
> 
> Thanks,
> Conor.
> 

Regards
Olivier

>>>> +        #address-cells = <1>;
>>>> +        #size-cells = <0>;
>>>> +
>>>> +        channel@1 {
>>>> +          reg = <1>;
>>>> +          settling-time-us = <1000>;
>>>> +          io-backends = <&sd_adc1>;
>>>> +        };
>>>> +      };
>>>> +    };
>>>> +
>>>> +...
>>>>
>>>> -- 
>>>> 2.43.0
>>>>
>>

