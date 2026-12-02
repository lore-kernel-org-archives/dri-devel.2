Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66FA606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e58BbHph
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2389E10E5FE;
	Wed,  2 Dec 2026 17:43:34 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013025.outbound.protection.outlook.com
 [40.107.201.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC8B310E5FD
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 17:43:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MWXQ7wCyE3zyy49kOEIcVYdXDOx6w4Zu/96XzV1gAuxwv3iw39TfWOKa4VrrhpGO949n4WCcMorblHT4pigT2itV6wC1Wt41XHT1dL+vZW7cr7JwA9mtx808MsnbuFJTYK4VrtqgB8PIORxMjD4X0TDd/JBsV5zHWcIy0zBQcw5S2AjX0C+PGZKhgD43IyGp5HkT8foWeeK7G63QCWS3IrqEs5qMtm93Kd+TmdIdcz5hpBpdr0SMg01g8X6bnH/yePrJJAsnurYkDb++MAOG8xqFwCu0XxfbAxf9+OHA9LjchFH3Bynf3v8EmO1e7OuUOCvM1L6xX94PoealTt3Mzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nwLPmzFVTRva2aJ4kLVT91EVoSUNFn48mneW9tEuqgY=;
 b=xc7jIOhzcLlyF3oMCBgO5YeKXG0NTso+ewjnHWHtmJdDbqfGXidRC/WqQogV3LundvRO4wsRvKJcxMIhtBDPH82tUf58XTq7J+8Sl8vPLTrP11uGNwsREqRTyos1S2qKb2u9v/hcDiCJxhU36EFagxsDzMrhuPcvTg+Bf0i0Hbfq9TffEsuyzfEZxRiGaGO8J0GQuyFGQGJo6ZiHLN3hoJDv5i62xKAlMyRmK7Kd0PSH1ktn6hfCZJCxnBlKAs1sD/ikYPmcdwtadoRtYlQe0rHI9ApCvJT+nd4etQhQD9m+CI4BjrZ51yI8ae+j2lEKE+yKLDK8es/qq2BGbsQxww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nwLPmzFVTRva2aJ4kLVT91EVoSUNFn48mneW9tEuqgY=;
 b=e58BbHphPK50ueGnG7d8sQF/TXflV4ghdS4LGTs0gFv/i0de2QDmTT5G1zTRxHwhGuhdCZbONzRmEWBVW0/+giNibb2Wr+qogG0oVKq2M0thfh7yyFVERyQjQ/8bDYheJgQtiy7jFm3XP10nLRHYRaysD1wDkuzQ6LcaRGCESZY=
Received: from BN9PR03CA0784.namprd03.prod.outlook.com (2603:10b6:408:13f::9)
 by CY5PR12MB6153.namprd12.prod.outlook.com (2603:10b6:930:27::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:43:13 +0000
Received: from BN3PEPF00022BBA.namprd04.prod.outlook.com
 (2603:10b6:408:13f:cafe::11) by BN9PR03CA0784.outlook.office365.com
 (2603:10b6:408:13f::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 17:43:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BBA.mail.protection.outlook.com (10.167.248.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 17:43:11 +0000
Received: from BLRJANAIR.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 11:43:07 -0600
From: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>
To: <dri-devel@lists.freedesktop.org>, <zack.rusin@broadcom.com>
CC: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>,
 <linux-kernel@vger.kernel.org>, <bcm-kernel-feedback-list@broadcom.com>,
 <maaz.mombasawala@broadcom.com>, <mripard@kernel.org>,
 <maarten.lankhorst@linux.intel.com>, <tzimmermann@suse.de>,
 <airlied@gmail.com>, <simona@ffwll.ch>
Subject: [RFC PATCH v3] drm/vmwgfx: Don't expose dumb buffer handles before
 they are set up
Date: Wed, 2 Dec 2026 23:12:11 +0530
Message-ID: <e441c7778805b7516cbe4bfba9d968d332a7c458.1796227268.git.jayapalashwin.nair@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBA:EE_|CY5PR12MB6153:EE_
X-MS-Office365-Filtering-Correlation-Id: b928eb12-7720-4198-4d8f-08df509bbc07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|13003099007|18002099003|260925022911599003|260925021911599003|260925021311599003|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Mzkg7dJMgFEQlqUKf9gN6VElFUsGApFxHaRCjYmCz6jLN0cKtjhFog7sEuIXVdZwacoP6qaqN81IMn+9fGmQhgkd/5DGLGc1K//IMhSbwHENLpsnshSTqtctrYVZ2HsTvEYOlbwjjUaj3pE9GFID8hl+laH/8iowQNpaiV9Bb9piPbtfxcNH+ES+EFDLbAk6VuULGoHfe3ckyKjneQbrzNOBXjwh0h68UHnUUZoiWosAvUzuxWYOwfct6lai53Gh794pjY+4qLeuyAjtt1ewVm8SWF5ILJNHt+vbzMeMw+tKqL82v4S8Cw84yuUbAaHXyct279c8a8SlpsXriZYMxKRUhnR/KGPYLW11JSJ0AVlEPAILWnxjM7aUwP2floc65TxZJBlrgTzpabHlzuVRmC8rK16iB79WwaAWTrpb3qQqzqHR5BtSGU5yqUb/zSpt/y59UCCGk/qHo6R6Geu1JXpcu6W43N/xsFCbTf+qxFWBJEHPwszTRtROeIqZ6Y/okftx6ZryQTdJBIZ7FNTKsErho77YdYBw+DZqCjWqAoSUEKjr+76sLCO/G+mztMzQL+89T5NTsrqheEUq7ciZhRKKGoQRv0AS7vzMk3opLGGDqPkmP7aeDWw1TbfZ0W9vFjl0OK7gh8StL0IlMhzO1w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(13003099007)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NzPzhAlgwAcIPglYZHPfGSxXaEtUeC82Bd9WQXWHVk09uOpk4DjgM5aSds1lg6fi/hUppW1/RFqtuW0p8cl3i3EDVYrsvVWGrRzmKbE14RJf8DPWNMqux9inUhEBkij3j+8qv8jHBmTYb8pEZgouBX7b4s1hxuh5MErChkThfSYvCEGYods/5sOyWDyzyUVhBBJaNBcv54QaOaKuMHDlfY+cZVFBcMdUwNjl0TG4otOFOB0I46QQz2yS3y04lclxkTehBMDzaTcUdpjgxxJmuwhyS711+ZGVUgbhUdrQa5sob6muSbldqbyzwnkOZ7dcIUDohSmnOa4s86woig1v6dMg3bnBDsFV0j/Z4GmMA4rAe5g7GxymBDfdDwwW5i7QrbF7zYU1igRjlkqIj1mMV3vkOPt8K6ChkShizoKp6uSyZEZIsx0XDz6i3Ch3cxAg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:43:11.4189 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b928eb12-7720-4198-4d8f-08df509bbc07
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6153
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmw_dumb_create() publishes the GEM and TTM handles before setting
vbo->is_dumb and vbo->dumb_surface, which races with concurrent ioctls
such as GEM_CLOSE and SURFACE_UNREF.

Add a res_out parameter to vmw_gb_surface_define_internal() so it
returns the surface reference without creating any handles, and
install the GEM handle in vmw_dumb_create() after the fields are set.
The TTM handle is unused for dumb buffers, so drop it.

Fixes: f42c09e614f1 ("drm/vmwgfx: Fix dumb buffer leak")
Signed-off-by: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>
---
v3:
- Address the Sashiko review on v2:
  https://lore.kernel.org/dri-devel/sashiko-outbox-223878@kernel.org/
- Don't create the TTM surface handle for dumb buffers, and install
  the GEM handle only after vbo->is_dumb and vbo->dumb_surface are set.
- Squashed the v2 refcount fix into this, subject changed accordingly.

v2: https://lore.kernel.org/dri-devel/20261119190705.11305-1-jayapalashwin.nair@amd.com
v1: https://lore.kernel.org/dri-devel/48e6780670395107cc9853bf63fa7ac1d034cdd7.1793249917.git.jayapalashwin.nair@amd.com

 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c | 81 ++++++++++++-------------
 1 file changed, 39 insertions(+), 42 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c b/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c
index bd0563741e89..53263f14ab0a 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c
@@ -80,7 +80,8 @@ static int
 vmw_gb_surface_define_internal(struct drm_device *dev,
 			       const  struct drm_vmw_gb_surface_create_ext_req *req,
 			       struct drm_vmw_gb_surface_create_rep *rep,
-			       struct drm_file *file_priv);
+			       struct drm_file *file_priv,
+			       struct vmw_resource **res_out);
 static int
 vmw_gb_surface_reference_internal(struct drm_device *dev,
 				  struct drm_vmw_surface_arg *req,
@@ -666,13 +667,6 @@ static void vmw_user_surface_base_release(struct ttm_base_object **p_base)
 	struct vmw_resource *res = &user_srf->srf.res;
 
 	*p_base = NULL;
-
-	/*
-	 * Dumb buffers own the resource and they'll unref the
-	 * resource themselves
-	 */
-	WARN_ON(res && res->guest_memory_bo && res->guest_memory_bo->is_dumb);
-
 	vmw_resource_unreference(&res);
 }
 
@@ -1422,7 +1416,7 @@ int vmw_gb_surface_define_ioctl(struct drm_device *dev, void *data,
 	req_ext.buffer_byte_stride = 0;
 	req_ext.must_be_zero = 0;
 
-	return vmw_gb_surface_define_internal(dev, &req_ext, rep, file_priv);
+	return vmw_gb_surface_define_internal(dev, &req_ext, rep, file_priv, NULL);
 }
 
 /**
@@ -1470,7 +1464,7 @@ int vmw_gb_surface_define_ext_ioctl(struct drm_device *dev, void *data,
 	struct drm_vmw_gb_surface_create_ext_req *req = &arg->req;
 	struct drm_vmw_gb_surface_create_rep *rep = &arg->rep;
 
-	return vmw_gb_surface_define_internal(dev, req, rep, file_priv);
+	return vmw_gb_surface_define_internal(dev, req, rep, file_priv, NULL);
 }
 
 /**
@@ -1500,12 +1494,16 @@ int vmw_gb_surface_reference_ext_ioctl(struct drm_device *dev, void *data,
  * @req: Request argument from user-space.
  * @rep: Response argument to user-space.
  * @file_priv: Pointer to a drm file private structure.
+ * @res_out: Pointer to a struct vmw_resource pointer, it's to
+ *           save the resource created for dumb buffer, otherwise
+ *           stick to rep if res_out is NULL.
  */
 static int
 vmw_gb_surface_define_internal(struct drm_device *dev,
 			       const  struct drm_vmw_gb_surface_create_ext_req *req,
 			       struct drm_vmw_gb_surface_create_rep *rep,
-			       struct drm_file *file_priv)
+			       struct drm_file *file_priv,
+			       struct vmw_resource **res_out)
 {
 	struct ttm_object_file *tfile = vmw_fpriv(file_priv)->tfile;
 	struct vmw_private *dev_priv = vmw_priv(dev);
@@ -1620,10 +1618,23 @@ vmw_gb_surface_define_internal(struct drm_device *dev,
 	} else if (req->base.drm_surface_flags &
 		   (drm_vmw_surface_flag_create_buffer |
 		    drm_vmw_surface_flag_coherent)) {
-		ret = vmw_gem_object_create_with_handle(dev_priv, file_priv,
-							res->guest_memory_size,
-							&backup_handle,
-							&res->guest_memory_bo);
+		if (!res_out) {
+			ret = vmw_gem_object_create_with_handle(dev_priv, file_priv,
+								res->guest_memory_size,
+								&backup_handle,
+								&res->guest_memory_bo);
+		} else {
+			/* Caller will set up the GEM handle */
+			struct vmw_bo_params params = {
+				.domain = dev_priv->has_mob ? VMW_BO_DOMAIN_SYS :
+							      VMW_BO_DOMAIN_VRAM,
+				.busy_domain = VMW_BO_DOMAIN_SYS,
+				.bo_type = ttm_bo_type_device,
+				.size = res->guest_memory_size,
+				.pin = false
+			};
+			ret = vmw_bo_create(dev_priv, &params, &res->guest_memory_bo);
+		}
 	}
 
 	if (unlikely(ret != 0)) {
@@ -1659,6 +1670,11 @@ vmw_gb_surface_define_internal(struct drm_device *dev,
 		}
 	}
 
+	if (res_out) {
+		*res_out = res;
+		goto out_unlock;
+	}
+
 	tmp = vmw_resource_reference(res);
 	ret = ttm_prime_object_init(tfile, res->guest_memory_size, &user_srf->prime,
 				    VMW_RES_SURFACE,
@@ -2249,7 +2265,6 @@ int vmw_dumb_create(struct drm_file *file_priv,
 		    struct drm_mode_create_dumb *args)
 {
 	struct vmw_private *dev_priv = vmw_priv(dev);
-	struct ttm_object_file *tfile = vmw_fpriv(file_priv)->tfile;
 	struct vmw_bo *vbo = NULL;
 	struct vmw_resource *res = NULL;
 	union drm_vmw_gb_surface_create_ext_arg arg = { 0 };
@@ -2311,40 +2326,22 @@ int vmw_dumb_create(struct drm_file *file_priv,
 	req->base.multisample_count = 0;
 	req->base.buffer_handle = SVGA3D_INVALID_ID;
 	req->base.autogen_filter = SVGA3D_TEX_FILTER_NONE;
-	ret = vmw_gb_surface_define_ext_ioctl(dev, &arg, file_priv);
+	ret = vmw_gb_surface_define_internal(dev, req, &arg.rep, file_priv, &res);
 	if (ret) {
 		drm_warn(dev, "Unable to create a dumb buffer\n");
 		return ret;
 	}
 
-	args->handle = arg.rep.buffer_handle;
-	args->size = arg.rep.buffer_size;
-	args->pitch = vmw_surface_calculate_pitch(desc, &drm_size);
-
-	ret = vmw_user_resource_lookup_handle(dev_priv, tfile, arg.rep.handle,
-					      user_surface_converter,
-					      &res);
-	if (ret) {
-		drm_err(dev, "Created resource handle doesn't exist!\n");
-		goto err;
-	}
-
 	vbo = res->guest_memory_bo;
 	vbo->is_dumb = true;
-	vbo->dumb_surface = vmw_res_to_srf(res);
+	vbo->dumb_surface = vmw_surface_reference(vmw_res_to_srf(res));
+	ret = drm_gem_handle_create(file_priv, &vbo->tbo.base, &args->handle);
+	if (!ret) {
+		args->size = vbo->tbo.base.size;
+		args->pitch = vmw_surface_calculate_pitch(desc, &drm_size);
+	}
 	drm_gem_object_put(&vbo->tbo.base);
-	/*
-	 * Unset the user surface dtor since this in not actually exposed
-	 * to userspace. The suface is owned via the dumb_buffer's GEM handle
-	 */
-	struct vmw_user_surface *usurf = container_of(vbo->dumb_surface,
-						struct vmw_user_surface, srf);
-	usurf->prime.base.refcount_release = NULL;
-err:
-	if (res)
-		vmw_resource_unreference(&res);
-
-	ttm_ref_object_base_unref(tfile, arg.rep.handle);
+	vmw_resource_unreference(&res);
 
 	return ret;
 }
-- 
2.53.0

