Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658BA606A69B
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IOosAuk8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7598112149;
	Tue, 15 Dec 2026 17:38:44 +0000 (UTC)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11011025.outbound.protection.outlook.com
 [40.107.130.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5528C112113
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YfkqcPy8Z27EEkdzaGsGeeddjoMpWDMa9/kUAj5EQzhDmjU2PBNac/kWrXz+iBL9dCAvzZLfsWqolUaRbKffcC4TS7SMH2O8F4fguZD6oDxiNwgq4l0yJ+R4eI3MHzi0oijdTCL28aM40OpITwerCO249wlD/QG+fhcaUBO4yL6cSFdZmfyHjCpn1YDmxMpuQ1gBYRZe6Ptj0VQSldBju+DsILxYU8WLQnGbdBQ+8pZXxYdXr+lW6KHKAW13I26E7AreGM/kpSKIgtGoQ6IJRqzat/gVJkxa+UEeQEI5GCDYIPN/gE2wi6ay6ecFVKvsYXEDAT10ShJV3IfT8w85Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fAtD5yrdxi0KJ9tZ1FzqmOE6pL0P/tmCfHYWz50AULM=;
 b=avohO/4y/pWSbLbCWeAei9l5uEOaKUZ7Oa/Pk4mxlFJhfA4zBHr1eP4n6GefylC3oxZuHSZ71DYw8CRTZ9SvKuIsl1uhIxkBw3XwLcddfJ4Oa7WAGSIshNxyDBBKGeflpXV7UwfOsqBR1ph+iMkdV971DTx4X3gkJWS5DvuJeMf8b2LYcb8q3WuNFzVYhAbpXgrpPw8adxMtwA6NfQGSdc95l+JuJju0IjUjfGvHOzJFgRCddGiAKEvKSBRQ/iAWhE/w40z1CDT6nACoPA4Reso8AHQ35cuUMO9C+OHi8xLCBNS3/rhz6BHgqZ8AV+7SHbDTwFvPOpt3dKLoP7xqvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fAtD5yrdxi0KJ9tZ1FzqmOE6pL0P/tmCfHYWz50AULM=;
 b=IOosAuk8W8yhNtYrZlDYDIaMEbg35IuzqQwWdliQgeJK7YG9zw3B5PaUhdnj3O4Rhy+oj98iaZO4hdG7XJ5A/NH0+eIpUNXYNi+efbonpDJ0y+2tfs8flVPgrWgRbeUSuzDa+krEyk5cK5hQqZCGic7B+3EtazHTM3woJ8vuJRj+JVtWz9an+yDWxNRwCUcTySOzlG/69yqgqIc3NYHFJn5xIJ6Lqx7ZiFsY1d6rKG9rCe/7hsRgPQQUQ9TPFiaaCH9tmGQXxAdF/fsVnVdRgGj3Qtt/KNl4x2m0WixFwyP1I0CRVMfzVJq2o9jfxcPlSIZogQZSzAGsP4OSdxQ/rQ==
Received: from AM9P195CA0023.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:21f::28)
 by VI0PR10MB8522.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:213::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Tue, 15 Dec
 2026 17:38:27 +0000
