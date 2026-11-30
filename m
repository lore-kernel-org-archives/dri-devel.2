Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C515E606A68A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:55:36 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB8CA10E81E;
	Mon, 30 Nov 2026 02:55:34 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023116.outbound.protection.outlook.com [52.101.127.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0A7410E211
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:55:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a/Qlh7VgD6uFHutas7ORUVNVcte82tm4TwbWgiROU9bO7KxMb7K3sDjzquJ0+4WANwe/5i0zXe5LgrZU2O6bris5ShclpKby0N+Xk36Ou1rKay8paajNa9xJRK4KoOUEQymo3zMNgHpX8Uv968K4Njh5QLwDjVYueMehcJoxDMr6wflMN8XDfGdsS4cxQFLdA1bIQhS0gVuoH+Zn2Ztv72DiSFdyoqcZK/xDJDW/PFOiB4OZPwKJFmcaYWJT/cVhVlbCRDABaPlRlThkjoqS4yQbcNHQQbKN8jb2os1iYgfEWaOoOTIbw6q8qGcBPYYvvt6DBd2O1jfFGATjDZio0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nLTK6VncmzGr5SZASmqw5/lkxvT4Lsj+DAdF8kNAm/4=;
 b=wOoK94y9iZQ0r9VFxOxydgZ0ALwpTLIxtpAed9VgR9NvWnsSifD6rAT1iCgnEF6rN9+3K2DlncgZ1MRRXcD6ckjSvsG/97CUHsxhCjyF2ELiWjbVb3NR33RAsSNkcfFRdFlpRJfq50R/Wl8eZKeq3r+3ncTzmlLQdlx4NhdiXJ+PevBfbK4gPNYI+FYhsAV7dvR8e8aMulF9Uta/EsSPbIZ2DfCN/n46n4J3ZNJfi5vYcCsHJNR0YVqMsXcdniEMWW78MwFbM9WoTZ6vbHA3LIuozWt0OhLOv+PmPjdUhCQTlA9yY1ChU2H5sByLhhblepEWDsx2KxN8KCmOA9JtUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from JH0PR03CA0002.apcprd03.prod.outlook.com (2603:1096:990:6::7) by
 TYZPR06MB787050.apcprd06.prod.outlook.com (2603:1096:400:10b::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 02:55:23 +0000
Received: from SG2PEPF000B66D0.apcprd03.prod.outlook.com
 (2603:1096:990:6:cafe::87) by JH0PR03CA0002.outlook.office365.com
 (2603:1096:990:6::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 02:55:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG2PEPF000B66D0.mail.protection.outlook.com (10.167.240.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 02:55:21 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id C184C40920E1;
 Mon, 30 Nov 2026 10:55:20 +0800 (CST)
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
Subject: [PATCH v4 3/4] drm/komeda: Free the IRQ before clearing dev_private
Date: Mon, 30 Nov 2026 10:55:19 +0800
Message-Id: <20261130025520.766762-3-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130025520.766762-1-Luo.Liu@cixtech.com>
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG2PEPF000B66D0:EE_|TYZPR06MB787050:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: f1f8cf72-52ca-4a3d-d4d5-08df4e8d5fd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|42112799006|36860700016|23010399003|1800799024|261009223027099003|261009223327099003|261009221727099003|261009221227099003|261009220027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: IJ7csAgrqfRSn9r9X5TWkkv3gnF2CITnO0Kpsd5kNo8yuOck4rv8CnPTm/fBvD5/xQ5wjaDi6DwG4oxY99Jax89On7NCuggjF/RKYfoohNTd7SLCogIFHcUqKep1SPxR7byDWITxIqTQo342OOBgRmini5kM6VVQlmYPboMq4v39La8XCey0CwIgGkfcc/6mcLxo0FyvqcLI7irNn1/e2KALanU5yGFhF5h75LR6mtJ5XwJBsHk/bNPskxGEgQHwFe3YdDZkclGiRvFTn1hM7DFn1vycP75KAgFr0yv8HpFSPbeoSldNsSq7xsa7qW1yQ59QbI9NfrwkbkIPFrhauKtj5MsQxbTvsfxqJ1TiFdT61b5vVDOUIqrC9g8JJBSxStUJhznznYOpsJdnCHLH9O8ygU0uYxLMr6FPlVOQ7yE7z3+KzgTQmD6DF+OjvF3bpjUcEHv08XhvuSE1a+DyyGie4q6qhnZNVn+tle8b2CO92oP5vXlEd2pPGq5SpZarW0MKFVcdolt0JOtAO/7sliU0COwU6PtVfsRdhH7kPsVSy9Yr/BG/9jTrMFPmA9djljRzRpMphMbRCs5oJ26cra+d+6z9FBHLJtAPLnpRfHq087K1OdXYFkSVR1jMm6Q+4XDI8Hi+I7JW/9oWCMXou/stZxympc1zUQxjE/G8h0tW7rb+x2IUJ5imUhSZTsZh1c7pe19qJyvGwsqGZa/low==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(42112799006)(36860700016)(23010399003)(1800799024)(261009223027099003)(261009223327099003)(261009221727099003)(261009221227099003)(261009220027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8gyj28mf9g56HofPuWS8p+9vo5iQGhSPtwuPSESHXBHZ3E2RMeJl0NzkKzIm9rkRNsrgbm0GOszqeVA0sFBfIIBfulzSMoeHeQB2cHsSFJIVLgGEzi7NUfNpI9NIgY4/TP/f06zXzqgdH0pEJOQ4KO9bAuR87Nut1+xgfuJP0rsn/usVNQQDYVu7a0QCXkPZCtCwVPEg/8lyrlax5tQsfrjGYXT5pWwxiW0C0nSkqANOhQHJp4M92Ip1CvuRC/pcbqPjoWenNlOMH5xVV4d8wHlbC9AXTL3Fk4QZ7GgsQDFsqd1viW32dVyAKx38kLPziqvcTodwB/sNBjLIhsXzyYbdAmyTOQgPcTXg5n7osgcH2/u12cv6oQsJ0sf+MZ8Bov5bBOXyQaKB9X9l6IaP8Y1NBl6UXORGBJzwqduCfs03+yuAbl/ul+9UKQ6JgPj6
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:55:21.3725 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1f8cf72-52ca-4a3d-d4d5-08df4e8d5fd9
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG2PEPF000B66D0.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB787050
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

The interrupt is requested with devm_request_irq(), so it remains
registered until the device is removed and its devres resources are
released. komeda_kms_detach(), and the komeda_kms_attach() error path
taken when drm_dev_register() fails, clear drm->dev_private before that,
while komeda_kms_irq_handler() still reads mdev from it. The interrupt
line is shared, so another device can raise it in that window and make
the handler dereference a NULL pointer.

Free the interrupt explicitly with devm_free_irq() before dropping
drm->dev_private. free_irq() removes the action and synchronizes with
any handler in flight, so the handler cannot run afterwards.

Fixes: 2cfb1981dd0d ("drm/komeda: Make Komeda interrupts shareable")
Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
---
 drivers/gpu/drm/arm/display/komeda/komeda_kms.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
index 37388d45b31f..4fabe1aba25f 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
@@ -334,6 +334,7 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
 
 free_interrupts:
 	drm_kms_helper_poll_fini(drm);
+	devm_free_irq(drm->dev, mdev->irq, drm);
 cleanup_private_objs:
 	komeda_kms_cleanup_private_objs(mdev);
 	drm->dev_private = NULL;
@@ -348,6 +349,8 @@ void komeda_kms_detach(struct komeda_kms_dev *kms)
 	drm_dev_unregister(drm);
 	drm_kms_helper_poll_fini(drm);
 	drm_atomic_helper_shutdown(drm);
+	/* The handler dereferences drm->dev_private, which is about to go. */
+	devm_free_irq(drm->dev, mdev->irq, drm);
 	komeda_kms_cleanup_private_objs(mdev);
 	drm->dev_private = NULL;
 }
-- 
2.25.1

