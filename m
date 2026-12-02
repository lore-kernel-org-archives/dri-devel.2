Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBD1606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CFRB3WDd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B7DF1120AB;
	Wed,  2 Dec 2026 10:17:30 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010012.outbound.protection.outlook.com [52.101.46.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C599112087
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:17:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ak6O5SNPDOth+G0dfKujnCgACcvD9fZUNoYZZwqzj3OhCTvvr/EbG8eKLhGP7XgOr7JCPgVmkIQdwweLuHbVEbZgbb1MH/zXUQsAdoqL1+ITm/X9gEg87iOjkt5yqex8SLSMt8r+vSkB2Yhku70lLKHZZFgRICyWaAAVLxOXfH8SIcfgdHmcg8PnN3dn83ZtfTdlSMHtaS7/aa0gSjlivpmyO8U9+P2mK9CuxLd1mUHjD7uj3EdBdDUisM6oVFz0kWU1nuVwvZEmQjteAO6gZ2xygZjb9qYv+t941hE3bky4CTm6X3QInp2ee4PfGNjKCraFO+Dy+36VLM00pcOGig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=27Eb7i8PqH2s8rxSxDkWUlI7x4pQqcBismtUIHGwCWY=;
 b=d7fdQXQ1RQZDqICFlmS3Bx1gSztfWOTESkWUxMRxwZMqyepZpyiCfNT4v5XGJkS5lXGZXrBukS8rzG8MvFchpigeKm4SxEfrghhw5lU2tR2S3S1nrnrprew6T98B0XJ/Woc0kf/oV5wMq1M2b3D7DmanMTw15I+287g5+GE2odqnkOawYiCSHxsYBSp6RKIp4nGojp0IN1UeZhJCQF1wwB0JXmuMHutw5YFkK0VmqPtrZU6h92lqnCfG6TPunnXBgoX0v2ZN90Y20/qkOhFe+ebOMwEyfg+26ZyS/SdZ4qO/8/fbGklSIkALFQLkNaSHvhOR7QB+PAr4K9/VmLbJ3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=collabora.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=27Eb7i8PqH2s8rxSxDkWUlI7x4pQqcBismtUIHGwCWY=;
 b=CFRB3WDdzH1egvgevRYMOT8MIECOr1grFlHlvDQWUGX2BmCA4MKjcgFztnR1oQsR7Oi5d9YHLjk2NV/dUpAkFA2c/nFHmqJG4GcDTXeeSl1KwaF+kP4v5sNw+IN8d7Qnu501Q/5j2Gga3HLxrbhYQ9OZmExlXEbGHI40TzC3SCw=
Received: from CY5PR10CA0020.namprd10.prod.outlook.com (2603:10b6:930:1c::10)
 by LV0PR12MB248855.namprd12.prod.outlook.com (2603:10b6:408:603::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:17:19 +0000
Received: from CY5PEPF00000E74.namprd02.prod.outlook.com
 (2603:10b6:930:1c:cafe::14) by CY5PR10CA0020.outlook.office365.com
 (2603:10b6:930:1c::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 10:17:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E74.mail.protection.outlook.com (10.167.247.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 10:17:19 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:17:16 -0600
From: Honglei Huang <honghuan@amd.com>
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>, Akihiko Odaki
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>
CC: Gurchetan Singh <gurchetansingh@chromium.org>, Chia-I Wu
 <olvaffe@gmail.com>, Ray Huang <Ray.Huang@amd.com>,
 <dri-devel@lists.freedesktop.org>, <virtualization@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, Honglei Huang <honghuan@amd.com>
Subject: [PATCH v11 2/4] drm/virtio: add userptr blob resource to the UAPI
Date: Wed, 2 Dec 2026 18:16:56 +0800
Message-ID: <20261202101658.1209083-3-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202101658.1209083-1-honghuan@amd.com>
References: <20261202101658.1209083-1-honghuan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E74:EE_|LV0PR12MB248855:EE_
X-MS-Office365-Filtering-Correlation-Id: 02b94935-b505-480b-b747-08df505d729f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|261009223027099003|261009221227099003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: i3naKme0d7Ljzip+zcWjeREwFvfR6LVmS5U/NU8JuAXuMgNML/GXXtgqLF2xBHEMi2gC87+7Q7FQLHLgSxashSUQxE5RKu2m9xXWk2Fwf3cqf0Iwygl8eYEB7UkAwanujNPO0tzmDB0T+2+QQCYKbG+MPOewRikdPkgM/qVHqg1JxP3GaOEnIrhL4dtupsWSopB4Zd55IUn33Nnq0FuKc8XP7npxP7rBNYlsp7WwfSlCQUz1xIfA3DrmiUGkCDSqVV/mhrSSFlOic/DUNZ4/lm4qNe1tvG1WG3/wb1/K/Hrh8VwXJmk/BvwTxO1C2Ki6xyw92HXoYfxaJDy5zdCs4lndD95vr8yvWDqHTQfL11Cf7WonIS5R0q2W+gnJY2YI1VMiFe38bNPNPPQx9qYpUo+GHiO6EgzB7ZDRCi1ciB9bJ9MI6l9XoVleuhZUhoS/mrG5Ngopmjtn4ui2gShIHKQXC5m8iHkQVwYChRI38qwvTPCFolFQEzHUJvZixgvo6CVByASKLj6sIt4iWdCmfj8CJKKhjxs+23fYl/lVvVldqKBXgBnHtf1jCEkisHBkE6rK2de6reOEkL/HhpBJvsDniaAcC+pclzKcaS7k7t5iwTPutJBeLfUbLLq4Ys2ThN5qKr/aNlb25I3IUcXQ0JJg7UjmfB/XDLmryv9rUZSrT4AybZrFiMacF6OfUvXA9UDarQUQdLhXwzIRt6HFoA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KBNTz9SbgHx10ROgh3owXKLm/JdqQxF9gxT2si6UkZ1FkmSK4BF6m6F226LBw07oQ46dBFc7MrYokUjZL1kWv+bRBNEcqH2UeCAAHtrdKSx6PIGgPmVjpS28kDe6FH3AjmeFfacl6XGeMpSteRtlBLVFVERC+dy/cTztJSfWQtETB8gYEup0IEAN3bGmD6EPN1D4Ng0DQcIw3fz+hIuFKt48t10yjq1o9VICtWjRVZdJBOF9bdLWcQnw52obtKbNydKxAGXQ9e+ETfCeYTRfm4sgHXiQqLVTbiPllXEvlYF/aqoW+v85B/nKdEI0+OJEEW/iVgyMhYDtptiaHQ8wT3z3HMGE2f3YNjrA4w5ZxZ9Dh3rxAQazU1K7BKWZ/e5Fas3kTfKqzOgBlAgVsWZQwR0lO9EZGbPZUWTjFK4YWpX7GJF4Fx7ExHegMnPZodeU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:17:19.4267 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02b94935-b505-480b-b747-08df505d729f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E74.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB248855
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

Add a userptr address field so userspace can request a blob backed
by an existing process mapping. A non-zero userptr selects that
path; probe VIRTGPU_PARAM_USERPTR before using the field. Userptr
blobs are valid only with VIRTGPU_BLOB_MEM_GUEST and cannot be
combined with VIRTGPU_BLOB_FLAG_USE_CROSS_DEVICE.

GPU-readonly backing is requested with the virtio CREATE_BLOB wire
flag VIRTIO_GPU_BLOB_FLAG_USE_READONLY (also
VIRTGPU_BLOB_FLAG_USE_READONLY). The device MUST NOT write such a
resource. The guest pins without FOLL_WRITE only when the device
advertised VIRTIO_GPU_F_BLOB_READONLY (VIRTGPU_PARAM_BLOB_READONLY).

Reviewed-by: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 include/uapi/drm/virtgpu_drm.h  | 11 +++++++++++
 include/uapi/linux/virtio_gpu.h |  5 +++++
 2 files changed, 16 insertions(+)

diff --git a/include/uapi/drm/virtgpu_drm.h b/include/uapi/drm/virtgpu_drm.h
index 9b886e9772a..612fc5d2ac3 100644
--- a/include/uapi/drm/virtgpu_drm.h
+++ b/include/uapi/drm/virtgpu_drm.h
@@ -99,6 +99,8 @@ struct drm_virtgpu_execbuffer {
 #define VIRTGPU_PARAM_SUPPORTED_CAPSET_IDs 7 /* Bitmask of supported capability set ids */
 #define VIRTGPU_PARAM_EXPLICIT_DEBUG_NAME 8 /* Ability to set debug name from userspace */
 #define VIRTGPU_PARAM_BLOB_ALIGNMENT 9 /* Device alignment requirements for blobs */
+#define VIRTGPU_PARAM_USERPTR 10 /* CREATE_BLOB userptr field is supported */
+#define VIRTGPU_PARAM_BLOB_READONLY 11 /* VIRTGPU_BLOB_FLAG_USE_READONLY is honored */
 
 struct drm_virtgpu_getparam {
 	__u64 param;
@@ -187,6 +189,7 @@ struct drm_virtgpu_resource_create_blob {
 #define VIRTGPU_BLOB_FLAG_USE_MAPPABLE     0x0001
 #define VIRTGPU_BLOB_FLAG_USE_SHAREABLE    0x0002
 #define VIRTGPU_BLOB_FLAG_USE_CROSS_DEVICE 0x0004
+#define VIRTGPU_BLOB_FLAG_USE_READONLY     0x0008
 	/* zero is invalid blob_mem */
 	__u32 blob_mem;
 	__u32 blob_flags;
@@ -206,6 +209,14 @@ struct drm_virtgpu_resource_create_blob {
 #define DRM_VIRTGPU_BLOB_FLAG_HINT_DEFER_MAPPING        0x0001
 	__u32 blob_hints;
 	__u32 pad2;
+
+	/*
+	 * Non-zero selects the userptr path and is valid only with
+	 * VIRTGPU_BLOB_MEM_GUEST and without VIRTGPU_BLOB_FLAG_USE_CROSS_DEVICE.
+	 * Must be 0 otherwise. Probe VIRTGPU_PARAM_USERPTR before using this
+	 * field.
+	 */
+	__u64 userptr;
 };
 
 #define VIRTGPU_CONTEXT_PARAM_CAPSET_ID       0x0001
diff --git a/include/uapi/linux/virtio_gpu.h b/include/uapi/linux/virtio_gpu.h
index e22049835e5..af953747585 100644
--- a/include/uapi/linux/virtio_gpu.h
+++ b/include/uapi/linux/virtio_gpu.h
@@ -72,6 +72,10 @@
  * must be aligned to that value.
  */
 #define VIRTIO_GPU_F_BLOB_ALIGNMENT      5
+/*
+ * VIRTIO_GPU_BLOB_FLAG_USE_READONLY
+ */
+#define VIRTIO_GPU_F_BLOB_READONLY       6
 
 enum virtio_gpu_ctrl_type {
 	VIRTIO_GPU_UNDEFINED = 0,
@@ -415,6 +419,7 @@ struct virtio_gpu_resource_create_blob {
 #define VIRTIO_GPU_BLOB_FLAG_USE_MAPPABLE     0x0001
 #define VIRTIO_GPU_BLOB_FLAG_USE_SHAREABLE    0x0002
 #define VIRTIO_GPU_BLOB_FLAG_USE_CROSS_DEVICE 0x0004
+#define VIRTIO_GPU_BLOB_FLAG_USE_READONLY     0x0008
 	/* zero is invalid blob mem */
 	__le32 blob_mem;
 	__le32 blob_flags;
-- 
2.34.1

