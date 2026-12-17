Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D924606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bbXRIeF/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4997112FBE;
	Thu, 17 Dec 2026 12:28:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F241112FBE
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510529; x=1829046529;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=nf8OBQF9YME1JR6wJ+lnkmSPRJpckOx5uqn0GX8zQ9A=;
 b=bbXRIeF/MF2fUVGm2HnRcsrTsRX1hlt5TANooddczmWglE9JCfgZE5S4
 Sy8nNZKJoSRtQIVjESWomhxgiLnDEbXvlgcOWhepYavYRN2vawxnz5M0m
 5fdFC+SESWAtsJONAIR71OXmiB5NRHCJJ7PIKda7CWSS8cH0tGkkykF7b
 rjh3BJotRixVQ5Opdp2sMM4pPegXtvqTLK0leDIKMmNdlhG07hHpmn7jH
 r9P0VOyfWjRwObZWvlwN8Xc81AP0Q6aaGNCNivXp12PIgIMV5/QF4307u
 ogQshv42JAbd7ubLh04OXHSf9gVGyTYssltZhi0xOguToh8bnx4tQenRx g==;
X-CSE-ConnectionGUID: ApC4SOALSBmV7DTay0m7pQ==
X-CSE-MsgGUID: PTCTCBs1QoSZFyVj0BiOwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6535639"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6535639"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:28:49 -0800
X-CSE-ConnectionGUID: O9Im7+8ySUuE7kGg2lxJNw==
X-CSE-MsgGUID: TM5ApsPbT9+/FmYMfSofgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19318847"
Received: from try2-8594.igk.intel.com ([10.91.220.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:28:48 -0800
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com, dawid.osuchowski@linux.intel.com
Subject: [PATCH 1/4] accel/ivpu: Update JSM API from version 3.34 to 3.41
Date: Thu, 17 Dec 2026 13:22:01 +0100
Message-ID: <20261217122204.3062905-2-dawid.osuchowski@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217122204.3062905-1-dawid.osuchowski@linux.intel.com>
References: <20261217122204.3062905-1-dawid.osuchowski@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-31
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>

Add sampling type to metric group descriptor.

Add a new define VPU_JSM_MSG_MAX_PAYLOAD_SIZE and use it for
VPU_DYNDBG_CMD_MAX_LEN and the vpu_ipc_msg_payload.data field.

Add new reserved command message types for future extensions.

Signed-off-by: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
---
 drivers/accel/ivpu/ivpu_jsm_msg.c |  2 ++
 drivers/accel/ivpu/vpu_jsm_api.h  | 39 +++++++++++++++++++++++++------
 2 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_jsm_msg.c b/drivers/accel/ivpu/ivpu_jsm_msg.c
index 6361fe50596e..284e4dcd4a1d 100644
--- a/drivers/accel/ivpu/ivpu_jsm_msg.c
+++ b/drivers/accel/ivpu/ivpu_jsm_msg.c
@@ -89,6 +89,8 @@ const char *ivpu_jsm_msg_type_to_str(enum vpu_ipc_msg_type type)
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_FREQ_CONFIG);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_FREQ_CONFIG_RSP);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_RESERVED_111E);
+	default:
+		break;
 	}
 	#undef IVPU_CASE_TO_STR
 
diff --git a/drivers/accel/ivpu/vpu_jsm_api.h b/drivers/accel/ivpu/vpu_jsm_api.h
index 6d58d04cc0c4..fdab86b822ef 100644
--- a/drivers/accel/ivpu/vpu_jsm_api.h
+++ b/drivers/accel/ivpu/vpu_jsm_api.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: MIT */
 /*
- * Copyright (c) 2020-2025, Intel Corporation.
+ * Copyright (c) 2020-2026, Intel Corporation.
  */
 
 /**
@@ -23,7 +23,7 @@
 /*
  * Minor version changes when API backward compatibility is preserved.
  */
