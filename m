Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAA2606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FxfeXE/s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E9CB10E2BC;
	Mon,  7 Dec 2026 12:27:18 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11011004.outbound.protection.outlook.com [52.101.65.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59A3510E2BC
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:27:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dn5QunvU+ekerIMjepInmgJhdjO04hLDZ9JoHbvePC5SsUrihg1Izx2ZTj1ODMRS2zqVWjHd1ld5YRVdNGPUNXvdNPZ6ekMTDP/sGdGkx4qDdDfQUPKoBgdJUlXq4Iz/Umt43CUlGA6errD55rK0oFIx8XDnl7B1fcOYOsAgMppbZUFeB5ny8ihAtm4hnRoXvWuDu0EY2jy6TwQqRUfBU2YsjhcHYS5bWCHSqQbFs9fzuCGIRsAkSzVYXDR3yxe8OCsYmTw3XMYoqnnBLEo93Ckdt6LKX1ExHDc/eShSSkvKLoMwbBCwwA0seO17xDIgEZHLXJAo7d3vBkV6sRHlDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tsgG41hntQ8AgNO0SZ5yvfklV8p//V1odgYjUVfJKgs=;
 b=x+gaw24Qvd7kFxGE4qp/RAXrPSH6baA3RXQVNfD940/d8fTyA4tBerOx0T8xlE5b272tWeBmpFf80c5oGfuaoYjnpU03I+eFt1CWi+jSHaRckbDG6lJSr11rxvTXj1YoNPMayF6DocqDGnPEJSwCWsf3IUN0LgsFuclC+EKE9F48tYqiN2idbqekAJDtkffp8o80SaUTTSeLdNV1F69V7xH+zFnukbpS+QkPqp5KgA7OSc6hJMpmqTA0TgY3E8MVsEQiERdbhKdM/fkB3vFU8dLD8uW4PMNftIUJMZ+FaNJpY3BdMCpU7Qx3+tkwba2fgvMIt+DK+nMo+Eb7DMrUCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=amarulasolutions.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tsgG41hntQ8AgNO0SZ5yvfklV8p//V1odgYjUVfJKgs=;
 b=FxfeXE/sgIJZ5+A0leSgdb9k2Uwm0p76muNtXJO5GgGIi5VNkcWfkvuEmJqOx19pTowT8cpCsR+X0hTqRZvsDSvi8/n3zRfD8raGIFyerHsfAgHhR6onhhHYrq3tiTHDbRqoln3i8sXPxRHjquS3PlglAyIWcxZtSGzsEOQ50QJh1EdxNTkscm22pP0L5nmxJ+gSXeIOXYdD1ZpaPuiPdtgY51wg3XU7TSA9wk4uQdgu7N/Y60Gdcc7e4gGFx9EJ6zXTCGcmW6K+GxDvXzjGBEODlqQA1aTUZv67IV18UqgPPwS5i9cZytcOuoNr2V+ewY6bsBGxXS5F4uijVvDNNA==
Received: from GV3P280CA0026.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:b::14) by
 PA1PR10MB9124.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:453::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Mon, 7 Dec 2026 12:26:47 +0000
