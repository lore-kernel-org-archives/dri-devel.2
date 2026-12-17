Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E5B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+N343l/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D58E3112FC2;
	Thu, 17 Dec 2026 12:29:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFB8E112FC2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510546; x=1829046546;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MHFVGZJXGhzaSuQ0wwymxhrj653Hb29kpyd8N/fwWPg=;
 b=l+N343l/27rz8BzOQhwPjQqa9P4EFr4oq7swXRwC/igYmvmwVMBvd4q8
 jzq29qUShOxg9YnfsIBFJDi02SH1iviCqfc02shuKWnRrJVMPBKOaMBYR
 OZtY6FndHkBIhOHg+ou//iX7X5dFjtdEG2p8ZUaR2Amh7Qsx/yyMtuGUO
 pVurXwyHMfKngcGs7Ll9RL1A5RB49QndU3wfG5wKzM81cdpXZ6IuAwqaJ
 Te21y1/xVdegofZH/s9Jiu5JTcxzx0eC2RkBwyuH3a7TR2gtqsRmag5MF
 xvP+mLa095oanBZ7c8l6VOs8njpJNZjzF4cRZ3L+WWFXLnmC8k7gHfqw9 w==;
X-CSE-ConnectionGUID: P1MaK1p8TJuexmJ3/qSjEw==
X-CSE-MsgGUID: HdnHeQfAS5uQTpHefpyBbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6535661"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6535661"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:29:05 -0800
X-CSE-ConnectionGUID: Ih+pWbi+TgyC7N5k/tJBuA==
X-CSE-MsgGUID: VmAEgPHTS/mElKOAZogBRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19318871"
Received: from try2-8594.igk.intel.com ([10.91.220.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:29:04 -0800
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com, dawid.osuchowski@linux.intel.com
Subject: [PATCH 4/4] accel/ivpu: Rename
 VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES[_RSP] message type
Date: Thu, 17 Dec 2026 13:22:04 +0100
Message-ID: <20261217122204.3062905-5-dawid.osuchowski@linux.intel.com>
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

Update FW JSM API from version 3.42 to 3.43 which renames the JSM
message types VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES[_RSP]
to VPU_JSM_MSG_SET_CMDQ_PROPERTIES[_RSP]. Rename all function names,
fields, and call sites across the driver to make them consistent with
the updated naming scheme for these message types.

Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
---
 drivers/accel/ivpu/ivpu_job.c     | 12 +++++-----
 drivers/accel/ivpu/ivpu_jsm_msg.c | 34 +++++++++++++--------------
 drivers/accel/ivpu/ivpu_jsm_msg.h |  4 ++--
 drivers/accel/ivpu/vpu_jsm_api.h  | 39 ++++++++++++++++---------------
 4 files changed, 45 insertions(+), 44 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index a96f14ddbce6..8c45a8df7f6a 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -209,8 +209,8 @@ ivpu_hws_cmdq_init(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *cmdq, u16
 	if (ret)
 		return ret;
 
-	ret = ivpu_jsm_hws_set_context_sched_properties(vdev, file_priv->ctx.id, cmdq->id,
-							cmdq->priority, cmdq->qos);
+	ret = ivpu_jsm_hws_set_cmdq_properties(vdev, file_priv->ctx.id, cmdq->id,
+					       cmdq->priority, cmdq->qos);
 	if (ret)
 		ivpu_jsm_hws_destroy_cmdq(vdev, file_priv->ctx.id, cmdq->id);
 
@@ -1252,8 +1252,8 @@ int ivpu_cmdq_set_priority(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 pr
 		goto out;
 
 	if (cmdq->db_id) {
-		ret = ivpu_jsm_hws_set_context_sched_properties(vdev, file_priv->ctx.id, cmdq_id,
-								jsm_priority, cmdq->qos);
+		ret = ivpu_jsm_hws_set_cmdq_properties(vdev, file_priv->ctx.id, cmdq_id,
+						       jsm_priority, cmdq->qos);
 		if (ret)
 			goto out;
 	}
@@ -1329,8 +1329,8 @@ int ivpu_cmdq_set_qos(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 qos)
 		goto out;
 
 	if (cmdq->db_id) {
-		ret = ivpu_jsm_hws_set_context_sched_properties(vdev, file_priv->ctx.id, cmdq_id,
-								cmdq->priority, jsm_qos);
+		ret = ivpu_jsm_hws_set_cmdq_properties(vdev, file_priv->ctx.id, cmdq_id,
+						       cmdq->priority, jsm_qos);
 		if (ret)
 			goto out;
 	}
diff --git a/drivers/accel/ivpu/ivpu_jsm_msg.c b/drivers/accel/ivpu/ivpu_jsm_msg.c
index 2d0074ceb307..c4c9b1d0cc48 100644
--- a/drivers/accel/ivpu/ivpu_jsm_msg.c
+++ b/drivers/accel/ivpu/ivpu_jsm_msg.c
@@ -37,7 +37,7 @@ const char *ivpu_jsm_msg_type_to_str(enum vpu_ipc_msg_type type)
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_SET_PRIORITY_BAND_SETUP);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_CREATE_CMD_QUEUE);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_DESTROY_CMD_QUEUE);
-	IVPU_CASE_TO_STR(VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES);
+	IVPU_CASE_TO_STR(VPU_JSM_MSG_SET_CMDQ_PROPERTIES);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_HWS_REGISTER_DB);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_HWS_RESUME_CMDQ);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_HWS_SUSPEND_CMDQ);
@@ -77,7 +77,7 @@ const char *ivpu_jsm_msg_type_to_str(enum vpu_ipc_msg_type type)
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_SET_PRIORITY_BAND_SETUP_RSP);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_CREATE_CMD_QUEUE_RSP);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_DESTROY_CMD_QUEUE_RSP);
-	IVPU_CASE_TO_STR(VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES_RSP);
+	IVPU_CASE_TO_STR(VPU_JSM_MSG_SET_CMDQ_PROPERTIES_RSP);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_BLOB_DEINIT_DONE);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_DYNDBG_CONTROL_RSP);
 	IVPU_CASE_TO_STR(VPU_JSM_MSG_PWR_D0I3_ENTER);
