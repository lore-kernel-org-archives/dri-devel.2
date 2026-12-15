Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD8060A5BC5
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=oK2XNNAm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9D2510FFEC;
	Tue, 15 Dec 2026 17:38:40 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010006.outbound.protection.outlook.com [52.101.84.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4C9210FFEC
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M1gBz/gwu7um+3D2yWwhGeGVIdtoB2vg8PXoaUC/toOy4eI0SsHh0cGEOHa73YL5IS83jgJm82CkIxEg+jsjkRCUvee2rrdZ9baEIuPH+BqaB6/BX9dJIglJhO9M0IB7uHJxnqryFCQBPKkIRRaxGgccaYkMekQq2kltx4/tC6Gj0/1dHQlXu2Jydus5Z0DgeF1kKTnf4cVyjbcGVTMLd9W97JJPcj/eLKWNIKGEC1rVpbM6ZSqoTfGhP3g5jyJnWTH8RDVDCLpPD+uow/xJ6eHfws0BJ/XC3/0reNPXl9w7QXiaCWAqtBHo5c3KQmHZbVz1S1ZaNNUATxvIiWQ5sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FCobtTt3B2fKSLQFUpFSa435QRy5QIG555VL/I65d90=;
 b=ncOJN9uqkYcfB/nMzqJTXDZlbuggiC6xJUvOkXIW15uCJcQeFZ+OKw7ckrq4ByrOcQcHh+G9jZgEPPODG/BtF/7KOo6eUnYhpEBIKUYJqzjs2UTxSeb4VGA/zvMc5xYg62UYOlbYnydI/KynIyI6zukAOGsIjWy4YlG3BTfde6jDbGhULK6Bg+WoAnK8mAHT0AC2PKjFHk6ZWMrlhGQSGZOo1rEM3p/Y9AOhWChf8qhUN5rZiiukBh89bpPBUDpUL3itiFYNDxf1jH4ofMP9dZyAksozSZsttmsCrja1N65n6rRboaSvesLwxgDj++RU1t7dYG6E9zGF+buskGXX+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FCobtTt3B2fKSLQFUpFSa435QRy5QIG555VL/I65d90=;
 b=oK2XNNAmU6JRmd3Hh4Hx451tvfi4Ygopgv651q+WHCKJl4w1AiJYQqsv1vIZlUF1XdtgkhJtdOlIY1nAAkYp+JH3GmU8lCY9LmycshCzuQyIZ10MLbWI4nua9XW36CsQL3+zjHVYzM91onPobugCTsJFilmfcGTwQKPqaR2hH1FeAmFuupAWsOMxjCpEj6fDHAyKh5V2V1eFPPGoE5ck5X1OXIMG80aS+m05/4tG4Yg+ctGbQV5v4BqKh7djCUO+5DrzSM0mImthWaQnhZoFN3XbKgicLrQ9Yi90UiWdoZUSFkRtuJPw7vaBVh+Kxo7o1dnGCprY8PizoK+SOIjU9w==
Received: from DUZPR01CA0108.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::23) by AM7PR10MB3794.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:17f::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 17:38:28 +0000
Received: from DU2PEPF00028D01.eurprd03.prod.outlook.com
 (2603:10a6:10:4bb:cafe::6c) by DUZPR01CA0108.outlook.office365.com
 (2603:10a6:10:4bb::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D01.mail.protection.outlook.com (10.167.242.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:28 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:40:02 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:27 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:06 +0100
Subject: [PATCH v3 01/12] dt-bindings: iio: adc: add stm32mp2 mdf filter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-1-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
In-Reply-To: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>, Jonathan Cameron
 <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Philipp Zabel
 <p.zabel@pengutronix.de>, Sumit Semwal <sumit.semwal@linaro.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, Philipp Stanner
 <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, "Liam
 Girdwood" <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, "Jaroslav
 Kysela" <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
CC: <linux-iio@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-sound@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D01:EE_|AM7PR10MB3794:EE_
X-MS-Office365-Filtering-Correlation-Id: debf1040-9589-4020-a467-08df5ad23acf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|7416014|36860700016|23010399003|1800799024|11063799006|5023799004|6133799003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|3023799007|13003099007|921020|18002099003|22082099003|261102123227099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: fJO7Xo67XU6tPOw9nbgTElnGfxYeoOFbxQxC/kJgKyrFyhBAiQ4LD0nDPqfh1/aX6iEZrlN0D/JZanbxPnXksFNYhQ9bH3NWyB0sKgo05yeC9txezdHnljDjw3sI6Q+Xb0xkZroWEtmVh7icDmamwIMuWdFsQLnjIak0NSPSCa8Q8AqUeLg/Rsko4QKKzBsKbAD+er9UtRoaGM2BUkNbJ3e5gQ/xZGXOoaMZ8k7qOWP7wshcpxctg7j28jj2re4MMdwll3RmLUEcRkKycuAiMG77Bm4XabpaI1zagQMyaEUXqohlZF4e6pyMVsRUm30oeEky0dklOLdZXsqXvnqM11FuviAy7FruXUhwvBQ7P3FFt8wUSwWgTzA402z5P5q2C1UToBdfnCuJkH7tIe7IXHRStk22weZwkz5fc8Hx5k7RC5fbvCuUOMBjaxHlM8uSBdtwYHeZQl/wZAJAbRNV9ie+XSI/bR8aZXZFCVKlHUhnkaUZWrC8caa0iCKwN+GDSAUxxjcMb76mN3CvRFiPUxeatBoMVaKTy5z1/I9KRfBp1LtfasWc9gyTGSAPcCTTlvtytCZr9luQt1fZRmkYOrpjl7Yvq4ffGVejSRuJajwfo33vUoJt6LuwRhTN9HH+XqE27zfdjFAdb0gDna6niH23ZYTj9jGhQdCGcN3/XoDOjCvWSFXN5bitKJNGTW18
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(7416014)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(6133799003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(3023799007)(13003099007)(921020)(18002099003)(22082099003)(261102123227099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hrOpsSIroEn62DDo+qTUoDvMfmJOsVAqRAHObuToEwchB/U4fT5UnNoycyw4qieISVtNltrf25/AiRNEFdqnw7PpaIJxTsMd+Gq+xcDzvN4WbVK3CFm1nO/7W8aJbuck1RL2yf/vSvPrHJezdfRa3ja8KWgcmuw1ArnkivGtvDW9vQiUgbdUrgkowvtiezlxC061n2FYxQLk+3LPTVJ6nnRxYxxjMlb1FrY74wKgm9FgGChVVtYn9rfGkBrpoVgZzqPx17O3ru9oOoNBLfYLYZ0tbz3aBYk6xMS1WM7PMVL4wYrNm4yWdAOt3uV5HhF3PQf18i0rNYLXJd7GqabCrbJhznox4lUFYjE9I05il3Crof370Jj5bf+wHf0cPBOxQGKqnaInsN3b7s99Ivj+GZLHDyx6YgKBNZ9YhIHLMTUMwCXnJNNEDBEsJJFG9qoi
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:28.5408 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: debf1040-9589-4020-a467-08df5ad23acf
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3794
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add bindings that describes STM32 MDF settings to support
digital filtering for Pulse Density Modulation (PDM) microphones
and analog sigma delta modulators, on STM32MP2 SoCs.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 .../bindings/iio/adc/st,stm32mp25-mdf.yaml         | 343 +++++++++++++++++++++
 include/dt-bindings/clock/st,stm32mp25-mdf.h       |  16 +
 2 files changed, 359 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
new file mode 100644
index 000000000000..3e1575ba5bc2
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
@@ -0,0 +1,343 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/st,stm32mp25-mdf.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: STMicroelectronics STM32 Multi-function Digital Filter (MDF) ADC
+
+maintainers:
+  - Olivier Moysan <olivier.moysan@foss.st.com>
+
+description: |
+  STM32 MDF ADC is a sigma delta analog-to-digital converter dedicated to
+  interface external sigma delta modulators to STM32 micro controllers.
+
+properties:
+  compatible:
+    enum:
+      - st,stm32mp23-mdf
+      - st,stm32mp25-mdf
+
+  reg:
+    minItems: 1
+    maxItems: 2
+
+  clocks:
+    maxItems: 1
+
+  "#clock-cells":
+    const: 1
+    description: |
+      Clock ID from dt-bindings/clock/st,stm32mp25-mdf.h. CCK0 and CCK1 can
+      operate as MDF clock inputs or outputs. CLK_SITFn identifies the internal
+      serial clock mux for SITFn, which can select CCK0 or CCK1. The reset
+      parent is CCK0.
+
+  clock-output-names:
+    description: |
+      CCK0 and CCK1 are optional output clocks, which share the same clock frequency,
+      but can be gated independently to save power.
+    minItems: 1
+    uniqueItems: true
+    items:
+      - enum: [cck0, cck1]
+      - const: cck1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  ranges: true
+
+  resets:
+    maxItems: 1
+
+  access-controllers:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  st,interleave:
+    description: |
+      Number of interleaved filters, starting from filter 0. For a value N,
+      filters 0 through N - 1 participate in interleaving. Their samples are
+      multiplexed into a single channel and retrieved through the device
+      associated with filter 0. Filters 1 through N - 1 must be enabled and
+      inherit their configuration from filter 0. If absent, interleaving is
+      disabled.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 2
+    maximum: 8
+
+required:
+  - compatible
+  - reg
+  - ranges
+  - clocks
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+patternProperties:
+  "^sitf@[0-9]+$":
+    type: object
+    description: |
+      Serial interface configuration, managed by the MDF core. Pin control
+      states for the serial interface pins belong to the MDF parent node.
+
+    properties:
+      reg:
+        description: Specify the SITF serial interface instance
+        maxItems: 1
+
+      st,sitf-mode:
+        description: |
+          Select serial interface protocol
+          - spi: SPI mode
+          - lf_spi: low frequency SPI mode for low power applications
+        $ref: /schemas/types.yaml#/definitions/string
+        enum:
+          - spi
+          - lf_spi
+
+    required:
+      - reg
+      - st,sitf-mode
+
+    additionalProperties: false
+
+  "^filter@[0-9]+$":
+    type: object
+    description: Digital filter path child node
+
+    properties:
+      compatible:
+        enum:
+          - st,stm32mp25-mdf-dmic
+          - st,stm32mp25-mdf-adc
+
+      reg:
+        description: Specify the MDF filter instance
+        maxItems: 1
+
+      interrupts:
+        maxItems: 1
+
+      dmas:
+        maxItems: 1
+
+      dma-names:
+        items:
+          - const: rx
+
+      "#io-channel-cells":
+        const: 1
+
+      '#address-cells':
+        const: 1
+
+      '#size-cells':
+        const: 0
+
+      st,cic-mode:
+        description: |
+          Cascaded-integrator-comb (CIC) filter configuration
+          - 0: MCIC & ACIC filters in FastSinc mode
+          - [1-3]: MCIC & ACIC filters in Sinc mode order 1 to 3
+          - [4-5]: Single CIC filter in Sinc mode order 4 to 5
+          For audio purpose it is recommended to use CIC Sinc4 or Sinc5
+          This property is mandatory for filter 0 or filters not used in interleave mode.
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 5
+
+      st,delay:
+        description: Filter delay in samples
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 127
+
+      st,rs-filter-bypass:
+        description: Bypass RSFLT reshaping filter.
+        $ref: /schemas/types.yaml#/definitions/flag
+
+      st,hpf-filter-cutoff-bp:
+        description: |
+          High Pass Filter (HPF) cut-off frequency expressed as a fraction of the PCM sampling rate.
+          Cut-off frequency = st,hpf-filter-cutoff-bp x Fpcm / 10000.
+          If this property is not defined the HPF is disabled.
+        enum: [625, 1250, 2500, 9500]
+
+      st,sync:
+        description:
+          Synchronize to another filter.
+          Must contain the phandle of the filter providing the synchronization.
+        allOf:
+          - $ref: /schemas/types.yaml#/definitions/phandle-array
+          - maxItems: 1
+
+      st,sitf:
+        $ref: /schemas/types.yaml#/definitions/phandle-array
+        items:
+          - items:
+              - description: Phandle of the serial interface connected to the digital filter
+              - description: |
+                  The phandle's argument selects the bitstream on the falling or rising edge
+                  of the serial interface clock:
+                  - 0: rising edge
+                  - 1: falling edge
+                enum: [0, 1]
+                default: 0
+        description:
+          Should be phandle/bitstream pair.
+
+      mdf-dai:
+        type: object
+        description: Audio interface for the MDF filter
+
+        properties:
+          compatible:
+            const: st,stm32mp25-mdf-dai
+
+          "#sound-dai-cells":
+            const: 0
+
+          io-channels:
+            description:
+              From common IIO binding. Used to pipe external sigma delta
+              modulator or internal ADC output to MDF channel.
+
+          power-domains:
+            maxItems: 1
+
+          port:
+            $ref: /schemas/sound/audio-graph-port.yaml#
+            unevaluatedProperties: false
+
+        required:
+          - compatible
+          - "#sound-dai-cells"
+          - io-channels
+
+        additionalProperties: false
+
+    required:
+      - compatible
+      - reg
+      - interrupts
+      - dmas
+      - dma-names
+      - "#io-channel-cells"
+      - "#address-cells"
+      - "#size-cells"
+      - st,sitf
+
+    patternProperties:
+      "^channel@([0-7])$":
+        type: object
+        $ref: adc.yaml
+        description: Represents the external channel which is connected to the MDF.
+
+        properties:
+          reg:
+            maximum: 7
+
+          io-backends:
+            description:
+              Used to pipe external sigma delta modulator or internal ADC backend to MDF
+              channel.
+            maxItems: 1
+
+        required:
+          - reg
+
+        unevaluatedProperties: false
+
+    allOf:
+      - if:
+          properties:
+            compatible:
+              contains:
+                const: st,stm32mp25-mdf-adc
+
+        then:
+          patternProperties:
+            "^channel@[0-7]$":
+              required:
+                - io-backends
+          properties:
+            mdf-dai: false
+
+    unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/st,stm32mp25-mdf.h>
+    #include <dt-bindings/clock/st,stm32mp25-rcc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    mdf1: filter@504d0000 {
+      compatible = "st,stm32mp25-mdf";
+      ranges = <0 0x504d0000 0x1000>;
+      reg = <0x504d0000 0x8>, <0x504d0ff0 0x10>;
+      #address-cells = <1>;
+      #size-cells = <1>;
+      clocks = <&rcc CK_KER_MDF1>;
+      #clock-cells = <1>;
+      clock-output-names = "cck0", "cck1";
+      assigned-clocks = <&mdf1 STM32_MDF_CLK_SITF5>, <&mdf1 STM32_MDF_CCK0>;
+      assigned-clock-parents = <&mdf1 STM32_MDF_CCK0>;
+      assigned-clock-rates = <0>, <2048000>;
+
+      sitf5: sitf@300 {
+        reg = <0x300 0x4>;
+        st,sitf-mode = "spi";
+      };
+
+      filter0: filter@84 {
+        compatible = "st,stm32mp25-mdf-dmic";
+        reg = <0x84 0x70>;
+        #io-channel-cells = <1>;
+        interrupts = <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>;
+        dmas = <&hpdma 63 0x63 0x12 0>;
+        dma-names = "rx";
+        st,cic-mode = <5>;
+        st,sitf = <&sitf5 0>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        channel@0 {
+          reg = <0>;
+        };
+
+        mdf-dai {
+          compatible = "st,stm32mp25-mdf-dai";
+          #sound-dai-cells = <0>;
+          io-channels = <&filter0 0>;
+        };
+      };
+
+      filter@104 {
+        compatible = "st,stm32mp25-mdf-adc";
+        reg = <0x104 0x70>;
+        #io-channel-cells = <1>;
+        interrupts = <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>;
+        dmas = <&hpdma 64 0x63 0x12 0>;
+        dma-names = "rx";
+        st,cic-mode = <2>;
+        st,sitf = <&sitf5 1>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        channel@1 {
+          reg = <1>;
+          settling-time-us = <1000>;
+          io-backends = <&sd_adc1>;
+        };
+      };
+    };
+
+...
diff --git a/include/dt-bindings/clock/st,stm32mp25-mdf.h b/include/dt-bindings/clock/st,stm32mp25-mdf.h
new file mode 100644
index 000000000000..9892266477b0
--- /dev/null
+++ b/include/dt-bindings/clock/st,stm32mp25-mdf.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_CLOCK_STM32MP25_MDF_H_
+#define _DT_BINDINGS_CLOCK_STM32MP25_MDF_H_
+
+#define STM32_MDF_CCK0		0
+#define STM32_MDF_CCK1		1
+#define STM32_MDF_CLK_SITF0	2
+#define STM32_MDF_CLK_SITF1	3
+#define STM32_MDF_CLK_SITF2	4
+#define STM32_MDF_CLK_SITF3	5
+#define STM32_MDF_CLK_SITF4	6
+#define STM32_MDF_CLK_SITF5	7
+#define STM32_MDF_CLK_SITF6	8
+#define STM32_MDF_CLK_SITF7	9
+
+#endif /* _DT_BINDINGS_CLOCK_STM32MP25_MDF_H_ */

-- 
2.43.0

