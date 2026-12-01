Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64395606A331
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:24:47 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 315A610E361;
	Tue,  1 Dec 2026 03:24:46 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022116.outbound.protection.outlook.com [40.107.75.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15F1910E29D
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 03:24:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U3KtojmRMguGAb8OjTKQOvLXmRezJXXaK3TRhyIdLEKj30DC5VR6GsAPVd1QlgNTBNGLDIWVsDZWzigp4cg6C7wa9egTX3KgRnj5g2C71HsHrRdeXW2R41r3eOCL4GBOvxp5uDalNsNsxIZv/kAnkrWci2IiJ0T3tEaS8+LdVh2JMtfpzpskmr7UWKQ5uWjUiI3cX2VUd0FpRYd4SEVEKLoUlhwDdtNE8PSEJp0nG/KC+VPZmHVKB5HAKLsH1z5iHdZY1pC9XU6LRufa1X6GTeAqyY+sdcRJyLwxcVpHbos1B6XLP+HnU+x7ub481Bdj7SWg2efrF4gIQ9452asBow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w30jLbTENKNB87++IbP22fQqVciEN1dm9ZbkhE5DaAg=;
 b=GvcRT4K5EBPMdYHD1UzkxgzKYjplMGkYVLnNcmSBexavsIJJbYd1XzZMhzg31DprYFKqI35f5BOGPznSW9uWzNFriUq7bTsw7g8xhxuCaHv7/9xy+gj4md+Xmlb6Rnu+ZSwz1kbPezdeHzCmAKC0iQ7UMSXFvfSIT7QitgklPszlMP2WDuAXNUvyiJgt/LVaY7d2xa3rGzUtkDV8QgAh5snJxDxLvhewGcUxhrkkxTb/ANcFDZp9K4CQGZDTtYVD1pEfm6qOakEZ/BWFRFrBE2sTjdXBKaFlYc4gQR95S8wdhOVQARwkB+cB3UA3XqeVKdtbdZcR8YlRcHzLrHDJuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI2PR06CA0002.apcprd06.prod.outlook.com (2603:1096:4:186::10)
 by TYSPR06MB6648.apcprd06.prod.outlook.com (2603:1096:400:472::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 03:24:38 +0000
Received: from OSA0EPF000000CD.apcprd02.prod.outlook.com
 (2603:1096:4:186:cafe::42) by SI2PR06CA0002.outlook.office365.com
 (2603:1096:4:186::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 03:24:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 OSA0EPF000000CD.mail.protection.outlook.com (10.167.240.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 03:24:37 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 11A1F427EFC2;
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
Subject: [PATCH v6 1/3] drm/komeda: Use drmm_mode_config_init()
Date: Tue,  1 Dec 2026 11:24:33 +0800
Message-Id: <20261201032435.969586-2-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201032435.969586-1-Luo.Liu@cixtech.com>
References: <20261201032435.969586-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CD:EE_|TYSPR06MB6648:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 55609914-2ed1-44aa-5aca-08df4f5aa0f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|42112799006|36860700016|7416014|376014|23010399003|6133799003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261009220027099003|261102123227099003|261022075727099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261009223327099003|261009223027099003|261009221227099003|261009221727099003;
X-Microsoft-Antispam-Message-Info: HnpGqi2cEHL8OMS7HIIc++WmHbs3GV7dAZwZMyZR3Qwx4/r/62XO0UWgB1nko69a768PXXE3THNQ+nZlozoryOAoXsB1qzZWb2XJg+y6epLGTVrmxStLC2zJY4v4pIT2d0/XUFrNZAyXT2i0lfyPc94U3qIuoPjvPRbdv2qlZdGrcUiHIE0V8HRWDWEuwRHcABoE63zBzUdqfqvpgQ9yp5gU5LMsDny75/RwDsq5nyQozQurYE4EmvFicHds5ai68HH1Fzr6R+6HuotjDTfhRgg3WKf+OVNgYrrBeS5rybyuwkhbWeUQcvjXBgziloh81YREd5DgqxdWeO7GGFUTwkdWVwsYN85w9oBAyS9jfzcJsOxzSAaSJBJiHHZaeonUwROS/5+m5P0Oz8m81yXHX28GQXK/dhAgvptVsV4tzfGuYAmQC8ocfl0vJYnef4nUG9zNFwYSOUe085N0ApV5OXEevuaXehHjQh5coYFdClEyV3Vu38ClNJWJNp/FmCm2ImJQijRaY7Icm6QnR1lJGGnk8zE5JXdyv1L6V+tXRDYVueUhyP2K115nd/VXFLyigEgpX8dMjbsaz0GteqwOPz4JmRlXcRVuS6luqSXTGNPn5ZoDKJoIZbHYttfp7yq3CCvwOd8V+6YcNiGXCz+g97kuylpRxahohcnu/HAhZCshCTdrV1UcjhWf8NFUj4iVc0VqBo1R4LXMYdg0yuDGSw==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(42112799006)(36860700016)(7416014)(376014)(23010399003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261009220027099003)(261102123227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009221727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: w7f29xEwyFZulNd8rODc/5JnW8em0jlvqy7A0m252gQXAxGWrxCxL7uN8ZWQRawlPa2SVrpLQlFWxYwgnnkefJChWW3HcRg+TprQuNoUqcCDzKtkXmP3YEvlT+bdoIiW3IxHeHTbculhwg2ZQz4wu4JI2DWRGzy+fe3B+92OtEHOiPl9W/coyooXx5mAwL9rNmMaDMO8CRujkTQOmWieglx2cvT5CkyHPwAm8MjWdJre75NyApCN+8yn/bINL9zbIH6dW+yWVYqSpHvQd1+4UI9FM3ZSDAAYSuFZyKH1ojKMJllkeFwnniYEyD0HEPChgca0EYO9Qoi3MvJpxYfxz5ghnkqrcufAYffPDOogiCI8du9/7s7yadsILUtTZEkTb4o3trmF9yrfaI4r0T4tYl1xzDx8bOeoXkLp4GqUNY4uhNdAqsvdBkrETFYe4GRN
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:24:37.2084 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 55609914-2ed1-44aa-5aca-08df4f5aa0f4
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: OSA0EPF000000CD.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB6648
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

A later change converts komeda to the bridge connector. The connector
created by drm_bridge_connector_init() is allocated with
drmm_connector_init() and has no ->destroy hook, so the explicit
drm_mode_config_cleanup() would drop its last reference and make
drm_connector_free() call a NULL ->destroy on the komeda_kms_attach()
error paths and on unbind.

Switch to drmm_mode_config_init() and drop the explicit cleanup calls,
so DRM releases the mode configuration after the connector cleanup
actions.

The mode configuration is now released after komeda_kms_detach()
returns, so the bridges attached by the encoders are still private
objects in privobj_list when komeda_kms_cleanup_private_objs() runs.
Finalizing them there would make drm_bridge_detach() finalize them a
second time, so walk the pipelines instead and finalize each private
object once.

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
---
 .../gpu/drm/arm/display/komeda/komeda_kms.c   | 38 +++++++++++--------
 .../gpu/drm/arm/display/komeda/komeda_kms.h   |  2 +-
 .../arm/display/komeda/komeda_private_obj.c   | 23 ++++++++---
 3 files changed, 41 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
index 66854c6cc03f..f55770511276 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
@@ -253,12 +253,15 @@ static const struct drm_mode_config_funcs komeda_mode_config_funcs = {
 	.atomic_commit		= drm_atomic_helper_commit,
 };
 
-static void komeda_kms_mode_config_init(struct komeda_kms_dev *kms,
-					struct komeda_dev *mdev)
+static int komeda_kms_mode_config_init(struct komeda_kms_dev *kms,
+				       struct komeda_dev *mdev)
 {
 	struct drm_mode_config *config = &kms->base.mode_config;
+	int err;
 
-	drm_mode_config_init(&kms->base);
+	err = drmm_mode_config_init(&kms->base);
+	if (err)
+		return err;
 
 	komeda_kms_setup_crtcs(kms, mdev);
 
@@ -270,6 +273,8 @@ static void komeda_kms_mode_config_init(struct komeda_kms_dev *kms,
 
 	config->funcs = &komeda_mode_config_funcs;
 	config->helper_private = &komeda_mode_config_helpers;
+
+	return 0;
 }
 
 struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
@@ -287,37 +292,39 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
 
 	drm->dev_private = mdev;
 
-	komeda_kms_mode_config_init(kms, mdev);
+	err = komeda_kms_mode_config_init(kms, mdev);
+	if (err)
+		return ERR_PTR(err);
 
 	err = komeda_kms_add_private_objs(kms, mdev);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = komeda_kms_add_planes(kms, mdev);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = drm_vblank_init(drm, kms->n_crtcs);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = komeda_kms_add_crtcs(kms, mdev);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = komeda_kms_add_wb_connectors(kms, mdev);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = drm_mode_config_create_initial_state(drm);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = devm_request_irq(drm->dev, mdev->irq,
 			       komeda_kms_irq_handler, IRQF_SHARED,
 			       drm->driver->name, drm);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	drm_kms_helper_poll_init(drm);
 
@@ -329,9 +336,8 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
 
 free_interrupts:
 	drm_kms_helper_poll_fini(drm);
-cleanup_mode_config:
-	drm_mode_config_cleanup(drm);
-	komeda_kms_cleanup_private_objs(kms);
+cleanup_private_objs:
+	komeda_kms_cleanup_private_objs(mdev);
 	drm->dev_private = NULL;
 	return ERR_PTR(err);
 }
@@ -339,12 +345,12 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
 void komeda_kms_detach(struct komeda_kms_dev *kms)
 {
 	struct drm_device *drm = &kms->base;
+	struct komeda_dev *mdev = drm->dev_private;
 
 	drm_dev_unregister(drm);
 	drm_kms_helper_poll_fini(drm);
 	drm_atomic_helper_shutdown(drm);
-	drm_mode_config_cleanup(drm);
-	komeda_kms_cleanup_private_objs(kms);
+	komeda_kms_cleanup_private_objs(mdev);
 	drm->dev_private = NULL;
 }
 
diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.h b/drivers/gpu/drm/arm/display/komeda/komeda_kms.h
index 1cd6fdd1f22c..e9ae30d782bb 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.h
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.h
@@ -184,7 +184,7 @@ int komeda_kms_add_private_objs(struct komeda_kms_dev *kms,
 				struct komeda_dev *mdev);
 int komeda_kms_add_wb_connectors(struct komeda_kms_dev *kms,
 				 struct komeda_dev *mdev);
-void komeda_kms_cleanup_private_objs(struct komeda_kms_dev *kms);
+void komeda_kms_cleanup_private_objs(struct komeda_dev *mdev);
 
 void komeda_crtc_handle_event(struct komeda_crtc   *kcrtc,
 			      struct komeda_events *evts);
diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_private_obj.c b/drivers/gpu/drm/arm/display/komeda/komeda_private_obj.c
index 77b3f361091f..51be98ab570e 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_private_obj.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_private_obj.c
@@ -502,11 +502,24 @@ int komeda_kms_add_private_objs(struct komeda_kms_dev *kms,
 	return 0;
 }
 
-void komeda_kms_cleanup_private_objs(struct komeda_kms_dev *kms)
+void komeda_kms_cleanup_private_objs(struct komeda_dev *mdev)
 {
-	struct drm_mode_config *config = &kms->base.mode_config;
-	struct drm_private_obj *obj, *next;
+	struct komeda_component *c;
+	struct komeda_pipeline *pipe;
+	unsigned long avail_comps;
+	int i, id;
+
+	for (i = 0; i < mdev->n_pipelines; i++) {
+		pipe = mdev->pipelines[i];
 
-	list_for_each_entry_safe(obj, next, &config->privobj_list, head)
-		drm_atomic_private_obj_fini(obj);
+		if (pipe->obj.funcs)
+			drm_atomic_private_obj_fini(&pipe->obj);
+
+		avail_comps = pipe->avail_comps;
+		for_each_set_bit(id, &avail_comps, 32) {
+			c = komeda_pipeline_get_component(pipe, id);
+			if (c && c->obj.funcs)
+				drm_atomic_private_obj_fini(&c->obj);
+		}
+	}
 }
-- 
2.25.1