@@ -369,27 +369,27 @@ int ivpu_jsm_hws_resume_engine(struct ivpu_device *vdev, u32 engine)
 	return ret;
 }
 
-int ivpu_jsm_hws_set_context_sched_properties(struct ivpu_device *vdev, u32 ctx_id, u32 cmdq_id,
-					      u32 priority, u32 qos)
+int ivpu_jsm_hws_set_cmdq_properties(struct ivpu_device *vdev, u32 ctx_id, u32 cmdq_id,
+				     u32 priority, u32 qos)
 {
-	struct vpu_jsm_msg req = { .type = VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES };
+	struct vpu_jsm_msg req = { .type = VPU_JSM_MSG_SET_CMDQ_PROPERTIES };
 	struct vpu_jsm_msg resp;
 	int ret;
 
-	req.payload.hws_set_context_sched_properties.host_ssid = ctx_id;
-	req.payload.hws_set_context_sched_properties.cmdq_id = cmdq_id;
-	req.payload.hws_set_context_sched_properties.priority_band = priority;
-	req.payload.hws_set_context_sched_properties.realtime_priority_level = 0;
-	req.payload.hws_set_context_sched_properties.in_process_priority = 0;
-	req.payload.hws_set_context_sched_properties.qos = qos;
-	req.payload.hws_set_context_sched_properties.context_quantum = 20000;
-	req.payload.hws_set_context_sched_properties.grace_period_same_priority = 10000;
-	req.payload.hws_set_context_sched_properties.grace_period_lower_priority = 0;
-
-	ret = ivpu_ipc_send_receive(vdev, &req, VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES_RSP, &resp,
+	req.payload.hws_set_cmdq_properties.host_ssid = ctx_id;
+	req.payload.hws_set_cmdq_properties.cmdq_id = cmdq_id;
+	req.payload.hws_set_cmdq_properties.priority_band = priority;
+	req.payload.hws_set_cmdq_properties.realtime_priority_level = 0;
+	req.payload.hws_set_cmdq_properties.in_process_priority = 0;
+	req.payload.hws_set_cmdq_properties.qos = qos;
+	req.payload.hws_set_cmdq_properties.context_quantum = 20000;
+	req.payload.hws_set_cmdq_properties.grace_period_same_priority = 10000;
+	req.payload.hws_set_cmdq_properties.grace_period_lower_priority = 0;
+
+	ret = ivpu_ipc_send_receive(vdev, &req, VPU_JSM_MSG_SET_CMDQ_PROPERTIES_RSP, &resp,
 				    VPU_IPC_CHAN_ASYNC_CMD, vdev->timeout.jsm);
 	if (ret)
-		ivpu_warn_ratelimited(vdev, "Failed to set context sched properties: %d\n", ret);
+		ivpu_warn_ratelimited(vdev, "Failed to set command queue properties: %d\n", ret);
 
 	return ret;
 }
diff --git a/drivers/accel/ivpu/ivpu_jsm_msg.h b/drivers/accel/ivpu/ivpu_jsm_msg.h
index f318306a9e38..dae5bef6ad48 100644
--- a/drivers/accel/ivpu/ivpu_jsm_msg.h
+++ b/drivers/accel/ivpu/ivpu_jsm_msg.h
@@ -29,8 +29,8 @@ int ivpu_jsm_hws_destroy_cmdq(struct ivpu_device *vdev, u32 ctx_id, u32 cmdq_id)
 int ivpu_jsm_hws_register_db(struct ivpu_device *vdev, u32 ctx_id, u32 cmdq_id, u32 db_id,
 			     u64 cmdq_base, u32 cmdq_size);
 int ivpu_jsm_hws_resume_engine(struct ivpu_device *vdev, u32 engine);
-int ivpu_jsm_hws_set_context_sched_properties(struct ivpu_device *vdev, u32 ctx_id, u32 cmdq_id,
-					      u32 priority, u32 qos);
+int ivpu_jsm_hws_set_cmdq_properties(struct ivpu_device *vdev, u32 ctx_id, u32 cmdq_id,
+				     u32 priority, u32 qos);
 int ivpu_jsm_hws_set_scheduling_log(struct ivpu_device *vdev, u32 engine_idx, u32 host_ssid,
 				    u64 vpu_log_buffer_va);
 int ivpu_jsm_hws_setup_priority_bands(struct ivpu_device *vdev);
diff --git a/drivers/accel/ivpu/vpu_jsm_api.h b/drivers/accel/ivpu/vpu_jsm_api.h
index 5ba702e96aa2..c4eb41cb5634 100644
--- a/drivers/accel/ivpu/vpu_jsm_api.h
+++ b/drivers/accel/ivpu/vpu_jsm_api.h
@@ -23,12 +23,12 @@
 /*
  * Minor version changes when API backward compatibility is preserved.
  */
-#define VPU_JSM_API_VER_MINOR 42
+#define VPU_JSM_API_VER_MINOR 43
 
 /*
  * API header changed (field names, documentation, formatting) but API itself has not been changed
  */
-#define VPU_JSM_API_VER_PATCH 0
+#define VPU_JSM_API_VER_PATCH 1
 
 /*
  * Index in the API version table
@@ -139,6 +139,7 @@ enum {
 	 *      does not need per-job fence signalling. Other inline commands objects can be
 	 *      inserted between "job and inline command" pairs.
 	 *  2. Native fence queues are only supported on VPU 40xx onwards.
+	 *  3. This flag is specific to Kernel Mode Submission (KMS) queues.
 	 */
 	VPU_JOB_QUEUE_FLAGS_USE_NATIVE_FENCE_MASK = BIT(1),
 	/*
@@ -266,12 +267,7 @@ struct vpu_job_queue_entry {
 	u32 job_id;
 	/** Flags bit field, see VPU_JOB_FLAGS_* above */
 	u32 flags;
-	/**
-	 * Doorbell ring timestamp taken by KMD from SoC's global system clock, in
-	 * microseconds. NPU can convert this value to its own fixed clock's timebase,
-	 * to match other profiling timestamps.
-	 */
-	u64 doorbell_timestamp;
+	u64 reserved_0;
 	/** Extra id for job tracking, used only in the firmware perf traces */
 	u64 host_tracking_id;
 	/** Address of the primary preemption buffer to use for this job */
@@ -282,7 +278,7 @@ struct vpu_job_queue_entry {
 	u32 secondary_preempt_buf_size;
 	/** Address of secondary preemption buffer to use for this job */
 	u64 secondary_preempt_buf_addr;
-	u64 reserved_0;
+	u64 reserved_1;
 };
 
 /**
@@ -582,10 +578,12 @@ enum vpu_ipc_msg_type {
 	 */
 	VPU_JSM_MSG_DESTROY_CMD_QUEUE = 0x1115,
 	/**
-	 * Control command: Set context scheduling properties
-	 * @see vpu_ipc_msg_payload_hws_set_context_sched_properties
+	 * Control command: Set CMDQ properties
+	 * @see vpu_ipc_msg_payload_hws_set_cmdq_properties
 	 */
+	/** Naming deprecated, use new naming just below. */
 	VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES = 0x1116,
+	VPU_JSM_MSG_SET_CMDQ_PROPERTIES = VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES,
 	/**
 	 * Register a doorbell to notify VPU of new work. The doorbell may later be
 	 * deallocated or reassigned to another context.
@@ -763,10 +761,12 @@ enum vpu_ipc_msg_type {
 	 */
 	VPU_JSM_MSG_DESTROY_CMD_QUEUE_RSP = 0x2216,
 	/**
-	 * Response to control command: Set context scheduling properties
-	 * @see vpu_ipc_msg_payload_hws_set_context_sched_properties
+	 * Response to control command: Set CMDQ properties
+	 * @see vpu_ipc_msg_payload_hws_set_cmdq_properties
 	 */
+	/** Naming deprecated, use new naming just below. */
 	VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES_RSP = 0x2217,
+	VPU_JSM_MSG_SET_CMDQ_PROPERTIES_RSP = VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES_RSP,
 	/**
 	 * Response to control command: Log buffer setting
 	 * @see vpu_ipc_msg_payload_hws_set_scheduling_log
@@ -1249,11 +1249,11 @@ struct vpu_ipc_msg_payload_hws_destroy_cmdq {
 };
 
 /**
- * HWS set context scheduling properties request / response
- * @see VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES
- * @see VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES_RSP
+ * HWS set CMDQ properties request / response
+ * @see VPU_JSM_MSG_SET_CMDQ_PROPERTIES
+ * @see VPU_JSM_MSG_SET_CMDQ_PROPERTIES_RSP
  */
-struct vpu_ipc_msg_payload_hws_set_context_sched_properties {
+struct vpu_ipc_msg_payload_hws_set_cmdq_properties {
 	/** Host SSID */
 	u32 host_ssid;
 	/** Zero Padding */
@@ -1754,8 +1754,9 @@ union vpu_ipc_msg_payload {
 	struct vpu_ipc_msg_payload_hws_create_cmdq hws_create_cmdq;
 	struct vpu_ipc_msg_payload_hws_create_cmdq_rsp hws_create_cmdq_rsp;
 	struct vpu_ipc_msg_payload_hws_destroy_cmdq hws_destroy_cmdq;
-	struct vpu_ipc_msg_payload_hws_set_context_sched_properties
-		hws_set_context_sched_properties;
+	/** Deprecated, use hws_set_cmdq_properties member below. */
+	struct vpu_ipc_msg_payload_hws_set_cmdq_properties hws_set_context_sched_properties;
+	struct vpu_ipc_msg_payload_hws_set_cmdq_properties hws_set_cmdq_properties;
 	struct vpu_ipc_msg_payload_hws_set_scheduling_log hws_set_scheduling_log;
 	struct vpu_ipc_msg_payload_hws_scheduling_log_notification hws_scheduling_log_notification;
 	struct vpu_ipc_msg_payload_hws_suspend_cmdq hws_suspend_cmdq;
-- 
2.43.0

