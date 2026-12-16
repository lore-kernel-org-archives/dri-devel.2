Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A720606A32D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QmrDWLO+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCC70112AB8;
	Wed, 16 Dec 2026 16:29:48 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010021.outbound.protection.outlook.com [52.101.69.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70932112AB8
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:29:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AFgi10QFCeFLm7qReEyRsE0oLHBLqJZgvWBlwfWRu8J3imgFHBAm/hy8IOopmOLpeUQVSuzQCLXbtmeDYwEWY+V/aF+/zHi+Zt3RTdqzyzHcMk2HWEV8KtClXqKmhTRldbfYuf8WLqvzi7Y8hleoQ5/Jr17U8fNE1/5n+095fgbtchNN5lp1H4YKu/ROzWxGRl22MnIjeM4iJCejVQ9fQ8c5FthQ4tupDL84B/fc+4+hj1/4XewIj6mD89rdFg1qSb9F7DptW4GzQ0SvM9koaK8d3bhTmjGcn0pYa5yHBqWyOAdVynb7z7mEdHKBWP+Xv/d6qCLy8IoItVTvooRbmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=71K8FjoLEygOCtuquNrLvQN7tWHxAycxVK0uODvyv/Y=;
 b=mJJouwrFNK0ZTVIQFBw4z9C9T2VrpZSc4f11oGPp1a5dumjb5FiMIV05XJtuaZyJImhENDMfm+K3iN5jrrcuQ4yEh0IhR7zXXcOFxasPyfx1GBQYE3MM0ES3o5WOI3J8se1NFg8zaPGIXue8RRL0fVN1NZUR1x6eIl+/RBaDmjSvVYEGm02sTXLxGgr2SecLp8G5KnnKWkiY8hSBaxvXCcKT8J8N9BkVTF889JGuNPVY2eslIYHx+zAsFi6ayy92j5wK99qF1h0DzI6/PrNkR+IByFpmPUUxnrRWxl3XnRo9LwLJ3JufdeANSm1ypQBR9pT1ibNE/l0nxGoIG1QUyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=71K8FjoLEygOCtuquNrLvQN7tWHxAycxVK0uODvyv/Y=;
 b=QmrDWLO+APpNeRmC8HN59LiRcy/MJO789PcClisERE9/GmKh2gVeZQzDfG1QEF9sT9Qkf0BJ4F0UfTNsWEnsSMH7uyxi50WcXGkFmm9MdMs2Pzuc48QDjkxjsFtyymxJLstTGYwQGQwY3E19SjohmMJx1GmPOZp9s2WwSd8MuCCj2aTJT6nhpgrZ68t/TMCCL8DLJpmcUsdAiWdRnOJ3RcAExE16AH4TgPMiz5BIxbDFPTW3qe+7+bjwgrAnTtDUfIYuQxgETBJEmtBIAZi2tTrRXDK930tP3j+hY/EBmeudh4R4fK7soX1eXE2QyS1rsj5RZQ2xiom+JvevEQyQ/g==
Received: from AS9PR05CA0245.eurprd05.prod.outlook.com (2603:10a6:20b:493::22)
 by MA9PR10MB644838.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:250:109::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Wed, 16 Dec
 2026 16:29:36 +0000
Received: from AM2PEPF00070CF6.eurprd02.prod.outlook.com
 (2603:10a6:20b:493:cafe::58) by AS9PR05CA0245.outlook.office365.com
 (2603:10a6:20b:493::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:29:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM2PEPF00070CF6.mail.protection.outlook.com (10.167.242.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:29:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 17:31:09 +0100
Received: from [10.252.17.104] (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 17:29:33 +0100
Message-ID: <3f5182b9-2a37-4878-9983-a0db6749a3f8@foss.st.com>
Date: Wed, 16 Dec 2026 17:29:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/12] dt-bindings: iio: adc: add stm32mp2 mdf filter
To: Conor Dooley <conor@kernel.org>
CC: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy
 Shevchenko" <andy@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney
 <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, "Philipp
 Zabel" <p.zabel@pengutronix.de>, Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, Philipp Stanner
 <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, "Liam
 Girdwood" <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, "Jaroslav
 Kysela" <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 <linux-iio@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-sound@vger.kernel.org>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-1-62589170d6fd@foss.st.com>
 <20261215-rely-spout-8eac0cf81e3d@spud>
Content-Language: en-US
From: Olivier MOYSAN <olivier.moysan@foss.st.com>
In-Reply-To: <20261215-rely-spout-8eac0cf81e3d@spud>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF6:EE_|MA9PR10MB644838:EE_
X-MS-Office365-Filtering-Correlation-Id: dc6071d2-d395-45a0-9928-08df5b91c5b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|82310400026|1800799024|7416014|22082099003|18002099003|10067099003|260925021911599003|260925021311599003|260925022911599003|261021123027099003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261021135927099003|261026140227099003|6133799003|11063799006|4143699003|56012099006|5023799004|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: yWOuRedn2cMaJ/c40u6f5wZgyOmAWHld7YIQrLax/Lh5dxT8Z82XdGVWYJaNZG558OEXkx2cQWvnvsrso93ETHKyIuty/vbgoL65xbE1jV7SgLtboYSIcxkd5zukkAoZ07RsG/gjtjj6Gd7eRf+Z5/wJcLb3cyFLiFxAnCDj178ZvTsos1a6Jlbncr2tYFjchQ01nzXviNz+HOp5OPzWYe2QM62txxkmjx+PlD1qf3cZJ87eV6eox8ONUdA3E9C0mHv5GDqhmKGAvBa0CGVH3AKfyV9VY3lZ8TQljgR1d4gTVAY+ext5DZYs/0KD3lr5nn+YzjveFaL1Fx2zcBAYhEII7xSQxp+oraAw0Qjh27quu6PZDN2vznjUqtHYxCjHWwtHVBmLbfj0cvut6wLXiskRW+BeXtPKYJ3lt3A2MockfMi97AeU5u8qVAY3NDwlxgEX0kFv+6TdpUUwGhQrDXBLet4DQP/JS23W9mPNLlrL/OcFxR09vOCGEQ86mizt+532HwMdLZzmSnuO2bX56HNQWUSlI4w0M7wc5w+pzKFd8xETfzStSJDwPNKpzvgh9Iatt36GWffE7IokvaBg2lf+gJQIEFiRrdCLBKL9nlSycku9YsIBjsoKwJtjuQkPXnwL3PAfaAA8dzBOYK0vUg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(82310400026)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021135927099003)(261026140227099003)(6133799003)(11063799006)(4143699003)(56012099006)(5023799004)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yjnvYwuRPoDIeYsg6yXqgkdL8GED3uYbUlAOlZTGxlDMJO/Nd2gOFL1OlQNxpN/Je18ecEGrRrm7p55uC54MC40H493GfU1l8r4mseg4zdOlcPcSRKG3LBEKQPe+b7Iu+AhGCFL8KhFUtBD6NmZKP+N4/lk7kAn4SDEf11yVbc+QHZaNy95iIfTGg7Qz1YfeT0BTTJR06wZN2id6K/XFTE+OAs3u98R933BAkde0vQdHU6WFE5GY7QcWg/tuVhAg0kNnp5kudeCkTQ+uwyra08emjP4mK4GngJ6SREssEjCwDfmA6wYe5hajokOXfVvtQdheG7DYshT9WI0x7vAIWM/duKXBMj93Gkao0y1wE7ADn0LOcKrcN+dObMpxsM4TbVtiKbJ3IuYs/k2/TzE/AsYF6pabsAv10d21GXfYDtO90e+uWcj5ZRqaXLMxdvmx
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:29:35.4797 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc6071d2-d395-45a0-9928-08df5b91c5b5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF6.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR10MB644838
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

On 12/15/26 20:07, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 06:38:06PM +0100, Olivier Moysan wrote:
>> Add bindings that describes STM32 MDF settings to support
>> digital filtering for Pulse Density Modulation (PDM) microphones
>> and analog sigma delta modulators, on STM32MP2 SoCs.
>>
>> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
> 
>  From a quick skim, everything from
> https://lore.kernel.org/all/20261203-acuteness-front-db9dccc3746e@spud/
> still applies here.
> 
> pw-bot: changes-requested
> 

Sorry, I missed your message. I've replied in the thread. I think I can 
address most of the points in the next revision, although a few things 
still need clarification.

Regards
Olivier

> Thanks,
> Conor.
> 
>> ---
>>   .../bindings/iio/adc/st,stm32mp25-mdf.yaml         | 343 +++++++++++++++++++++
>>   include/dt-bindings/clock/st,stm32mp25-mdf.h       |  16 +
>>   2 files changed, 359 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
>> new file mode 100644
>> index 000000000000..3e1575ba5bc2
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
>> @@ -0,0 +1,343 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/iio/adc/st,stm32mp25-mdf.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: STMicroelectronics STM32 Multi-function Digital Filter (MDF) ADC
>> +
>> +maintainers:
>> +  - Olivier Moysan <olivier.moysan@foss.st.com>
>> +
>> +description: |
>> +  STM32 MDF ADC is a sigma delta analog-to-digital converter dedicated to
>> +  interface external sigma delta modulators to STM32 micro controllers.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - st,stm32mp23-mdf
>> +      - st,stm32mp25-mdf
>> +
>> +  reg:
>> +    minItems: 1
>> +    maxItems: 2
>> +
>> +  clocks:
>> +    maxItems: 1
>> +
>> +  "#clock-cells":
>> +    const: 1
>> +    description: |
>> +      Clock ID from dt-bindings/clock/st,stm32mp25-mdf.h. CCK0 and CCK1 can
>> +      operate as MDF clock inputs or outputs. CLK_SITFn identifies the internal
>> +      serial clock mux for SITFn, which can select CCK0 or CCK1. The reset
>> +      parent is CCK0.
>> +
>> +  clock-output-names:
>> +    description: |
>> +      CCK0 and CCK1 are optional output clocks, which share the same clock frequency,
>> +      but can be gated independently to save power.
>> +    minItems: 1
>> +    uniqueItems: true
>> +    items:
>> +      - enum: [cck0, cck1]
>> +      - const: cck1
>> +
>> +  "#address-cells":
>> +    const: 1
>> +
>> +  "#size-cells":
>> +    const: 1
>> +
>> +  ranges: true
>> +
>> +  resets:
>> +    maxItems: 1
>> +
>> +  access-controllers:
>> +    maxItems: 1
>> +
>> +  power-domains:
>> +    maxItems: 1
>> +
>> +  st,interleave:
>> +    description: |
>> +      Number of interleaved filters, starting from filter 0. For a value N,
>> +      filters 0 through N - 1 participate in interleaving. Their samples are
>> +      multiplexed into a single channel and retrieved through the device
>> +      associated with filter 0. Filters 1 through N - 1 must be enabled and
>> +      inherit their configuration from filter 0. If absent, interleaving is
>> +      disabled.
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    minimum: 2
>> +    maximum: 8
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - ranges
>> +  - clocks
>> +  - "#address-cells"
>> +  - "#size-cells"
>> +
>> +additionalProperties: false
>> +
>> +patternProperties:
>> +  "^sitf@[0-9]+$":
>> +    type: object
>> +    description: |
>> +      Serial interface configuration, managed by the MDF core. Pin control
>> +      states for the serial interface pins belong to the MDF parent node.
>> +
>> +    properties:
>> +      reg:
>> +        description: Specify the SITF serial interface instance
>> +        maxItems: 1
>> +
>> +      st,sitf-mode:
>> +        description: |
>> +          Select serial interface protocol
>> +          - spi: SPI mode
>> +          - lf_spi: low frequency SPI mode for low power applications
>> +        $ref: /schemas/types.yaml#/definitions/string
>> +        enum:
>> +          - spi
>> +          - lf_spi
>> +
>> +    required:
>> +      - reg
>> +      - st,sitf-mode
>> +
>> +    additionalProperties: false
>> +
>> +  "^filter@[0-9]+$":
>> +    type: object
>> +    description: Digital filter path child node
>> +
>> +    properties:
>> +      compatible:
>> +        enum:
>> +          - st,stm32mp25-mdf-dmic
>> +          - st,stm32mp25-mdf-adc
>> +
>> +      reg:
>> +        description: Specify the MDF filter instance
>> +        maxItems: 1
>> +
>> +      interrupts:
>> +        maxItems: 1
>> +
>> +      dmas:
>> +        maxItems: 1
>> +
>> +      dma-names:
>> +        items:
>> +          - const: rx
>> +
>> +      "#io-channel-cells":
>> +        const: 1
>> +
>> +      '#address-cells':
>> +        const: 1
>> +
>> +      '#size-cells':
>> +        const: 0
>> +
>> +      st,cic-mode:
>> +        description: |
>> +          Cascaded-integrator-comb (CIC) filter configuration
>> +          - 0: MCIC & ACIC filters in FastSinc mode
>> +          - [1-3]: MCIC & ACIC filters in Sinc mode order 1 to 3
>> +          - [4-5]: Single CIC filter in Sinc mode order 4 to 5
>> +          For audio purpose it is recommended to use CIC Sinc4 or Sinc5
>> +          This property is mandatory for filter 0 or filters not used in interleave mode.
>> +        $ref: /schemas/types.yaml#/definitions/uint32
>> +        minimum: 0
>> +        maximum: 5
>> +
>> +      st,delay:
>> +        description: Filter delay in samples
>> +        $ref: /schemas/types.yaml#/definitions/uint32
>> +        maximum: 127
>> +
>> +      st,rs-filter-bypass:
>> +        description: Bypass RSFLT reshaping filter.
>> +        $ref: /schemas/types.yaml#/definitions/flag
>> +
>> +      st,hpf-filter-cutoff-bp:
>> +        description: |
>> +          High Pass Filter (HPF) cut-off frequency expressed as a fraction of the PCM sampling rate.
>> +          Cut-off frequency = st,hpf-filter-cutoff-bp x Fpcm / 10000.
>> +          If this property is not defined the HPF is disabled.
>> +        enum: [625, 1250, 2500, 9500]
>> +
>> +      st,sync:
>> +        description:
>> +          Synchronize to another filter.
>> +          Must contain the phandle of the filter providing the synchronization.
>> +        allOf:
>> +          - $ref: /schemas/types.yaml#/definitions/phandle-array
>> +          - maxItems: 1
>> +
>> +      st,sitf:
>> +        $ref: /schemas/types.yaml#/definitions/phandle-array
>> +        items:
>> +          - items:
>> +              - description: Phandle of the serial interface connected to the digital filter
>> +              - description: |
>> +                  The phandle's argument selects the bitstream on the falling or rising edge
>> +                  of the serial interface clock:
>> +                  - 0: rising edge
>> +                  - 1: falling edge
>> +                enum: [0, 1]
>> +                default: 0
>> +        description:
>> +          Should be phandle/bitstream pair.
>> +
>> +      mdf-dai:
>> +        type: object
>> +        description: Audio interface for the MDF filter
>> +
>> +        properties:
>> +          compatible:
>> +            const: st,stm32mp25-mdf-dai
>> +
>> +          "#sound-dai-cells":
>> +            const: 0
>> +
>> +          io-channels:
>> +            description:
>> +              From common IIO binding. Used to pipe external sigma delta
>> +              modulator or internal ADC output to MDF channel.
>> +
>> +          power-domains:
>> +            maxItems: 1
>> +
>> +          port:
>> +            $ref: /schemas/sound/audio-graph-port.yaml#
>> +            unevaluatedProperties: false
>> +
>> +        required:
>> +          - compatible
>> +          - "#sound-dai-cells"
>> +          - io-channels
>> +
>> +        additionalProperties: false
>> +
>> +    required:
>> +      - compatible
>> +      - reg
>> +      - interrupts
>> +      - dmas
>> +      - dma-names
>> +      - "#io-channel-cells"
>> +      - "#address-cells"
>> +      - "#size-cells"
>> +      - st,sitf
>> +
>> +    patternProperties:
>> +      "^channel@([0-7])$":
>> +        type: object
>> +        $ref: adc.yaml
>> +        description: Represents the external channel which is connected to the MDF.
>> +
>> +        properties:
>> +          reg:
>> +            maximum: 7
>> +
>> +          io-backends:
>> +            description:
>> +              Used to pipe external sigma delta modulator or internal ADC backend to MDF
>> +              channel.
>> +            maxItems: 1
>> +
>> +        required:
>> +          - reg
>> +
>> +        unevaluatedProperties: false
>> +
>> +    allOf:
>> +      - if:
>> +          properties:
>> +            compatible:
>> +              contains:
>> +                const: st,stm32mp25-mdf-adc
>> +
>> +        then:
>> +          patternProperties:
>> +            "^channel@[0-7]$":
>> +              required:
>> +                - io-backends
>> +          properties:
>> +            mdf-dai: false
>> +
>> +    unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/st,stm32mp25-mdf.h>
>> +    #include <dt-bindings/clock/st,stm32mp25-rcc.h>
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +    mdf1: filter@504d0000 {
>> +      compatible = "st,stm32mp25-mdf";
>> +      ranges = <0 0x504d0000 0x1000>;
>> +      reg = <0x504d0000 0x8>, <0x504d0ff0 0x10>;
>> +      #address-cells = <1>;
>> +      #size-cells = <1>;
>> +      clocks = <&rcc CK_KER_MDF1>;
>> +      #clock-cells = <1>;
>> +      clock-output-names = "cck0", "cck1";
>> +      assigned-clocks = <&mdf1 STM32_MDF_CLK_SITF5>, <&mdf1 STM32_MDF_CCK0>;
>> +      assigned-clock-parents = <&mdf1 STM32_MDF_CCK0>;
>> +      assigned-clock-rates = <0>, <2048000>;
>> +
>> +      sitf5: sitf@300 {
>> +        reg = <0x300 0x4>;
>> +        st,sitf-mode = "spi";
>> +      };
>> +
>> +      filter0: filter@84 {
>> +        compatible = "st,stm32mp25-mdf-dmic";
>> +        reg = <0x84 0x70>;
>> +        #io-channel-cells = <1>;
>> +        interrupts = <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>;
>> +        dmas = <&hpdma 63 0x63 0x12 0>;
>> +        dma-names = "rx";
>> +        st,cic-mode = <5>;
>> +        st,sitf = <&sitf5 0>;
>> +        #address-cells = <1>;
>> +        #size-cells = <0>;
>> +
>> +        channel@0 {
>> +          reg = <0>;
>> +        };
>> +
>> +        mdf-dai {
>> +          compatible = "st,stm32mp25-mdf-dai";
>> +          #sound-dai-cells = <0>;
>> +          io-channels = <&filter0 0>;
>> +        };
>> +      };
>> +
>> +      filter@104 {
>> +        compatible = "st,stm32mp25-mdf-adc";
>> +        reg = <0x104 0x70>;
>> +        #io-channel-cells = <1>;
>> +        interrupts = <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>;
>> +        dmas = <&hpdma 64 0x63 0x12 0>;
>> +        dma-names = "rx";
>> +        st,cic-mode = <2>;
>> +        st,sitf = <&sitf5 1>;
>> +        #address-cells = <1>;
>> +        #size-cells = <0>;
>> +
>> +        channel@1 {
>> +          reg = <1>;
>> +          settling-time-us = <1000>;
>> +          io-backends = <&sd_adc1>;
>> +        };
>> +      };
>> +    };
>> +
>> +...
>> diff --git a/include/dt-bindings/clock/st,stm32mp25-mdf.h b/include/dt-bindings/clock/st,stm32mp25-mdf.h
>> new file mode 100644
>> index 000000000000..9892266477b0
>> --- /dev/null
>> +++ b/include/dt-bindings/clock/st,stm32mp25-mdf.h
>> @@ -0,0 +1,16 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
>> +#ifndef _DT_BINDINGS_CLOCK_STM32MP25_MDF_H_
>> +#define _DT_BINDINGS_CLOCK_STM32MP25_MDF_H_
>> +
>> +#define STM32_MDF_CCK0		0
>> +#define STM32_MDF_CCK1		1
>> +#define STM32_MDF_CLK_SITF0	2
>> +#define STM32_MDF_CLK_SITF1	3
>> +#define STM32_MDF_CLK_SITF2	4
>> +#define STM32_MDF_CLK_SITF3	5
>> +#define STM32_MDF_CLK_SITF4	6
>> +#define STM32_MDF_CLK_SITF5	7
>> +#define STM32_MDF_CLK_SITF6	8
>> +#define STM32_MDF_CLK_SITF7	9
>> +
>> +#endif /* _DT_BINDINGS_CLOCK_STM32MP25_MDF_H_ */
>>
>> -- 
>> 2.43.0
>>