-#define VPU_JSM_API_VER_MINOR 34
+#define VPU_JSM_API_VER_MINOR 41
 
 /*
  * API header changed (field names, documentation, formatting) but API itself has not been changed
@@ -165,12 +165,18 @@ enum {
 #define VPU_TRACE_ENTITY_NAME_MAX_LEN 32
 
 /*
- * Max length (including trailing NULL char) of a dyndbg command.
+ * Max length of a command payload.
  *
- * NOTE: 96 is used so that the size of 'struct vpu_ipc_msg' in the JSM API is
- * 128 bytes (multiple of 64 bytes, the cache line size).
+ * Note: The payload size is limited to 96 bytes to ensure that the entire IPC
+ * message including the 32 byte header (struct vpu_ipc_msg) fits into two cache
+ * lines (128 bytes).
+ */
+#define VPU_JSM_MSG_MAX_PAYLOAD_SIZE 96
+
+/*
+ * Max length (including trailing NULL char) of a dyndbg command.
  */
-#define VPU_DYNDBG_CMD_MAX_LEN 96
+#define VPU_DYNDBG_CMD_MAX_LEN VPU_JSM_MSG_MAX_PAYLOAD_SIZE
 
 /*
  * For HWS command queue scheduling, we can prioritise command queues inside the
@@ -614,6 +620,10 @@ enum vpu_ipc_msg_type {
 	 * @see vpu_ipc_msg_payload_freq_config
 	 */
 	VPU_JSM_MSG_FREQ_CONFIG = 0x111f,
+	/**
+	 * Reserved command for future extensions.
+	 */
+	VPU_JSM_MSG_EXT_0 = 0x1120,
 	/**
 	 * Dump VPU state. To be used for debug purposes only.
 	 * This command has no payload.
@@ -647,6 +657,10 @@ enum vpu_ipc_msg_type {
 	 * @see vpu_ipc_msg_payload_native_fence_signalled
 	 */
 	VPU_JSM_MSG_NATIVE_FENCE_SIGNALLED = 0x2101,
+	/**
+	 * Reserved command for future extensions.
+	 */
+	VPU_JSM_MSG_EXT_1 = 0x2102,
 
 	/* IPC Device -> Host, Async command completion */
 	VPU_JSM_MSG_ASYNC_CMD_DONE = 0x2200,
@@ -781,6 +795,10 @@ enum vpu_ipc_msg_type {
 	 * @see vpu_ipc_msg_payload_freq_config
 	 */
 	VPU_JSM_MSG_FREQ_CONFIG_RSP = 0x221f,
+	/**
+	 * Reserved response for future extensions.
+	 */
+	VPU_JSM_MSG_EXT_0_RSP = 0x2220,
 	/**
 	 * Response to state dump control command.
 	 * This command has no payload.
@@ -1563,7 +1581,13 @@ struct vpu_jsm_metric_group_descriptor {
 	u32 name_string_size;
 	/** Counter description string size, @see name_string_size */
 	u32 description_string_size;
-	u64 reserved_0;
+	/**
+	 * Mask of sampling types supported by this group.
+	 * Encoding follows Level Zero API sampling type definition
+	 * with BIT(0) for event based and BIT(1) for time based sampling.
+	 */
+	u32 sampling_type;
+	u32 reserved_0;
 	/**
 	 * Right after this structure, the VPU writes name and description of
 	 * the metric group.
@@ -1724,6 +1748,7 @@ union vpu_ipc_msg_payload {
 	struct vpu_ipc_msg_payload_pwr_d0i3_enter pwr_d0i3_enter;
 	struct vpu_ipc_msg_payload_pwr_dct_control pwr_dct_control;
 	struct vpu_ipc_msg_payload_freq_config freq_config;
+	u8 data[VPU_JSM_MSG_MAX_PAYLOAD_SIZE];
 };
 
 /**
-- 
2.43.0

