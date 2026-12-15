Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB8C606A6AE
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UxrPcxlx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D880112144;
	Tue, 15 Dec 2026 17:38:52 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11011012.outbound.protection.outlook.com [52.101.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18A94112113
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R6922ThZTdaRKSh4ibyzcaxpLv44Lke0D2wLGDSYhx18viJ4qwcM+LX2Vs46tSukEGq6zSK75kVzsfL/be4pcYUGHIkZ5f7xGh9ONRzJYnYTDEWqoa2Rxyo6otHIqR/YMpa9CA5N3sq/quk04KNwvJbT2LN1Iht0aRyODf4mPiu8UQyvBWhlQtvfK6b4imspNcwNcDJzwY09pPHY8IGARpQTgZR9Q4MeB1DZWSLFDbik44FSq8IvXKF2ZjPi+EjNqvcKv/qyzvcdVFckVFfwnVbDzjqHPu2B1vp5n2ujDIU1FgAClZB/gbiUZG64iFDoQrqMBSl8NpG2b82JTT1wGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GcO7WNpAbZP5MzmZIiP8n7c7zH4sHHWvg7vbby+tfSo=;
 b=OdZemFkfiNWy91yJelxMbNrbWCo2A5XEB7xvkEaBhRKcLuPiWv0FqK5qAzHNNk+h22WZY0bmRgU5sxMxpm2W2Okh/h2GNua2SQK9j6v5P0GyRuflrwN8EH2OdotxhGUQHUsziXY3CNWlROs3S9xmFwi3d7LlmEpv4oqYOKeO7C3hR3OodjSnmtzjNQtHC2Ba34iFS7ap8CyfjehLLyTej8ni4hapaszJoIEVnk5Ncx2himZ0N85HcyllbVkUiQYJMBzNV2PqoA9SDN7Gg6qCcioxyEtUQoZOQkskDfzZJwiZRnd/xttHOuQeJraA0fikMQrIygCEQKZqOK0gA04Ctw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GcO7WNpAbZP5MzmZIiP8n7c7zH4sHHWvg7vbby+tfSo=;
 b=UxrPcxlxGXb2dfPsYhcK+owG+8SRAMwNViAqiGAccrf6Cb9AAXGuL0rgo65CYNR/BSY8Nwuaw55OUTCX1qYLbfBTPioRw592hCvVpnJuBjru+MZHi1osTHI7sOcfaqpMyWqxcwCKrDCTWJ6FQegXJxK9DF1R07IOZTkvudBD0xZSyNbrD+fsMRm7FbsksosvtlKb8XDqRz2nofTyn4ntbGhAtdfE9iZ1C5wNZUVaSmvBjq6cnkurDfeUFYh5OLNngZnd7LpahfgV6P+47EP1XcuNDJVOtlKIv2xNHB1RIJvuAcczzrfp7ZO80fLAZDekjcL5NK3bD4o98LZjI2EQDA==
Received: from PR1P264CA0087.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:345::9)
 by BESPR10MB992201.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:b10:147::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Tue, 15 Dec
 2026 17:38:38 +0000
