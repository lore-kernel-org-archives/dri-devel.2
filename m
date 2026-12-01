Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F031B606A68A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:24:41 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37EEF10F6CF;
	Tue,  1 Dec 2026 09:24:41 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022116.outbound.protection.outlook.com [52.101.126.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D8C210E732
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:24:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dKiW+eNPga37kI8Izf7vC8hlEU3qd9ojoHhBoMQAU6ZrrTa99bZfP/YkUK7iH1bzxYP5GysRNd0h57iZ0yYNL29mdLc4tmmqYEQaGXg27rjrr5MyLextWMc2Dw/OhPIvkDJDAdMvXmoPGv0iKYLqG7yEJbeZTm+DDeSW3yhTB/I+hCBVRDP6xb0lNjNRl0xYdYfTQVZerlLTP9xo0BsrEUaKqclwzGvrs1bWfM1AWWvkxN+5BMp4d1UbchvlWN1w9Tn036v3qPQ7z13V4ZJFVfODh7kUQhGESAdYlfmUsnw3iA0IXSSRbmp751hkDWCFZu2qNY4FIKCDFXhWXN8pUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OIIPVhtw3TKG48JEwLZ9sG85oPcHoZOSlXd90mEYuoE=;
 b=GQUn2Of1XGTiOENCPMFLUQismnZ2yKgnF2rJJaZjHEtROJ/YcTlLzFO5gWMqePn4BLeTPBmNBYm7w6z7MSCvEm/ISPkzvEZVxWx1DyxPGqi+g+NlCo1MSE2r8yBrcLhF94qyApERHAdWjo7GVXt5ggTjV3xm7bjDiUJY5DyZu0xACpQBCu9Cdhd+zpQSi0OqSRZui7CwKrlJp2SIR0SMwmpdFVGQ0mva9+LgO3SeKCj6yCaCEbqt2HANl77lVl8DhppfzCN3N3TB9MnA+8QsOWxAT42FaZU55KePt9LUgdV9IUsqkirnzEURv7CCPaVbunh5QDoqCjA8ZDfXQICHeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI1PR02CA0041.apcprd02.prod.outlook.com (2603:1096:4:1f6::18)
 by SEZPR06MB9008.apcprd06.prod.outlook.com (2603:1096:101:33d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.5; Tue, 1 Dec 2026
 09:24:34 +0000
Received: from SG1PEPF000082E7.apcprd02.prod.outlook.com
 (2603:1096:4:1f6:cafe::e) by SI1PR02CA0041.outlook.office365.com
 (2603:1096:4:1f6::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 09:24:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E7.mail.protection.outlook.com (10.167.240.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:24:33 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id BB3F8427EFDB;
 Tue,  1 Dec 2026 17:24:32 +0800 (CST)
From: Luo Liu <Luo.Liu@cixtech.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau <liviu.dudau@arm.com>,
 Russell King <linux@armlinux.org.uk>, dri-devel@lists.freedesktop.org
Cc: Ayan Halder <Ayan.Halder@arm.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 Wuyi.Shen@cixtech.com
Subject: [PATCH v7 1/4] drm/komeda: Use dev_err_probe() when attaching a bridge
Date: Tue,  1 Dec 2026 17:24:29 +0800
Message-Id: <20261201092432.387696-2-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201092432.387696-1-Luo.Liu@cixtech.com>
References: <20261201092432.387696-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E7:EE_|SEZPR06MB9008:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 9f36b2e6-cecc-47b1-3ef7-08df4f8ce930
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|42112799006|1800799024|376014|23010399003|7416014|36860700016|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: xmsxQMJMpS9EoL6FEOacoOm42M9M9oUv8oqdjDJntJQMq9CATt2ehFJA2K63XOTFYEI42wFEkelZDD7zkHsNFxRcBdbTpLqJ2Xr1GDl3sAmb3wYSzxnfEIaWN8uTiTBgwBmvWgUKFxFwx2otOEEugCrfzIoesEJHYGuCoakkuFgMSJl3b2ZVmXAb4ZDANNs5TjZwZaFNv1y+miNha9qm9LV/MBQU7FOCGj5eEUE5hgE/rLOt3b29rQKI89Y2s/UoTEKlxGyyCDAXcCZjAQdjBmzkdl13+0Obsqilw8d64BbicjOicn9ebO0DEa7HZmvJDIQvnBpV7R7KAhFahZOO3vsUhdvzhWjucK9qqoNAS0vQYtOn7WuwxMb5dFRklntKolLJ6jSsGebH6tgvmsF8ytBALJQ85AAmXwxkbBmt2KdiO597BV/+BgNdyyu1ceV8A9mCIFRgpxb63c+lfrIEGAE8ViOq8zaMyEsGcFokQHdFpbKrc82aY44x9xMraOQOByW9XL3V/PRWg+nxU1j4SEf0pad2W/Eoo2xYybNQOzg8w+Yez4pEsGvkNIlj9qe1P6YT/DmcCxJXJInNTfg8dfZmgqd18xP7qKaZnIcSnM57ZacJragbZPRU3ol3Z9vLjb1pVNoDfguY1DbKIp1udaewaIphY0O5ChwkAt7xpCeWztivJeAHmdzBvnFrD9VzmJBVLETYHFhHTL8LUiRM6g==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(42112799006)(1800799024)(376014)(23010399003)(7416014)(36860700016)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZCl7fs1BO0WQ4UAKIMnZrHArd3iXiHBJNZdB9cyCRswYSV5KStzmYVf6Uy23LJLD7bbrP4JVU/TfAPRxaAj8T0CuEFkSaVipLXgvBsfcwcZgtJq3DOIPa/R4WYTWE7SkPFLPNvIwAWLgYO4R+HsIQBHApxiiDFuedwfJjpW9MWLQ0lmha7IWHrRBLfddRs40ajt8y5wav06EarK7usVZ0YehDSmur+9vg9e2wP3exjkjvPbeZAcuHwhWCYUDNDG4HIoC/vZVUfyYy9Bs2LVLNLyo0Ju2Pt+moqduu9fpO4I7KexKcoOwv+0Ox3qPUQC2disC6xH4TcAL+cglpEk9w+oyzTXE/0dm0oizTT2eECuyIDpVNjJ0vr5gpJOYVrKkaZEES8TQGQD/qU5T3zYcjzQlk7ymRT4nN7HDVRsDKGjxY6u0Q8qDmPsaiRIEd/sc
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:24:33.4500 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f36b2e6-cecc-47b1-3ef7-08df4f8ce930
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG1PEPF000082E7.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB9008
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

komeda_attach_bridge() is called from the probe path, through the
pipeline setup in komeda_kms_attach(). Report a failure of
drm_bridge_attach() with dev_err_probe(), which also keeps
-EPROBE_DEFER silent.

Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
---
 drivers/gpu/drm/arm/display/komeda/komeda_crtc.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
index 21445385b245..fad278d6ec18 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
@@ -616,7 +616,6 @@ static int komeda_attach_bridge(struct device *dev,
 				struct komeda_pipeline *pipe,
 				struct drm_encoder *encoder)
 {
-	struct drm_device *drm = encoder->dev;
 	struct drm_bridge *bridge;
 	int err;
 
@@ -628,10 +627,10 @@ static int komeda_attach_bridge(struct device *dev,
 
 	err = drm_bridge_attach(encoder, bridge, NULL, 0);
 	if (err)
-		drm_err(drm, "bridge_attach() failed for pipe: %s\n",
-			of_node_full_name(pipe->of_node));
+		return dev_err_probe(dev, err, "bridge_attach() failed for pipe: %s\n",
+				     of_node_full_name(pipe->of_node));
 
-	return err;
+	return 0;
 }
 
 static const struct drm_encoder_funcs komeda_encoder_funcs = {
-- 
2.25.1

