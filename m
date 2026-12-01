Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4EF606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:24:44 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A73C10E202;
	Tue,  1 Dec 2026 03:24:42 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022107.outbound.protection.outlook.com [52.101.126.107])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A3AF10E202
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 03:24:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bn0nrbCHnbnVygRbOYA+AcohtN6o6xytSEfyMsVZcpYQK3OdzXBr7McjI7kln3ndpVnmkMQIXqmqI0gYycVdcAlHYE6/zqBKEOjPw4sCTwUolJqkmV4WCDspLbOhBDFNDtT3GOP4uoY5l49+2cS2hDBFmjMqC4ZeBpfytnMa2P+80EGj+q6w5GvtgaZ5gEOve5T0PF19eJzHUuC3Ljypzk6MINDVCZGYy7PLPaMyXu5gcuKorrYwpCQDQC+9rcXiWx5ZUmgmGajfgIpq+GcG1ze66hGq1ajLDcVgLutVp1tL66bBhM9rtN2daUuQG3yzrj8fvMh0nB3J48a2G2Uvcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hr0QCIYURCbE6kQtIVN5tc71AnIBP9IDBhLql+PGArM=;
 b=WZMiILUovouuKsEOF/vCEUzITob/FXjnackAaEI5etUTeCXHS1P4x85QXNR15c4AiTtuvC6TBnnyJzxzOVpKCtLWB566IrOrc9EssNsmYFxsvInfngDRwLDApxB+Huyb/bKeZQ6DjmGl8iiws3zCJ61XLgBr37o96A6iVkimQijCvWRNVGMpX8GFVCcf5XIP71yy4ufgwS5/OQcls4Tye0j4V6nCyH5Xqge1s45hh9XDjZTCqumswh8pQtpqlIXuY1o4dP6InfEK+rBTlZCgOrV01J1LF3Net2eeWWX6zpLpE743wu5qHNyw72m+L4K2Pg5mYP2KyhDrNjZTWNmXCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from JH0PR01CA0145.apcprd01.prod.exchangelabs.com
 (2603:1096:990:5b::9) by PS1PPF71CEB311D.apcprd06.prod.outlook.com
 (2603:1096:308::255) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Tue, 1 Dec 2026
 03:24:37 +0000
Received: from SG2PEPF000B66D0.apcprd03.prod.outlook.com
 (2603:1096:990:5b:cafe::4d) by JH0PR01CA0145.outlook.office365.com
 (2603:1096:990:5b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 03:24:37 +0000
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
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 03:24:36 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 33FC640920E2;
 Tue,  1 Dec 2026 11:24:36 +0800 (CST)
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
Subject: [PATCH v6 3/3] drm/komeda: Free the IRQ before clearing dev_private
Date: Tue,  1 Dec 2026 11:24:35 +0800
Message-Id: <20261201032435.969586-4-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201032435.969586-1-Luo.Liu@cixtech.com>
References: <20261201032435.969586-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG2PEPF000B66D0:EE_|PS1PPF71CEB311D:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 566bbdbd-8069-43f8-f67e-08df4f5aa094
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|42112799006|1800799024|376014|36860700016|7416014|18002099003|22082099003|261009220027099003|10067099003|56012099006|261102123227099003|261028144727099003|261009221727099003|261026121527099003|261022105027099003|261021121427099003|261009223327099003|261026140227099003|261022075727099003|261009221227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 2lD3Qyw0uZnHC2DENQZL1eunk7yfRPRZtmO2bCbQ/S/l7+9BC8IgFcZmyQGmFzGdahC3vh2wfLNJzh1Qg8nQgH6dC1zPSifHIHyPIOdRIZ139/Vdm2Kfj07V2QnLd59uX+U12JkQ0MqwoPuxNDvH5PnQDLbrYqE/bV0mucoyymc9R+m2Tg2C1Y6JdF7PpleaGENTwfKNuzH3H+rh6Fd8azvlslNijtC2JTxPfLEw8IWdPpiPjMRXO1fZMyrOVJAm1slz3jlB1i2vp1ynr8447RgAOHWAdTVl5NcZjs+sIDdqrP9nc0ll5XxC1UIX4n1VMpuH3+fN5/E5TPf38GqDizRLd/sYQG8albVXZXyTjlhS6PxJ2bsOGFW1QGELVPYRZKlcH8mFmWJOAne/t0pOBfJKeUbNGiECqr7/9cJaVLgNiP/URrB4JyRd0ZjUpymrZ9WmzsvG7FnzGKDg7CnE1P5HMJ6bWLoHp42kCJWucK3qtcec21zDtVe9rpXOS+ZK52H52EGOEHUQZxmGma7U8elE1FX1F+PyCX5ZVYA+GUmOSMzHT1ppirJrlyimd4KSIblYVZsCI7+S5ARgEOM4y2zRlpqlXxlVOM12gJj/0jP+3qWiX0fMI9eV+gH830M5wzdYfXgbhkRClvVhUeee0yuCQfYtTTBI3+Aq/sCLGlSuMpse7PBT+pyJz5Za5uxYZlTjscKrsbycitTJKBaVrQ==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(42112799006)(1800799024)(376014)(36860700016)(7416014)(18002099003)(22082099003)(261009220027099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009221727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009223327099003)(261026140227099003)(261022075727099003)(261009221227099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +zx2vVSZIEUxEuCb2aq70MNbSig3Cj5iUrvOGnqu0MLlAkJocABbYjDHSuS+8GIZLU8IHw4chEMrROsV0nDoxfEc7rheN/Gqu/FnE1VqbvWmCM9DODskc4uAZVRRA+WhlZgedN6YXacj6i0IRvPhUNSvnHq6oSXVhfUQwzQ15t7DhUL2BAFmTfl/Ndi0riT53iYg/mtq/LLNv2ABZOMBC7MRbDfPsEcpukURey/xGlDfychWJeedgVgQAP9ICdd9X5tPOLheuN388YOS3eux6r2SigBL2WcLdJ45TkbBixFPPut5ukTzPo0nxnWqG5LxXXr1LCxvrHSoJx36S7MPyz/R6qA2mY8ih+fRZnwP3zE721vAA8Zk0dSoBG5frduaJFuFYaal3iouzIcKnU/Eh7Db1cuQYUBueQzlrFqFobY8ALvrdcMpKZS/jSToRfoI
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:24:36.7962 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 566bbdbd-8069-43f8-f67e-08df4f5aa094
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG2PEPF000B66D0.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPF71CEB311D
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

