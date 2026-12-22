Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5439606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NpR0ifEa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E06A10E46E;
	Tue, 22 Dec 2026 09:38:33 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013059.outbound.protection.outlook.com [52.101.72.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DBEB10EA6E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 09:38:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XQyOpNu9P0t/v3LxxMXRNN4fhiLJsWBgtIu9ECLNejN6FeEx5b36xyk0dVN9TsG+nb70Ly1/Q/KkOx3ri3SZ2xxf9aStEGNoIAkDVhs97+U+7t+NBjRCIDdW0NtGCHLvLED4ooD6TGRcKQqPLXtlSyXGoHlL6/sgv888GXpB19P9pCWfLAP+hgv16tIExCZAEax+speLVsSdlxW7feXlxb0SFufxD1K8jOnGXNygV4youmQ8w4OcxR5Qu+8afKoswQmnELpVj7SR9yPRy/LTWWUMNfOpEzCBZPzzWaGEtrjSAQXTH5ef/czhupBIW1+wrVwIh6y6ftOl5rOujwzZaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ff0ggbQJMtaSI04KbX0/z2X9r7VZt/gY731UG7GxZYo=;
 b=DseSwwr21i4gouTgHnsHEk1DIF/7WNZZtujggbQ+gACflh0U0LZKkRPtfMowLYlK2Q7HTef3uGf49DxzW0JMLbHa+UzqBrVFvkFg8GQvuwnoPsSDrUN0ErVPWsi1Sp7Ic4hmDiKkN+NqJPhme/4K0ZySWIgItRy9GnI0PMoVrNp/po0LH7K0yuhXz06s5gscP6glinlToAzX8m7QT8x1jFNHY9+UUBCaKW+NfDNnE9DHgZ/saDAYg08XWA8vlHQh9dZNoCA7H2RelalVrm/lrPm1bWpmBo0pQX8ukYxaapIrSOKKlVJ2TcqYXcmEBqVNps+LglDar18aW55WiROU1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ff0ggbQJMtaSI04KbX0/z2X9r7VZt/gY731UG7GxZYo=;
 b=NpR0ifEaCSO+h+JOftwGEcrFyC1XuxduwmSbBnm/FIL0VQIukAuk4RbBRNn6tOWRBSZ2mXw5n0AMI9B2d+ckS2sbhRuxGfGTxrPTQLEmEvX7rznJ3tvS8Qsjm1QbpetdWzwUMeS/iYbThKvgul2qMZJxCHE+jHZN2ATHeuDoqnbDa0nHE8MHLspassGBSHQ4axl99mJgw0eXrPg6rx4dtsHhENlX2imPpZjFy0C84RfdiJL9f+5g5KCX5bidihl1PRX9HCEDa6HoOi6Exl3qHlPYQ+PGg9bO9xe2NkE/ua5vhyHT3X803DnTlNUAQ/c52yjR6wHVWlCgp7WHIWTmvg==
Received: from DB9PR06CA0029.eurprd06.prod.outlook.com (2603:10a6:10:1db::34)
 by VI0PR10MB9635.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:325::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:38:19 +0000
Received: from DB1PEPF000509F8.eurprd02.prod.outlook.com
 (2603:10a6:10:1db:cafe::19) by DB9PR06CA0029.outlook.office365.com
 (2603:10a6:10:1db::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 09:38:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509F8.mail.protection.outlook.com (10.167.242.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 09:38:17 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 10:39:43 +0100
Received: from [10.252.20.222] (10.252.20.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 10:38:15 +0100
Message-ID: <c209f2d7-ea8c-41de-8fb7-583637a8e782@foss.st.com>
Date: Tue, 22 Dec 2026 10:38:14 +0100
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
 <6c9a9a78-efb2-462d-83ac-459335fab323@foss.st.com>
 <20261217-slip-perplexed-232c0536bfcd@spud>
Content-Language: en-US
From: Olivier MOYSAN <olivier.moysan@foss.st.com>
In-Reply-To: <20261217-slip-perplexed-232c0536bfcd@spud>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F8:EE_|VI0PR10MB9635:EE_
X-MS-Office365-Filtering-Correlation-Id: 26835582-e56a-4790-8628-08df600f4f16
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|261028144727099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261022115727099003|261009223027099003|261022113327099003|261026121527099003|261022075727099003|261021135927099003|261022105027099003|261021130227099003|261026140227099003|261026130827099003|6133799003|56012099006|11063799006|4143699003|5023799004|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: rN8oo/KIiFj3hdqhUEKQzGDA6lGN/dSMDg+xHi5yFuj5RSosUCidMqKGcxgWZsrQvM3Eu7fh2Tbba/b5qr1QEZujTge+wCurYfUCBniGk8cNkn3wDNx1L2BbCepeu9t8dOg3Xf8A9CTwRKzwETA0zjU8chbbEhleZjvKwIBMycT81tGGNCXPtrwBBEpBtERx1dl8MT162kobDiylslyFOBDjlIPsryKQ8eOwGsnjHDVlsPoMkLb+yP66y8BQ8XBCzxWoVksB0865bvoaMvWNhf13YkEIgPNCer8WX5cQ7Uoadyf+ZqkV2ff8C06/pZuiaW+oWk5dxqnBEbZTwUmmyUQR5MvOlYwL7KmqhK6zLPhqFguhdE0XlWQ5/FclDTXuCbSpZs+l0eaCTacEB5cJdcg6t3MmmDxnTMFFf/yWkLVcPoUTkAvydHToCdnwXQm1RzzUeXR4S/fKYDRBCcq7Mlp6w64jdPwFkejj5/8z5TICTIJHU//PSius85LF4PH2RdJoP+0VrUvp6cKNgyAMXHQZ2jgW6HPQhVBM/cw+D5kA3ufZGM7YxgizMYDpMBlQPrQP0CfuzK/RVLueJUUdwT9vENjbFQDZlePQowidqsg80n2XaTziEMEYuNmEx2JtxxJyFTMixM3TY5r6y/KAwg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022115727099003)(261009223027099003)(261022113327099003)(261026121527099003)(261022075727099003)(261021135927099003)(261022105027099003)(261021130227099003)(261026140227099003)(261026130827099003)(6133799003)(56012099006)(11063799006)(4143699003)(5023799004)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: e7vmTOYDDttdFW8qHUM29tw1HbeX6fP4T3x9TpdnD4NR95yVe9EXFm/xL/5OuZMe250h/dnQXs/CxBc4UwRRBko3HM0nLNoBGSNi1n+uTBIgWfzDP5JPkyJDCSfe6itr6Y1bh3O6Wrf5gdksi24Fr4p1jrxX73A/DPeXW1Y7TRzoO0SLSMugso8d5qmpRki+45jkgSs4ZLWZKxuuxGoRNsV0zlxeYBFj0CpzaKfTCL5IguRYgtioz/pcP8o03rZsTYVT1AINxqwIbW4nC7uaMTCVkta3aLni2xvS2O3XYBGJomwInA3rtL7dO5w988L+p3tV9CFPEcBowPs7KVvt6KoN6ZhkpMHG7Oy10JBfTBNsGv2CiWNJt6bWZqQSRANu/hxEcYFaoyS+dCFXH+TmyqxDfRY+zfLqeBN6h28oKNolGk2gZ31KjhLb2tZf2qIo
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:38:17.6330 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26835582-e56a-4790-8628-08df600f4f16
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9635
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

Hi Connor,

>>>>>> +patternProperties:
>>>>>> +  "^sitf@[0-9]+$":
>>>>>> +    type: object
>>>>>> +    description: |
>>>>>> +      Serial interface configuration, managed by the MDF core. Pin control
>>>>>> +      states for the serial interface pins belong to the MDF parent node.
>>>>>> +
>>>>>> +    properties:
>>>>>> +      reg:
>>>>>> +        description: Specify the SITF serial interface instance
>>>>>> +        maxItems: 1
>>>>>> +
>>>>>> +      clocks:
>>>>>> +        description: |
>>>>>> +          Serial interface clock (optional depending on interface mode)
>>>>>> +        maxItems: 1
>>>>>> +
>>>>>> +      st,sitf-mode:
>>>>>> +        description: |
>>>>>> +          Select serial interface protocol
>>>>>> +          - spi: SPI mode
>>>>>> +          - lf_spi: low frequency SPI mode for low power applications
>>>>>> +        $ref: /schemas/types.yaml#/definitions/string
>>>>>> +        enum:
>>>>>> +          - spi
>>>>>> +          - lf_spi
>>>>>> +
>>>>>> +    required:
>>>>>> +      - reg
>>>>>> +      - st,sitf-mode
>>>>>> +
>>>>>> +    additionalProperties: false
>>>>>> +
>>>>>> +  "^filter@[0-9]+$":
>>>>>> +    type: object
>>>>>> +    description: Digital filter path child node
>>>>>> +
>>>>>> +    properties:
>>>>>> +      compatible:
>>>>>> +        enum:
>>>>>> +          - st,stm32mp25-mdf-dmic
>>>>>> +          - st,stm32mp25-mdf-adc
>>>>>
>>>>> These two compatibles don't represent different hardware, just different
>>>>> roles from the same hardware, right?
>>>>>
>>>>
>>>> Yes, both compatibles refer to the same MDF filter hardware. They
>>>> distinguish two uses of that filter: IIO data acquisition and digital
>>>> microphone audio capture through ASoC framework.
>>>
>>> Different compatibles for the same hardware for different use cases like
>>> this is not something we permit. Seems like you should be able to
>>> differentiate use case based on whether you have dai or iio properties
>>> in the node. The main iio or w/e driver should be able to set the kernel
>>> up to deal with whether not the iio or asoc code paths should be taken
>>> without probing individual drivers from DT for each node. On top of
>>> that, compatibles for channels like this isn't something we want either.
>>>
>>
>> Ok. The #sound-dai-cells property is mandatory in audio use case, to declare
>> the node as a DAI. I think, that this property can be used to discriminate
>> between audio and analog UC.
>>
>>>>
>>>>>> +
>>>>>> +      reg:
>>>>>> +        description: Specify the MDF filter instance
>>>>>> +        maxItems: 1
>>>
>>> I also wonder if this reg property is implemented incorrectly.
>>> It feels like this should be size cells of 0, address cells of 1, to
>>> match the numbering in the documentation. Binning compatibles for these
>>> nodes, and therefore not actually probing a mmio driver based on them,
>>> means the driver could translate a 1 into whatever offset that actually
>>> represents.
>>> It's the same for the SITFs too. Numbers matching the docs are also much
>>> more natural for anyone actually implementing something using this
>>> binding, rather than having to look at the register map to figure out
>>> what the right reg entry is for the setup they have.
>>>
>>
>> SITFs and filters both use hardware indices from 0 to 7.
> 
> You're getting the short post-midnight reply, because I had intervals to
> do and ran out of time earlier...
> 
>> I wonder how to preserve this numbering without duplicating unit-addresses.
>> Would separate sitfs and filters container nodes be acceptable ?
>> Or may I keep current binding ?
> 
> tbh, I have never tested this, I would have assumed that sift@0 and
> fitler@0 were both okay but I guess not.
> 
>> Something like:
>>      sitf {
>>          #address-cells = <1>;
>>          #size-cells = <0>;
>>
>>          sitf0: sitf@0 {
>>          }
>>      }
>>
>>      filters {
>>          #address-cells = <1>;
>>          #size-cells = <0>;
>>
>>          filter0: filter@0 {
>>          }
>>      }
> 
> This looks okay to me.
> 
> 
>>>>>> +      st,sitf:
>>>>>> +        $ref: /schemas/types.yaml#/definitions/phandle-array
>>>>>> +        items:
>>>>>> +          - items:
>>>>>> +              - description: Phandle of the serial interface connected to the digital filter
>>>>>> +              - description: |
>>>>>> +                  The phandle's argument selects the bitstream on the falling or rising edge
>>>>>> +                  of the serial interface clock:
>>>>>> +                  - 0: rising edge
>>>>>> +                  - 1: falling edge
>>>>>> +                enum: [0, 1]
>>>>>> +                default: 0
>>>>>> +        description:
>>>>>> +          Should be phandle/bitstream pair.
>>>>>
>>>>> Can this ever be more than a single phandle?
>>>>>
>>>>
>>>> Each MDF filter selects a single bitstream from one serial interface. The
>>>> property contains only one phandle plus one argument that selects the rising
>>>> or falling clock edge.
>>>
>>> How does this differ from what the channels property is doing? I don't
>>> understand what the channel property actually represents, since this
>>> seems to be pointing at the mdf input that this filter uses.
>>>
>>
>> In audio mode, the channel node mainly provides an optional label and
>> settling time. I plan to remove the explicit IIO provider/consumer link from
>> the DT. I wonder whether the channel node should also be removed, as its
>> purpose may indeed be confusing. For audio, perhaps a default settling time
>> could be hard coded instead.
> 
> Could just name the "sitf"* node "channel" instead and import adc.yaml

 From a hardware perspective, it looks an interesting alternative, but I 
see some limitations:
A SITF can carry two independent bitstreams, so it represents two 
potential channels rather than a single one. The same interface would be 
represented by two nodes with redundant configuration.
The mux selects one bitstream to feed a filter. So a channel is more 
closely associated with a filter than with a SITF.
I left it unchanged for now. What do you think about this point?

> there directly? Although I note that filter/sitf run 0-9 and channel
> runs 0-7. The docs say there are 8 "DFLTx" and "SITFx". What are
> filter/sitf 8 and 9?
> 

Yes, 0–9 is too permissive for the current instance count. Changed to 0-7.

> *or filter node, depends on which this channel actually is - I think
> it's the sitf but not entirely sure...
> 
> Or the other option is just to import the two properties that you want
> (properties can be referenced individually, and I think label is
> globally available with just "label: true") without pretending that any
> part of this device is actually an adc?
> 
>>
>>>>
>>>>>> +
>>>>>> +      mdf-dai:
>>>>>> +        type: object
>>>>>> +        description: Audio interface for the MDF filter
>>>>>> +
>>>>>> +        properties:
>>>>>> +          compatible:
>>>>>> +            const: st,stm32mp25-mdf-dai
>>>
>>> The "mdf-dai" node doesn't seem like it actually even represents a
>>> device and exists just as another convenience for probing a linux driver.
>>>
>>
>> Yes, the mdf-dai node does not represent a real hardware.
>> I will remove the st,stm32mp25-mdf-dai compatible and move audio properties
>> (e.g. #sound-dai-cells) and audio graph port to the filter node.
>> This should not avoid to preserve the IIO/ASoC driver separation.
>>
>>>>>> +
>>>>>> +          "#sound-dai-cells":
>>>>>> +            const: 0
>>>>>> +
>>>>>> +          io-channels:
>>>>>> +            description:
>>>>>> +              From common IIO binding. Used to pipe external sigma delta
>>>>>> +              modulator or internal ADC output to MDF channel.
>>>
>>> Especially if the example is accurate and this just points to its own
>>> parent node...
>>>
>>
>> Currently in audio mode, io-channels property allows the AMDF driver to
>> retrieve the filter’s IIO device and its IIO channel. AMDF driver uses the
>> IIO consumer APIs to configure the sampling rate, control acquisition and
>> set the buffer watermark.
>> An IIO device is associated with each filter to share the acquisition
>> control between analog and audio use cases. (DMA management ...)
>>
>> I think that an internal IIO mapping could replace the self-referencing
>> io-channels property while retaining the existing consumer APIs.
> 
> If you can, that would be neat.
> 
> Feel free to dump a new dt-binding here as a reply rather than doing a
> resubmission if you want feedback on the WIP.
> 

Please find below the new binding proposal, updated according to your 
comments. The main changes are:

- Reworked register mapping and indexing: the parent maps the full 
peripheral register space. Filter and serial interface reg values 
represent hardware indices rather than memory offsets, within separate 
filters and sitfs containers.

- Unified filter binding: filter compatible removed. #sound-dai-cells 
selects audio mode. The mdf-dai child is removed. (DAI properties and 
the audio graph port moved into the filter node).

- Removed audio channel nodes: inputs are described through filter 
routing. Channel settling time is replaced by filter st,discard-samples, 
shared by both modes.

- Removed the self-referencing audio io-channels link (link managed 
internally in audio mode). #io-channel-cells is still used in analog mode.

- Restricted hardware indices: filter and serial-interface indices are 
limited to 0–7 on STM32MP25 and 0–3 on STM32MP23.


# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
%YAML 1.2
---
$id: http://devicetree.org/schemas/iio/adc/st,stm32mp25-mdf.yaml#
$schema: http://devicetree.org/meta-schemas/core.yaml#

title: STMicroelectronics STM32 Multi-function Digital Filter (MDF)

maintainers:
   - Olivier Moysan <olivier.moysan@foss.st.com>

description: |
   The STM32 Multi-function Digital Filter (MDF) is a digital filter
   peripheral for external sigma-delta modulators and digital PDM
   microphones (DMIC). It performs no conversion by itself, but decimates
   the external data streams into PCM samples.

   Each digital filter operates either as a measurement channel for an
   external sigma-delta modulator, or as an audio capture interface for
   digital microphones.

properties:
   compatible:
     enum:
       - st,stm32mp23-mdf
       - st,stm32mp25-mdf

   reg:
     maxItems: 1

   clocks:
     maxItems: 1

   "#clock-cells":
     const: 1
     description: |
       Clock ID from dt-bindings/clock/st,stm32mp25-mdf.h. CCK0 and CCK1
       can operate as MDF clock inputs or outputs. CLK_SITFn identifies
       the internal serial clock mux for SITFn, which can select CCK0 or
       CCK1.

   clock-output-names:
     description: |
       CCK0 and CCK1 are optional output clocks, which share the same
       clock frequency, but can be gated independently to save power.
     minItems: 1
     items:
       - enum: [cck0, cck1]
       - const: cck1

   sitfs:
     type: object
     description: Serial interface index space.
     properties:
       "#address-cells":
         const: 1
       "#size-cells":
         const: 0
     patternProperties:
       "^sitf@[0-7]$":
         $ref: "#/$defs/sitf"
     required:
       - "#address-cells"
       - "#size-cells"
     additionalProperties: false

   filters:
     type: object
     description: Digital filter index space.
     properties:
       "#address-cells":
         const: 1
       "#size-cells":
         const: 0
     patternProperties:
       "^filter@[0-7]$":
         $ref: "#/$defs/filter"
     required:
       - "#address-cells"
       - "#size-cells"
     additionalProperties: false

   resets:
     maxItems: 1

   access-controllers:
     maxItems: 1

   power-domains:
     maxItems: 1

   st,interleave:
     description: |
       Number of interleaved filters, starting from filter 0. For a value
       N, filters 0 through N - 1 participate in interleaving. Their
       samples are multiplexed into a single channel and retrieved
       through the device associated with filter 0. Filters 1 through
       N - 1 must be enabled and inherit their configuration from
       filter 0. If absent,
       interleaving is disabled.
     $ref: /schemas/types.yaml#/definitions/uint32
     minimum: 2
     maximum: 8

required:
   - compatible
   - reg
   - clocks
   - sitfs
   - filters

allOf:
   - if:
       properties:
         compatible:
           contains:
             const: st,stm32mp23-mdf
     then:
       properties:
         st,interleave:
           maximum: 4

         sitfs:
           patternProperties:
             "^sitf@[0-3]$":
               properties:
                 reg:
                   items:
                     - maximum: 3
             "^sitf@[4-7]$": false

         filters:
           patternProperties:
             "^filter@[0-3]$":
               properties:
                 reg:
                   items:
                     - maximum: 3
               patternProperties:
                 "^channel@[0-3]$":
                   properties:
                     reg:
                       maximum: 3
                 "^channel@[4-7]$": false
             "^filter@[4-7]$": false

additionalProperties: false

$defs:
   sitf:
     type: object
     description: |
       Serial interface configuration, managed by the MDF core. Pin
       control states for the serial interface pins belong to the MDF
       parent node.

     properties:
       reg:
         description: Serial interface index, starting at 0.
         items:
           - minimum: 0
             maximum: 7

       st,sitf-mode:
         description: |
           Select serial interface protocol
           - spi: SPI mode
           - lf_spi: low frequency SPI mode for low power applications
         $ref: /schemas/types.yaml#/definitions/string
         enum:
           - spi
           - lf_spi

     required:
       - reg
       - st,sitf-mode

     additionalProperties: false

   filter:
     type: object
     description: Digital filter path child node

     properties:
       reg:
         description: Digital filter index, starting at 0.
         items:
           - minimum: 0
             maximum: 7

       interrupts:
         maxItems: 1

       dmas:
         maxItems: 1

       dma-names:
         items:
           - const: rx

       "#io-channel-cells":
         const: 1

       '#address-cells':
         const: 1

       '#size-cells':
         const: 0

       st,cic-mode:
         description: |
           Cascaded-integrator-comb (CIC) filter configuration
           - 0: MCIC & ACIC filters in FastSinc mode
           - [1-3]: MCIC & ACIC filters in Sinc mode order 1 to 3
           - [4-5]: Single CIC filter in Sinc mode order 4 to 5
           For audio purpose it is recommended to use CIC Sinc4 or Sinc5
           This property is mandatory for filter 0 or filters not used in
           interleave mode.
         $ref: /schemas/types.yaml#/definitions/uint32
         minimum: 0
         maximum: 5

       st,delay:
         description: Filter delay in samples
         $ref: /schemas/types.yaml#/definitions/uint32
         maximum: 127

       st,discard-samples:
         description: |
           Number of initial output samples to discard each time
           acquisition starts.
         $ref: /schemas/types.yaml#/definitions/uint32
         maximum: 255
         default: 0

       st,rs-filter-bypass:
         description: Bypass RSFLT reshaping filter.
         $ref: /schemas/types.yaml#/definitions/flag

       st,hpf-filter-cutoff-ppm:
         description: |
           High Pass Filter (HPF) cut-off frequency expressed as a
           fraction of the PCM sampling rate.
           Cut-off frequency = st,hpf-filter-cutoff-ppm x Fpcm / 1000000.
           If this property is not defined the HPF is disabled.
         $ref: /schemas/types.yaml#/definitions/uint32
         enum: [625, 1250, 2500, 9500]

       st,sync:
         description: |
           Synchronize to another filter. Must contain the phandle of the
           filter providing the synchronization.
         $ref: /schemas/types.yaml#/definitions/phandle

       st,sitf:
         $ref: /schemas/types.yaml#/definitions/phandle-array
         items:
           - items:
               - description: |
                   Phandle of the serial interface connected to the
                   digital filter
               - description: |
                   The phandle's argument selects the bitstream on the
                   falling or rising edge of the serial interface clock:
                   - 0: rising edge
                   - 1: falling edge
                 enum: [0, 1]
                 default: 0
         description:
           Should be phandle/bitstream pair.

       "#sound-dai-cells":
         description:
           Number of argument cells in a Digital Audio Interface (DAI)
           specifier. The presence of this property selects audio capture
           mode. If absent, the filter operates in measurement mode for
           an external sigma-delta modulator.
         const: 0

       port:
         $ref: /schemas/sound/audio-graph-port.yaml#
         unevaluatedProperties: false

     required:
       - reg
       - interrupts
       - st,sitf

     patternProperties:
       "^channel@([0-7])$":
         type: object
         $ref: adc.yaml
         description: |
           Acquisition channel corresponding to the input of a digital
           filter, fed by the serial interface bitstream selected by the
           input mux.
           Used only in measurement mode. In interleave mode, all
           channels from the participating filters are described under
           filter 0, which provides access to their samples.

         properties:
           reg:
             maximum: 7

           io-backends:
             description:
               Used to pipe external sigma delta modulator or internal
               ADC backend to MDF channel.
             maxItems: 1

         required:
           - reg

         unevaluatedProperties: false

     allOf:
       - if:
           required:
             - "#sound-dai-cells"
         then:
           patternProperties:
             "^channel@[0-7]$": false
         else:
           required:
             - "#io-channel-cells"
             - "#address-cells"
             - "#size-cells"
           patternProperties:
             "^channel@[0-7]$":
               required:
                 - io-backends
           properties:
             port: false

     unevaluatedProperties: false

examples:
   - |
     #include <dt-bindings/clock/st,stm32mp25-mdf.h>
     #include <dt-bindings/clock/st,stm32mp25-rcc.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
     mdf1: filter@504d0000 {
       compatible = "st,stm32mp25-mdf";
       reg = <0x504d0000 0x1000>;
       clocks = <&rcc CK_KER_MDF1>;
       #clock-cells = <1>;
       clock-output-names = "cck0", "cck1";
       assigned-clocks = <&mdf1 STM32_MDF_CLK_SITF5>,
             <&mdf1 STM32_MDF_CCK0>;
       assigned-clock-parents = <&mdf1 STM32_MDF_CCK0>;
       assigned-clock-rates = <0>, <2048000>;

       sitfs {
         #address-cells = <1>;
         #size-cells = <0>;

         sitf5: sitf@5 {
           reg = <5>;
           st,sitf-mode = "spi";
         };
       };

       filters {
         #address-cells = <1>;
         #size-cells = <0>;

         filter0: filter@0 {
           reg = <0>;
           #sound-dai-cells = <0>;
           interrupts = <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>;
           dmas = <&hpdma 63 0x63 0x12 0>;
           dma-names = "rx";
           st,cic-mode = <5>;
           st,sitf = <&sitf5 0>;
         };

         filter@1 {
           reg = <1>;
           #io-channel-cells = <1>;
           interrupts = <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>;
           dmas = <&hpdma 64 0x63 0x12 0>;
           dma-names = "rx";
           st,cic-mode = <2>;
           st,discard-samples = <32>;
           st,sitf = <&sitf5 1>;
           #address-cells = <1>;
           #size-cells = <0>;

           channel@1 {
             reg = <1>;
             io-backends = <&sd_adc1>;
           };
         };
       };
     };

...




Regards
Olivier

> Cheers,
> Conor.