Received: from AMS0EPF0000056C.eurprd02.prod.outlook.com
 (2603:10a6:20b:21f:cafe::7c) by AM9P195CA0023.outlook.office365.com
 (2603:10a6:20b:21f::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS0EPF0000056C.mail.protection.outlook.com (10.167.242.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:27 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:39:50 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:26 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Subject: [PATCH v3 00/12] iio: adc: stm32: add mdf support for stm32mp2
Date: Tue, 15 Dec 2026 18:38:05 +0100
Message-ID: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAP16IWsC/2WNywqDMBREf0XuupE8ipqu/I8iIuZas4iR3DS0S
 P69qdBVYTZnYM4cQBgsEtyqAwImS9ZvBdSlgnmdtgcyawqD5LIRQkj23CkGnNzozDImydqGX7n
 RWqgOoaz2gIt9ncb7UHi1FH14nwdJftufq/tzlXDWaqWNmlUr+dQvnqimWM/ewZBz/gCsoKmKs
 AAAAA==
X-Change-ID: 20261112-upstream_mdf_v2-76040d99138e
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
X-MS-TrafficTypeDiagnostic: AMS0EPF0000056C:EE_|VI0PR10MB8522:EE_
X-MS-Office365-Filtering-Correlation-Id: ea02d60a-7e5b-467d-f061-08df5ad23a3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|7416014|1800799024|376014|82310400026|18002099003|921020|261021121427099003|10067099003|261022113327099003|261026140227099003|261026121527099003|261026130827099003|261022115727099003|261021130227099003|261021135927099003|261021123027099003|261022075727099003|261028144727099003|261022105027099003|261102123227099003|261102130727099003|261009223027099003|261009221227099003|6133799003|11063799006|56012099006|5023799004|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: LQ3neUu6mxLwNXp7h1hdP+rKAB3rg9pgRrOEGi4DQYCBFJYenx5KaJ9CW71mB8oby8s7TmaJJegUcl4DrXjAOL+AMIcciqDoggYpNQeHfJ8knbvmEtN79f8MHe4y2eq4gkj8TwDJmAbSBoLSFCt6R4OW37PVbBCol1iJ28fZANghafLcFLUYnGTfPtLzZnyZN3BLTupqz8RY6Ay+bx04bZ47rQMP8hQUP904jdsomaBlQv1hq0unN8VknJRbA15HlJBAZQ3ImtAqWdoRnJC++22TeNg/BHlrC+mfQ/VOU//mIPL3I+/mJw1nKb64OFpnsMbUSg9RZBm15TeRnwbZT8A2r3tct67FUTHCrY15oRepvyeS7HlPMAJQyzdfqJuLBeTfwldHqvpiZSpHoB5kW3eec9lyLR5hJAbOu+ODf3qhv6n2kf+L5UFCnvH4dXa6goMiYhJWUm0IAhLq2XZvBJ1JkIh+bv67ZERar/vNYmyLm66hPbG6Qk85MQnkKcjJXq5jJIurtRDUnVq3MAm6ax2HAhAcaKYzVc5D3c7yWjF7MMsD/G1kosBAGh0FvwhtyKBONrngJId37OSWJKBvasDMuHHMvBbRbQiqlgts0fZ10/PSya3Ia3yWdAQ7vi99QpaxfAZfTC82K2c9tBLrmt/Vjma925E65Xdvggk6d7Q5LrO00Tz0t6ckspw3pBm3otDQcUIYnMfko43Yt3afWA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(7416014)(1800799024)(376014)(82310400026)(18002099003)(921020)(261021121427099003)(10067099003)(261022113327099003)(261026140227099003)(261026121527099003)(261026130827099003)(261022115727099003)(261021130227099003)(261021135927099003)(261021123027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261102123227099003)(261102130727099003)(261009223027099003)(261009221227099003)(6133799003)(11063799006)(56012099006)(5023799004)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uFYXDLTO+YGpeJF8lc1KFJWWRC6F+yohYtfiTe2ev21LYWRqTzS6v9kcGMY4KUWg0jexse3PMihdUiL4ar4dxfhKfEia2Mu9Sudwzch2fET9WQ5uyFlP36wUBQdvDL8Tvo8DLhSdVboxXpHPLc1DKpiZbf6bSoqORZ0MHxLrOleuFAsizrRGiYJk5FfjGRr/De0lzeym+4UluhGPo8YrTPVKARaI0IbsicWEW6yKe5JsjhK0ZjKEVVJFpiy5mw0NpR8y1iPTKBpRNi1TzRd4GDSb39uEw31WRZ6m6rjAQxThsRTmG0TxlbOVdAmh8f6YKJkQcN2GeZXFYkHh/9LFZsv3F++gewVrvLukbAM2Pd7Wr5T5uadI5KbaTNk0Hpt2NvXwku3vzdLJypz0D06ecb4YZK1gHgxu3Mp0ZUrZdGOVKkjosILJUJWzKo9vBbay
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:27.5976 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea02d60a-7e5b-467d-f061-08df5ad23a3b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF0000056C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8522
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the STM32 Multi-function Digital Filter
(MDF) found on STM32MP2 SoCs. MDF converts bitstreams from external
sigma-delta modulators and PDM microphones into samples for IIO and
ASoC consumers.

The drivers support direct IIO conversions, cyclic DMA acquisition,
CIC configuration and scaling, synchronized and interleaved filters,
and external timer triggers. An ASoC DAI provides PDM microphone capture.

This revision introduces a clock mux for each MDF serial interface
(SITF). These muxes allow each interface to select CCK0 or CCK1 as its
parent via assigned-clock-parents, instead of referencing MDF's own
CCK outputs in its clocks property. This removes the CCK clock
self-references from the device tree.

The hardware allows each CCK0 and CCK1 pin to operate as an input or an
output. The clock-output-names property identifies the pins driven by
the MDF. unlisted CCK pins remain inputs. However, this series supports
only MDF-generated CCK clocks as SITF mux parents. External clocks
supplied on CCK0, CCK1, or CKIx are not yet supported.

The existing IIO backend interface is retained for external sigma-delta
modulators. The frontend/backend abstraction remains an open discussion
point.

Changes in v3:
- Change clock topology to avoid self-references in clocks.
- Change licence from GPL-2.0-or-later to GPL-2.0-only.
- Rework core configuration parsing: separate reset handling from
  interleave configuration and use generic device property APIs.
- Introduce per-SoC chip information for both supported compatibles.
- Restrict exported MDF helpers to their consumer modules.
- Rework PM callback declarations and simplify error handling.
- Fix exclusive clock-rate reference counting.
- Add device links to manage dependencies between interleaved filters.
- Defer synchronized acquisition restart until the filters have resumed.
- Add the STM32 MDF MAINTAINERS entry.
- Clean up headers to follow IWYU principles.
- Clean up Kconfig dependencies.
- Limit code and comment lines to 100 columns.
- Apply miscellaneous style cleanups.

Link to v2:
https://lore.kernel.org/all/20261118-upstream_mdf_v2-v2-0-7939d3c3720a@foss.st.com/

---
Olivier Moysan (12):
      dt-bindings: iio: adc: add stm32mp2 mdf filter
      iio: adc: stm32-mdf: add core registration
      iio: adc: stm32-mdf: provide cck clocks
      iio: adc: stm32-mdf: add serial interfaces support
      iio: adc: stm32-mdf: add digital filter device support
      iio: adc: stm32-mdf: configure cic filters and sample rates
      iio: adc: stm32-mdf: add direct iio conversion support
      iio: adc: stm32-mdf: add dma buffered acquisition support
      iio: adc: stm32-mdf: add external timer trigger support
      iio: adc: stm32-mdf: add dmic audio filter support
      ASoC: stm32: add mdf dai support
      MAINTAINERS: add STM32 MDF driver entry

 .../bindings/iio/adc/st,stm32mp25-mdf.yaml         |  343 +++
 MAINTAINERS                                        |   10 +
 drivers/iio/adc/Kconfig                            |   29 +
 drivers/iio/adc/Makefile                           |    3 +
 drivers/iio/adc/stm32-mdf-adc.c                    | 2200 ++++++++++++++++++++
 drivers/iio/adc/stm32-mdf-core.c                   |  912 ++++++++
 drivers/iio/adc/stm32-mdf-serial.c                 |  240 +++
 drivers/iio/adc/stm32-mdf.h                        |  275 +++
 include/dt-bindings/clock/st,stm32mp25-mdf.h       |   16 +
 include/linux/iio/adc/stm32-mdf-adc.h              |   19 +
 sound/soc/stm/Kconfig                              |   15 +
 sound/soc/stm/Makefile                             |    3 +
 sound/soc/stm/stm32_amdf.c                         |  374 ++++
 13 files changed, 4439 insertions(+)
---
base-commit: d922ed738439e1d5b4701df7f4cdd49a09925624
change-id: 20261112-upstream_mdf_v2-76040d99138e

Best regards,
--  
Olivier Moysan <olivier.moysan@foss.st.com>