Received: from MAD0EPF000008AF.eurprd04.prod.outlook.com
 (2603:10a6:102:345:cafe::68) by PR1P264CA0087.outlook.office365.com
 (2603:10a6:102:345::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008AF.mail.protection.outlook.com (10.167.241.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:38 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:40:00 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:37 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:17 +0100
Subject: [PATCH v3 12/12] MAINTAINERS: add STM32 MDF driver entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-12-62589170d6fd@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AF:EE_|BESPR10MB992201:EE_
X-MS-Office365-Filtering-Correlation-Id: 9568fd2d-d400-49ff-4073-08df5ad240d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|7416014|36860700016|1800799024|11063799006|261009221227099003|261009223027099003|921020|18002099003|22082099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: CKQn2QrlS3xlH1GiJjOyfB3adIcQAxH/MgMUdhGhWNYdACPiaGf9fI5KEdUqbcgaiymgL+j3BdhNHovIIA5rsY+QZJUZvQyyG0nZiC9MgeOWFn5utl5iIR4DndSJ0oYFG8AnanFo1RsJCKewAhVFa8UCSkv+YMlfEpx6iAiMxjFEWtw6foNC3gwatpRCK6mpWNJYu8PJB8MRSSBjoqz3EMVXF7ZJW29ytJFmXFwT6gFm6T6HNiZxAdSvrnJrAzUoXF1AxzgEJqyDNPapL6ur7+XQ0IlY/vhmr9DyDNT89m0atSGOpcOL0AM+/HiZjigKIfKIffKyHo+Fm+8gqZGeYuKyKKd8mk9Ewe+ykJ+1M+3Ok0epLxth6Nl3FXLXUJRJ1i8lYHrvDr3rw3s4xZ1EOCuWZnuOuq+uJKhjR3MLsFskELI7IATfv+LqPp2zv2zqYezJgg47h+W265B/1vh3Jsc7SRBB7H4TVYN898GhY5NKiIkirQcu7EJ5Q2QSnlShOn0123UhnEZvq+7G5y3SPhyRvNOM90Rky0gquJs3KgWk2stj7KYycAcejhTAZf7n+AntYUG+EefQMjw9CbG4W/Qa77/TIFDe58pe0qjgchxcCiLNL6lASPNb23Zz4ICEZrtZuEc10KecDkxoyOKhXYcWPFvGyCLgFHIu9/dAq6UN/+zOWDciD4G/FLPLgQAQkIOZ1cQw/Ct05ed9Nren0i6+RLEk6kGiJ0T101yXXQqnmGTDBESnt+pXqQWZFwq7
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(36860700016)(1800799024)(11063799006)(261009221227099003)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(10067099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gK91oAh3y4OLfZ+Fd0diVVp2puyT9mR/pBPutTUYLjZTaIAk/SISEY4CwwIIYZ5IUUfW9OzMO3w9Lob8fcIPgPHXLD0432VuqU7bpPy7ewKByuyoZagjTEfgdxpySNq2CwNOrQld3Y5b6eDWfuJlp9MFFJm66z3NbWW9bBO5/x6RPS6WQcoPtWzWuuF15M4rKUC0ClmPJbQ7L2+qDdUqgouaKAyt+c5YKzaRfFe37vN8OWTzsfZWvquVcvdJi+sAllt802b+vUtaafeywT8oKK5FYgK3HOih/eBA9/FwzmCYGsJqMHFPqK7HBM5F8BsIygAUhSdnL6Sknte3i7jWXtMsg5CwPGylCM7eCsZ7wCyI7pyQJAyPJvYqTzNkIoHQbNcN6AwkfbjOgs/O5vL7CaINTcymJNK6TF2uM73gopzRH227hNuYG/l/1+u87O0b
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:38.6293 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9568fd2d-d400-49ff-4073-08df5ad240d2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008AF.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR10MB992201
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

Add the STM32 MDF maintainer entry.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 996dfba9f58e..2039f1fc5daf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27048,6 +27048,16 @@ F:	Documentation/arch/arm/stm32/stm32-dma-mdma-chaining.rst
 F:	Documentation/devicetree/bindings/dma/stm32/
 F:	drivers/dma/stm32/
 
+STM32 MULTIFUNCTION DIGITAL FILTER DRIVER
+M:	Olivier Moysan <olivier.moysan@foss.st.com>
+L:	linux-iio@vger.kernel.org
+L:	linux-stm32@st-md-mailman.stormreply.com (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
+F:	drivers/iio/adc/stm32-mdf*
+F:	include/linux/iio/adc/stm32-mdf-adc.h
+F:	sound/soc/stm/stm32_amdf.c
+
 STM32 TIMER/LPTIMER DRIVERS
 M:	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
 S:	Maintained

-- 
2.43.0

