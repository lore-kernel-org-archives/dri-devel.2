Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B50E606A68B
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:24:46 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F23910E815;
	Tue,  1 Dec 2026 09:24:45 +0000 (UTC)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023128.outbound.protection.outlook.com
 [40.107.44.128])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B7E410F6CA
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:24:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=igDbDxJOLbkM+oMXpKZNz4du9dTbJb9KLEYQJWMxlNK74zDGscUspLYjLRQhF6isxEzeWWWItlqyb36Bqhv5b6jHmmgwy1th6HyJ0WQ3XqnBdNC0boXDFY0h3tm9L2MNuoPrMt3WtARgH902hJZf4zYTlHSW25JH5U4EqIdtgXoSZHVylGOB8Rtb6f3UW0B4dgO7pwiOXEWOr6u7KhJZ4KTvRHd9b3ezixrwQVPu5HM4lnhlJNdRVFnWttl7B2dgIQLDUdaXHV9k0GqPC/ZKvQH6jNNMZ8pFGTbcAYglK2d9iSUxLrQQfGl5dVbsXb+0XknFd8TzXnJy/LIO05Jagg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ayknR4zTqQaWpd7qvpI5eFjeFnhZkso0jOaJKtBWR8Q=;
 b=ytDHgSB1z52/Zj92TNuWDdDOMCrR7URAA/Sv7FSy0zDAoQ2tZY3lFBNzOVPrmq5aQLUzyFmewmp+1gN3VMf/rI/vziO+Ag57B6OHi7/YphXp7fTD6q+P3ivxsBr+Orypz31oinvb8TgVwp8tMwFcLKXVNTlFTNX+yP4o6EOSYXXTDAr6QII+jZUqzQnsodjnzXRFwNhEDQx9Hk+DOs7TG+DgzMgK1jQXsHPhD4dq7yh450Co+qbvxqk3yJhgb42HvYPkqO9Cflp+ZiQO2Mxe5yylqdL9sy5gciesXxqra/pM0H4O3dnPUNMQf3p3MztxCbUZoSGjR/eRzMKo/OWmaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from PUVP216CA0292.KORP216.PROD.OUTLOOK.COM (2603:1096:301:220::12)
 by JH0PR06MB6601.apcprd06.prod.outlook.com (2603:1096:990:30::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:24:35 +0000
Received: from TY2PEPF0000AB87.apcprd03.prod.outlook.com
 (2603:1096:301:220:cafe::28) by PUVP216CA0292.outlook.office365.com
 (2603:1096:301:220::12) with Microsoft SMTP Server (version=TLS1_3,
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
 TY2PEPF0000AB87.mail.protection.outlook.com (10.167.253.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:24:33 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id E7C2940920E5;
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
Subject: [PATCH v7 4/4] drm/komeda: Free the IRQ before clearing dev_private
Date: Tue,  1 Dec 2026 17:24:32 +0800
Message-Id: <20261201092432.387696-5-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201092432.387696-1-Luo.Liu@cixtech.com>
References: <20261201092432.387696-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB87:EE_|JH0PR06MB6601:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 867f3bc3-18d4-4069-197b-08df4f8ce98d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|42112799006|376014|7416014|82310400026|36860700016|1800799024|23010399003|261009223027099003|261009223327099003|261009220027099003|261009221727099003|261009221227099003|22082099003|18002099003|261026140227099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: cwSL4WpRw+iWEi/79Gjwf2AON7s0bgZ/txzisoLmBGBptDUUrlBMf3C5gp+6OxPqzbgkyNen79Psc+iOxbTSYKA9cdIj3fYJeouWgIlAzjXd6jwhyGWZ3v8JFlM/RPVdegdRcVltz5dV+a/pksieeavvL4eedkRh/gayjshaC0TnkuIj9crWYKy9NWfbfRSOh9DqwzWWzRzBExavLTLrjPAoH1LPS2oR3Ns+qQlLD6q+dfDhp1VSzjEI4P57MfO7AjARmOmRu9dFtBUZUHkpWonu4qDVy/Z3xN4iVKeDp78g4zCQqKXIOxHe4bL6MI1NADRXzF/yeRp21jC1KNslwGOCRGNGj9F7HhH8jJSGjPg+umhgpyPlJrLgJ88yk+5pni3J1+ok5xWHSY1xIrHZz/cMRSjw9OHKtFH/U+ZZkUhmLpW2EX17CdNYKLYZfnFaiEtawhHdMfwk0t07DnkP1P8HVnOusyf38hRttIzXHNAI6+Il+y0X+/CWGrzwVeT0MRGHNDkY31I14XEI0rYP1e4AnJeRfc0vZH09FGO38+b6/G0HNkmhl8e36wU5Uw/7Ss6TXUECGQMD+Dr7y82o6ugy8Nt6fySaCtx+qrpRjOZZg09iyQenXqA81axp2sYPkIqZY/CvbfhM3JMu1d6knlKXV3o3srSiy1ML+oALCt5v/CGXyOFE128yKhObDgfavxAdMIFWqqjCYt0Kb1XV9Q==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(42112799006)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(22082099003)(18002099003)(261026140227099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Z5f+L9Z8xpC4UqbIeLwzPknrnPXR43s3aUuCjI9EBztTUfFJmgzxt6SxKGIbt2gJxnHlbxbthX/jy8Xo0WujUzTIOd0/agur2DaJAXvL/IyajFAKxDuagx1W9I9k8pSnU/1pcJlYtUoH49FBMWR4puy5kKPByvic0nDvxbvrTlpn2OAwf2TZnbw27axGcNJfcbzgDGXOYfbZqNSC0kr0br6X+siegtyFeSMtDJpkeXv8aVzwve1bTGvkDDSr0AdbGXOrLu3V8FF95MNNxiaC/n99ZiuqtqIHA+MWwnvJhFzXMsIYx0imYgnGibI9fIa6CZ2iVdDHuju6BVgFuLqt3Pdmy4l3Pq8TI7goV/YyimoyihwPBe3IhaLsDUd6bupYtvbxRh2g8dmhaz4jqSRIUmeL7CiH47nCEOxn0GORN9y4N3Q7vPLg1cKHWXSr63hC
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:24:33.9850 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 867f3bc3-18d4-4069-197b-08df4f8ce98d
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF0000AB87.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR06MB6601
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
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
---
 drivers/gpu/drm/arm/display/komeda/komeda_kms.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
index f55770511276..ebf4459eb209 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
@@ -336,6 +336,7 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
 
 free_interrupts:
 	drm_kms_helper_poll_fini(drm);
+	devm_free_irq(drm->dev, mdev->irq, drm);
 cleanup_private_objs:
 	komeda_kms_cleanup_private_objs(mdev);
 	drm->dev_private = NULL;
@@ -350,6 +351,8 @@ void komeda_kms_detach(struct komeda_kms_dev *kms)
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