Received: from WA1PEPF00009B3E.eurprd05.prod.outlook.com
 (2603:10a6:150:b:cafe::5c) by GV3P280CA0026.outlook.office365.com
 (2603:10a6:150:b::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 12:26:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 WA1PEPF00009B3E.mail.protection.outlook.com (10.167.242.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 12:26:47 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 13:27:14 +0100
Received: from localhost (10.252.2.189) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 13:26:04 +0100
From: =?UTF-8?q?Rapha=C3=ABl=20Gallais-Pou?= <raphael.gallais-pou@foss.st.com>
To: Yannick Fertre <yannick.fertre@foss.st.com>, Philippe Cornu
 <philippe.cornu@foss.st.com>, Dario Binacchi
 <dario.binacchi@amarulasolutions.com>
CC: <michael@amarulasolutions.com>, <linux-amarula@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Daniel Stone
 <daniels@collabora.com>, David Airlie <airlied@gmail.com>, Leandro Ribeiro
 <leandro.ribeiro@collabora.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Maxime Ripard <mripard@kernel.org>, "Pekka
 Paalanen" <pekka.paalanen@collabora.com>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <linux-stm32@st-md-mailman.stormreply.com>
Subject: Re: [PATCH] drm/stm: ltdc: create blend mode property
Date: Mon, 7 Dec 2026 13:26:01 +0100
Message-ID: <179664618952.102277.12839385262885065138.b4-ty@foss.st.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261028131823.2649142-1-dario.binacchi@amarulasolutions.com>
References: <20261028131823.2649142-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF00009B3E:EE_|PA1PR10MB9124:EE_
X-MS-Office365-Filtering-Correlation-Id: b22c8a09-c01d-4d95-46fa-08df545d5c8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: I2Xtom6u2ub5jIg3rto+e+LaUREt900DmhJR+j3SS80drhLiYQCPaR7uSIevmGNHi4IHB+0OcT6UzUsdmDVSjkzuAXYDU6gzZeBHsMH2fJQlpxKRVHOEtB91UKrHpMrnmS/fnwriwEm+yh5XNPz6HN+m4Q9JOj+B9fsuVWLC8dpyJHab0A1ssxKyHkgM3fNIbtJuw+ejNqPm5d+/jd9RuPQltXjvYllkUfG+AlepWPx3z/u2vaacAtqSV3goTBT6Ke4C3Tg+sREM5gmkzn8gkMIJ4IfLHN6ChJjxzJWh9S12lLf0g14kgyNThCcMP9O6k2D4e8tTiv5mZKg6EzzwamOTqHE9Le0F4sPK8D0VXZMgwAoL8UxstpWliHWWV52VOFju5+fZzbWVp4JVQr7PUUlC+wgEJzHa5y5YfgfY70f4P9JkNBMEegpXgJZv5z/FYPSaA/Lhmmi3Fg4wu+h5tG3w1Z99DURcbDWydRGG/uMxAej2mHvPgsWz61w0NK+oe9+VDy66HtMi9M8tTR0tNmBzfptRw4f4JKjdLfqdBK4lp+DRZMD5wn6/Ha2aT+ouGJKJvvNTZXftEFlJjpv2d+2GFrf5j6d8CzWmD8gHyCwapu93idjuLMVp+vxfBzatn5o0jBM0yjE8xSSI3T9RPeIfyvYVpFFuXi294gr2z6C4jYIhpHfV3L7A2ubXBlkoADzM3SVvKoVcI7dk1sahuw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qQBaN2A6q7zp+Zzrilf8wkK6DRzs9iJmFuAnOxTK6Hhgx0UVaDHraQIKmLUFrSZbLkQFoxJy8vXmy9syo72a4NEUVg/PHOqneyF3WXsunEk9Qf1Eg06W9Bfq0sEeSyr+PTCKil/ZNzyS8/Z81y4XEDJhdNtO4cjefNCqKdLafWMkiFsmgw51IVfxrU46jI8amaecbDYqS051RGNj7PWMzalmx31ED9ljzCfu2ozsDwIvPHardNGf0pxwVsUkR8uwCqYskFHna3D45IyEUWiZQYWjCC0YqqKSu8ggCGBoMFhMfdqtb0oWwZINOvi/Ar4dJMue5G5aJTogHCesGqD6VcD4RyZFvxeptYyXC+4gtnvt9vAA627XHivnbgZApRpHO9bdcc8nD4/Z+9Ef3eJOjxRejkb14JppP77vVVZvCF9b+PZ7FEmPfjprF8U1VLRx
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:26:47.0304 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b22c8a09-c01d-4d95-46fa-08df545d5c8d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF00009B3E.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9124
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 28 Oct 2026 14:18:18 +0100, Dario Binacchi wrote:
> After commit 860e748bddcc ("drm: ensure blend mode supported if pixel
> format with alpha exposed") we get warnings at boot:
> 
> stm32-display 48010000.display-controller: [drm] [PLANE:37:plane-0] pixel format with alpha exposed but blend mode not setup. Please fix.
> 
> The LTDC blends the pixel formats with alpha by straight alpha, the
> only mode implemented in the driver. Create the blend mode property
> with DRM_MODE_BLEND_COVERAGE only.
> 
> [...]

Applied, thanks!

[1/1] drm/stm: ltdc: create blend mode property
      commit: 683dab0ca8a4487def33a7689da77f5eed51fca8

Best regards,
-- 
Raphaël Gallais-Pou <raphael.gallais-pou@foss.st.com>
