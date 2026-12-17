Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A87606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GkMgfbYk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E895112FD0;
	Thu, 17 Dec 2026 12:29:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BA8A112FD5
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510542; x=1829046542;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ZHdc1bPX25Dxtw62QKaKdUgDzRzAZ7AVcnSD+8IArP8=;
 b=GkMgfbYk/oWZAkSSNL91MYeQ4lW1LWIC6sxxI6wmHCwIM0nyG+SKR1aX
 aiU2MTAPSz49Ao3MdjUmsgNgMhxQZ3kVWpwyiSAER9YfnEl7gG/JbFHvf
 T5L5V4DBJqx95J4Vg/vovWKRushk3xGLuTi067RsJvdf253RxjMgvqzmK
 eRmFR/LTVRoRdMBRvRms+92+vuqnoLMOtibAwvDEqMI1+OhfEJSExcbTP
 dhlLsno7Y9Vd7OqaQx4aBOkzJSP75YQ7o1Yw8uFrEacsX9xxD4DzcRObh
 1iL96Gova3od7vnqNCr2QvKMiST5h977vC0BdjY11FNIeZ+bA7JCso/kO w==;
X-CSE-ConnectionGUID: 6l8SAzTPToSzdNm1iB6kPw==
X-CSE-MsgGUID: JntMFLzHQOunY/XT/+bl6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6535656"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6535656"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:29:02 -0800
X-CSE-ConnectionGUID: PPDaJ7dYQIWtA40r/Cp1hA==
X-CSE-MsgGUID: o/cGFidZS8GV+Kp+M0eZVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19318862"
Received: from try2-8594.igk.intel.com ([10.91.220.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:29:00 -0800
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com, dawid.osuchowski@linux.intel.com
Subject: [PATCH 3/4] accel/ivpu: Add Quality of Service (QoS) support
Date: Thu, 17 Dec 2026 13:22:03 +0100
Message-ID: <20261217122204.3062905-4-dawid.osuchowski@linux.intel.com>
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

Allow to set Quality of Service level per command queue. This
functionality is supported starting from NPU 60XX.

The level is passed to the firmware, whose QoS-based DVFS governor uses
it to choose the NPU frequency scaling policy for the queue's jobs, from
performance-oriented (HIGH) to power-efficient (ECO, UTILITY).

Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
---
 drivers/accel/ivpu/ivpu_drv.c     |   8 ++
 drivers/accel/ivpu/ivpu_job.c     | 141 ++++++++++++++++++++++++++++--
 drivers/accel/ivpu/ivpu_job.h     |   5 ++
 drivers/accel/ivpu/ivpu_jsm_msg.c |   3 +-
 drivers/accel/ivpu/ivpu_jsm_msg.h |   2 +-
 drivers/accel/ivpu/vpu_jsm_api.h  |  34 +++++--
 include/uapi/drm/ivpu_accel.h     |  38 ++++++++
 7 files changed, 215 insertions(+), 16 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..30a3fcc70660 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -245,6 +245,8 @@ bool ivpu_is_capable(struct ivpu_device *vdev, u32 capability)
 	case DRM_IVPU_CAP_MANAGE_CMDQ:
 	case DRM_IVPU_CAP_CMDQ_SET_PRIORITY:
 		return vdev->fw->sched_mode == VPU_SCHEDULING_MODE_HW;
+	case DRM_IVPU_CAP_CMDQ_SET_QOS:
+		return ivpu_hw_ip_gen(vdev) >= IVPU_HW_IP_60XX;
 	default:
 		return false;
 	}
@@ -312,6 +314,9 @@ static int ivpu_get_param_ioctl(struct drm_device *dev, void *data, struct drm_f
 	case DRM_IVPU_PARAM_CMDQ_PRIORITY:
 		ret = ivpu_cmdq_get_priority(file_priv, args->index, &args->value);
 		break;
+	case DRM_IVPU_PARAM_CMDQ_QOS:
+		ret = ivpu_cmdq_get_qos(file_priv, args->index, &args->value);
+		break;
 	default:
 		ret = -EINVAL;
 		break;
@@ -335,6 +340,9 @@ static int ivpu_set_param_ioctl(struct drm_device *dev, void *data, struct drm_f
 	case DRM_IVPU_PARAM_CMDQ_PRIORITY:
 		ret = ivpu_cmdq_set_priority(file_priv, args->index, args->value);
 		break;
+	case DRM_IVPU_PARAM_CMDQ_QOS:
+		ret = ivpu_cmdq_set_qos(file_priv, args->index, args->value);
+		break;
 	default:
 		ret = -EINVAL;
 	}
diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 6942f17022bf..a96f14ddbce6 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -5,6 +5,7 @@
 
 #include <drm/drm_file.h>
 
+#include <linux/build_bug.h>
 #include <linux/bitfield.h>
 #include <linux/highmem.h>
 #include <linux/pci.h>
@@ -158,7 +159,8 @@ static void ivpu_cmdq_free(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *c
 	kfree(cmdq);
 }
 
-static struct ivpu_cmdq *ivpu_cmdq_create(struct ivpu_file_priv *file_priv, u8 priority, u32 flags)
+static struct ivpu_cmdq *ivpu_cmdq_create(struct ivpu_file_priv *file_priv, u8 priority, u8 qos,
+					  u32 flags)
 {
 	struct ivpu_device *vdev = file_priv->vdev;
 	struct ivpu_cmdq *cmdq = NULL;
@@ -180,6 +182,7 @@ static struct ivpu_cmdq *ivpu_cmdq_create(struct ivpu_file_priv *file_priv, u8 p
 
 	cmdq->entry_count = ivpu_cmdq_get_entry_count(cmdq);
 	cmdq->priority = priority;
+	cmdq->qos = qos;
 
 	cmdq->jobq = (struct vpu_job_queue *)ivpu_bo_vaddr(cmdq->mem);
 	cmdq->jobq->header.engine_idx = VPU_ENGINE_COMPUTE;
@@ -207,7 +210,7 @@ ivpu_hws_cmdq_init(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *cmdq, u16
 		return ret;
 
 	ret = ivpu_jsm_hws_set_context_sched_properties(vdev, file_priv->ctx.id, cmdq->id,
-							cmdq->priority);
+							cmdq->priority, cmdq->qos);
 	if (ret)
 		ivpu_jsm_hws_destroy_cmdq(vdev, file_priv->ctx.id, cmdq->id);
 
@@ -329,6 +332,23 @@ static inline u8 ivpu_jsm_to_job_priority(u8 priority)
 	return priority + 1;
 }
 
+static_assert(DRM_IVPU_JOB_QOS_DEFAULT == VPU_JOB_QOS_DEFAULT);
+static_assert(DRM_IVPU_JOB_QOS_HIGH == VPU_JOB_QOS_HIGH);
+static_assert(DRM_IVPU_JOB_QOS_MEDIUM == VPU_JOB_QOS_MEDIUM);
+static_assert(DRM_IVPU_JOB_QOS_LOW == VPU_JOB_QOS_LOW);
+static_assert(DRM_IVPU_JOB_QOS_ECO == VPU_JOB_QOS_ECO);
+static_assert(DRM_IVPU_JOB_QOS_UTILITY == VPU_JOB_QOS_UTILITY);
+
+static inline u8 ivpu_job_to_jsm_qos(u8 qos)
+{
+	return qos;
+}
+
+static inline u8 ivpu_jsm_to_job_qos(u8 qos)
+{
+	return qos;
+}
+
 static void ivpu_cmdq_destroy(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *cmdq)
 {
 	lockdep_assert_held(&file_priv->lock);
@@ -349,7 +369,7 @@ static struct ivpu_cmdq *ivpu_cmdq_acquire_legacy(struct ivpu_file_priv *file_pr
 			break;
 
 	if (!cmdq) {
-		cmdq = ivpu_cmdq_create(file_priv, priority, 0);
+		cmdq = ivpu_cmdq_create(file_priv, priority, VPU_JOB_QOS_DEFAULT, 0);
 		if (!cmdq)
 			return NULL;
 		cmdq->is_legacy = true;
@@ -967,6 +987,27 @@ static int ivpu_submit(struct drm_file *file, struct ivpu_file_priv *file_priv,
 	return ret;
 }
 
+static int ivpu_qos_level_validate(u64 qos)
+{
+	/*
+	 * Explicitly check all possible values given that QoS level
+	 * numeric values are not contiguous according to specification.
+	 */
+	switch (qos) {
+	case DRM_IVPU_JOB_QOS_DEFAULT:
+	case DRM_IVPU_JOB_QOS_HIGH:
+	case DRM_IVPU_JOB_QOS_MEDIUM:
+	case DRM_IVPU_JOB_QOS_LOW:
+	case DRM_IVPU_JOB_QOS_ECO:
+	case DRM_IVPU_JOB_QOS_UTILITY:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 int ivpu_submit_ioctl(struct drm_device *dev, void *data, struct drm_file *file)
 {
 	struct ivpu_file_priv *file_priv = file->driver_priv;
@@ -1063,6 +1104,7 @@ int ivpu_cmdq_create_ioctl(struct drm_device *dev, void *data, struct drm_file *
 	struct ivpu_device *vdev = file_priv->vdev;
 	struct drm_ivpu_cmdq_create *args = data;
 	struct ivpu_cmdq *cmdq;
+	u8 jsm_qos;
 	int ret;
 
 	if (!ivpu_is_capable(vdev, DRM_IVPU_CAP_MANAGE_CMDQ)) {
@@ -1075,13 +1117,25 @@ int ivpu_cmdq_create_ioctl(struct drm_device *dev, void *data, struct drm_file *
 		return -EINVAL;
 	}
 
+	ret = ivpu_qos_level_validate(args->qos);
+	if (ret) {
+		ivpu_dbg(vdev, IOCTL, "Invalid QoS level %u\n", args->qos);
+		return ret;
+	}
+
+	if (ivpu_is_capable(vdev, DRM_IVPU_CAP_CMDQ_SET_QOS))
+		jsm_qos = ivpu_job_to_jsm_qos(args->qos);
+	else
+		jsm_qos = VPU_JOB_QOS_DEFAULT;
+
 	ret = ivpu_rpm_get(vdev);
 	if (ret < 0)
 		return ret;
 
 	mutex_lock(&file_priv->lock);
 
-	cmdq = ivpu_cmdq_create(file_priv, ivpu_job_to_jsm_priority(args->priority), args->flags);
+	cmdq = ivpu_cmdq_create(file_priv, ivpu_job_to_jsm_priority(args->priority),
+				jsm_qos, args->flags);
 	if (cmdq)
 		args->cmdq_id = cmdq->id;
 
@@ -1199,7 +1253,7 @@ int ivpu_cmdq_set_priority(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 pr
 
 	if (cmdq->db_id) {
 		ret = ivpu_jsm_hws_set_context_sched_properties(vdev, file_priv->ctx.id, cmdq_id,
-								jsm_priority);
+								jsm_priority, cmdq->qos);
 		if (ret)
 			goto out;
 	}
@@ -1212,6 +1266,83 @@ int ivpu_cmdq_set_priority(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 pr
 	return ret;
 }
 
+static int ivpu_cmdq_qos_args_check(struct ivpu_device *vdev, u32 cmdq_id, u64 qos)
+{
+	if (!ivpu_is_capable(vdev, DRM_IVPU_CAP_CMDQ_SET_QOS)) {
+		ivpu_dbg(vdev, IOCTL, "Command queue QoS not supported\n");
+		return -ENODEV;
+	}
+
+	if (cmdq_id < IVPU_CMDQ_MIN_ID || cmdq_id > IVPU_CMDQ_MAX_ID) {
+		ivpu_dbg(vdev, IOCTL, "Invalid command queue ID %u\n", cmdq_id);
+		return -EINVAL;
+	}
+
+	return ivpu_qos_level_validate(qos);
+}
+
+int ivpu_cmdq_get_qos(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 *qos)
+{
+	struct ivpu_device *vdev = file_priv->vdev;
+	struct ivpu_cmdq *cmdq;
+	int ret;
+
+	ret = ivpu_cmdq_qos_args_check(vdev, cmdq_id, DRM_IVPU_JOB_QOS_DEFAULT);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&file_priv->lock);
+
+	cmdq = ivpu_cmdq_acquire(file_priv, cmdq_id);
+	if (!cmdq || cmdq->is_legacy)
+		return -EINVAL;
+
+	*qos = ivpu_jsm_to_job_qos(cmdq->qos);
+	return 0;
+}
+
+int ivpu_cmdq_set_qos(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 qos)
+{
+	struct ivpu_device *vdev = file_priv->vdev;
+	struct ivpu_cmdq *cmdq;
+	u8 jsm_qos;
+	int ret = 0;
+
+	ret = ivpu_cmdq_qos_args_check(vdev, cmdq_id, qos);
+	if (ret)
+		return ret;
+
+	ret = ivpu_rpm_get(vdev);
+	if (ret < 0)
+		return ret;
+
+	mutex_lock(&file_priv->lock);
+
+	cmdq = ivpu_cmdq_acquire(file_priv, cmdq_id);
+	if (!cmdq || cmdq->is_legacy) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	jsm_qos = ivpu_job_to_jsm_qos(qos);
+	if (cmdq->qos == jsm_qos)
+		goto out;
+
+	if (cmdq->db_id) {
+		ret = ivpu_jsm_hws_set_context_sched_properties(vdev, file_priv->ctx.id, cmdq_id,
+								cmdq->priority, jsm_qos);
+		if (ret)
+			goto out;
+	}
+
+	cmdq->qos = jsm_qos;
+
+out:
+	mutex_unlock(&file_priv->lock);
+	ivpu_rpm_put(vdev);
+	return ret;
+}
+
 static void
 ivpu_job_done_callback(struct ivpu_device *vdev, struct ivpu_ipc_hdr *ipc_hdr,
 		       struct vpu_jsm_msg *jsm_msg)
diff --git a/drivers/accel/ivpu/ivpu_job.h b/drivers/accel/ivpu/ivpu_job.h
index 6e32fea1eb62..9c5de6dcd565 100644
--- a/drivers/accel/ivpu/ivpu_job.h
+++ b/drivers/accel/ivpu/ivpu_job.h
@@ -27,6 +27,7 @@ struct ivpu_file_priv;
  * @id:                  Unique command queue ID
  * @db_id:               Doorbell ID assigned to this job queue
  * @priority:            Priority level of the command queue
+ * @qos:                 Quality of Service level of the command queue
  * @is_legacy:           True if this is a legacy command queue
  */
 struct ivpu_cmdq {
@@ -38,6 +39,7 @@ struct ivpu_cmdq {
 	u32 id;
 	u32 db_id;
 	u8 priority;
+	u8 qos;
 	bool is_legacy;
 };
 
@@ -84,6 +86,9 @@ int ivpu_cmdq_submit_ioctl(struct drm_device *dev, void *data, struct drm_file *
 int ivpu_cmdq_get_priority(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 *priority);
 int ivpu_cmdq_set_priority(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 priority);
 
+int ivpu_cmdq_get_qos(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 *qos);
+int ivpu_cmdq_set_qos(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 qos);
+
 void ivpu_context_abort_locked(struct ivpu_file_priv *file_priv);
 
 void ivpu_cmdq_release_all_locked(struct ivpu_file_priv *file_priv);
diff --git a/drivers/accel/ivpu/ivpu_jsm_msg.c b/drivers/accel/ivpu/ivpu_jsm_msg.c
index 284e4dcd4a1d..2d0074ceb307 100644
--- a/drivers/accel/ivpu/ivpu_jsm_msg.c
+++ b/drivers/accel/ivpu/ivpu_jsm_msg.c
@@ -370,7 +370,7 @@ int ivpu_jsm_hws_resume_engine(struct ivpu_device *vdev, u32 engine)
 }
 
 int ivpu_jsm_hws_set_context_sched_properties(struct ivpu_device *vdev, u32 ctx_id, u32 cmdq_id,
-					      u32 priority)
+					      u32 priority, u32 qos)
 {
 	struct vpu_jsm_msg req = { .type = VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES };
 	struct vpu_jsm_msg resp;
@@ -381,6 +381,7 @@ int ivpu_jsm_hws_set_context_sched_properties(struct ivpu_device *vdev, u32 ctx_
 	req.payload.hws_set_context_sched_properties.priority_band = priority;
 	req.payload.hws_set_context_sched_properties.realtime_priority_level = 0;
 	req.payload.hws_set_context_sched_properties.in_process_priority = 0;
+	req.payload.hws_set_context_sched_properties.qos = qos;
 	req.payload.hws_set_context_sched_properties.context_quantum = 20000;
 	req.payload.hws_set_context_sched_properties.grace_period_same_priority = 10000;
 	req.payload.hws_set_context_sched_properties.grace_period_lower_priority = 0;
diff --git a/drivers/accel/ivpu/ivpu_jsm_msg.h b/drivers/accel/ivpu/ivpu_jsm_msg.h
index 28ffe07422b0..f318306a9e38 100644
--- a/drivers/accel/ivpu/ivpu_jsm_msg.h
+++ b/drivers/accel/ivpu/ivpu_jsm_msg.h
@@ -30,7 +30,7 @@ int ivpu_jsm_hws_register_db(struct ivpu_device *vdev, u32 ctx_id, u32 cmdq_id,
 			     u64 cmdq_base, u32 cmdq_size);
 int ivpu_jsm_hws_resume_engine(struct ivpu_device *vdev, u32 engine);
 int ivpu_jsm_hws_set_context_sched_properties(struct ivpu_device *vdev, u32 ctx_id, u32 cmdq_id,
-					      u32 priority);
+					      u32 priority, u32 qos);
 int ivpu_jsm_hws_set_scheduling_log(struct ivpu_device *vdev, u32 engine_idx, u32 host_ssid,
 				    u64 vpu_log_buffer_va);
 int ivpu_jsm_hws_setup_priority_bands(struct ivpu_device *vdev);
diff --git a/drivers/accel/ivpu/vpu_jsm_api.h b/drivers/accel/ivpu/vpu_jsm_api.h
index fdab86b822ef..5ba702e96aa2 100644
--- a/drivers/accel/ivpu/vpu_jsm_api.h
+++ b/drivers/accel/ivpu/vpu_jsm_api.h
@@ -23,7 +23,7 @@
 /*
  * Minor version changes when API backward compatibility is preserved.
  */
-#define VPU_JSM_API_VER_MINOR 41
+#define VPU_JSM_API_VER_MINOR 42
 
 /*
  * API header changed (field names, documentation, formatting) but API itself has not been changed
@@ -101,13 +101,13 @@ enum {
 	 * When cleared, batch buffer's commands are processed normally.
 	 * Used for testing and profiling purposes.
 	 */
-	VPU_JOB_FLAGS_NULL_SUBMISSION_MASK = (1 << 0U),
+	VPU_JOB_FLAGS_NULL_SUBMISSION_MASK = BIT(0),
 	/*
 	 * Inline command mask.
 	 * When set, the object in job queue is an inline command (see struct vpu_inline_cmd below).
 	 * When cleared, the object in job queue is a job (see struct vpu_job_queue_entry below).
 	 */
-	VPU_JOB_FLAGS_INLINE_CMD_MASK = (1 << 1U),
+	VPU_JOB_FLAGS_INLINE_CMD_MASK = BIT(1),
 	/*
 	 * VPU private data mask.
 	 * Reserved for the VPU to store private data about the job (or inline command)
@@ -126,7 +126,7 @@ enum {
 	 * job from this queue. When cleared, indicates that job done notification
 	 * should be sent for every job completed from this queue.
 	 */
-	VPU_JOB_QUEUE_FLAGS_NO_JOB_DONE_MASK = (1 << 0U),
+	VPU_JOB_QUEUE_FLAGS_NO_JOB_DONE_MASK = BIT(0),
 	/*
 	 * Native fence usage mask.
 	 * When set, indicates that job queue uses native fences (as inline commands
@@ -140,11 +140,11 @@ enum {
 	 *      inserted between "job and inline command" pairs.
 	 *  2. Native fence queues are only supported on VPU 40xx onwards.
 	 */
-	VPU_JOB_QUEUE_FLAGS_USE_NATIVE_FENCE_MASK = (1 << 1U),
+	VPU_JOB_QUEUE_FLAGS_USE_NATIVE_FENCE_MASK = BIT(1),
 	/*
 	 * Enable turbo mode for testing NPU performance; not recommended for regular usage.
 	 */
-	VPU_JOB_QUEUE_FLAGS_TURBO_MODE = (1 << 2U),
+	VPU_JOB_QUEUE_FLAGS_TURBO_MODE = BIT(2),
 	/*
 	 * Queue error detection mode flag
 	 * For 'interactive' queues (this bit not set), the FW will identify queues that have not
@@ -155,7 +155,7 @@ enum {
 	 * queues: even if they progress the heartbeat, if they run longer than non-interactive
 	 * timeout, then the FW will also identify them as in error.
 	 */
-	VPU_JOB_QUEUE_FLAGS_NON_INTERACTIVE = (1 << 3U)
+	VPU_JOB_QUEUE_FLAGS_NON_INTERACTIVE = BIT(3)
 };
 
 /*
@@ -243,6 +243,18 @@ enum vpu_job_scheduling_priority_band {
 	VPU_JOB_SCHEDULING_PRIORITY_BAND_COUNT = 4,
 };
 
+/**
+ * QOS properties
+ */
+enum vpu_job_qos_level {
+	VPU_JOB_QOS_DEFAULT = 0,
+	VPU_JOB_QOS_HIGH = 1,
+	VPU_JOB_QOS_MEDIUM = 2,
+	VPU_JOB_QOS_LOW = 3,
+	VPU_JOB_QOS_ECO = 6,
+	VPU_JOB_QOS_UTILITY = 7,
+};
+
 /**
  * Job format.
  * Jobs defines the actual workloads to be executed by a given engine.
@@ -1257,8 +1269,12 @@ struct vpu_ipc_msg_payload_hws_set_context_sched_properties {
 	u32 realtime_priority_level;
 	/** Priority relative to other contexts in the same process */
 	s32 in_process_priority;
-	/** Zero padding / Reserved */
-	u32 reserved_1;
+	/**
+	 * QOS level to assign to work of this context.
+	 * Available QOS values: @see enum vpu_job_qos_level
+	 * QOS is only supported on NPU 60XX onwards
+	 */
+	u32 qos;
 	/**
 	 * Context quantum relative to other contexts of same priority in the same process
 	 * Minimum value supported by NPU is 1ms (10000 in 100ns units).
diff --git a/include/uapi/drm/ivpu_accel.h b/include/uapi/drm/ivpu_accel.h
index 9ce19d9c3131..d1312a263fab 100644
--- a/include/uapi/drm/ivpu_accel.h
+++ b/include/uapi/drm/ivpu_accel.h
@@ -97,6 +97,7 @@ extern "C" {
 #define DRM_IVPU_PARAM_CAPABILITIES	    13
 #define DRM_IVPU_PARAM_PREEMPT_BUFFER_SIZE  14
 #define DRM_IVPU_PARAM_CMDQ_PRIORITY	    15
+#define DRM_IVPU_PARAM_CMDQ_QOS		    16
 
 #define DRM_IVPU_PLATFORM_TYPE_SILICON	    0
 
@@ -112,6 +113,13 @@ extern "C" {
 #define DRM_IVPU_JOB_PRIORITY_FOCUS    3
 #define DRM_IVPU_JOB_PRIORITY_REALTIME 4
 
+#define DRM_IVPU_JOB_QOS_DEFAULT	0
+#define DRM_IVPU_JOB_QOS_HIGH		1
+#define DRM_IVPU_JOB_QOS_MEDIUM		2
+#define DRM_IVPU_JOB_QOS_LOW		3
+#define DRM_IVPU_JOB_QOS_ECO		6
+#define DRM_IVPU_JOB_QOS_UTILITY	7
+
 /**
  * DRM_IVPU_CAP_METRIC_STREAMER
  *
@@ -150,6 +158,15 @@ extern "C" {
  */
 #define DRM_IVPU_CAP_CMDQ_SET_PRIORITY	5
 
+/**
+ * DRM_IVPU_CAP_CMDQ_SET_QOS
+ *
+ * Driver supports DRM_IVPU_PARAM_CMDQ_QOS parameter to get/set command
+ * queue Quality of Service level.
+ * This allows changing command queue Quality of Service level after creation.
+ */
+#define DRM_IVPU_CAP_CMDQ_SET_QOS	7
+
 /**
  * struct drm_ivpu_param - Get/Set VPU parameters
  */
@@ -207,6 +224,11 @@ struct drm_ivpu_param {
 	 * Get/Set command queue priority (see DRM_IVPU_JOB_PRIORITY_*).
 	 * DRM_IVPU_JOB_PRIORITY_DEFAULT is treated as DRM_IVPU_JOB_PRIORITY_NORMAL.
 	 * Command queue ID is given via drm_ivpu_param.index.
+	 *
+	 * %DRM_IVPU_PARAM_CMDQ_QOS:
+	 * Get/Set command queue Quality of Service level (see DRM_IVPU_JOB_QOS_*).
+	 * For DRM_IVPU_JOB_QOS_DEFAULT the FW is responsible for choosing its default QoS level.
+	 * Command queue ID is given via drm_ivpu_param.index.
 	 */
 	__u32 param;
 
@@ -554,6 +576,22 @@ struct drm_ivpu_cmdq_create {
 	 * when executing jobs from such queue at the cost of increased power usage.
 	 */
 	__u32 flags;
+	/**
+	 * @qos:
+	 *
+	 * Quality of Service level to be set for related job command queue, can be
+	 * one of the following:
+	 * %DRM_IVPU_JOB_QOS_DEFAULT
+	 * %DRM_IVPU_JOB_QOS_HIGH
+	 * %DRM_IVPU_JOB_QOS_MEDIUM
+	 * %DRM_IVPU_JOB_QOS_LOW
+	 * %DRM_IVPU_JOB_QOS_ECO
+	 * %DRM_IVPU_JOB_QOS_UTILITY
+	 *
+	 * If %DRM_IVPU_CAP_CMDQ_SET_QOS is not supported, the value is still
+	 * validated but ignored and %DRM_IVPU_JOB_QOS_DEFAULT is used instead.
+	 */
+	__u32 qos;
 };
 
 /**
-- 
2.43.0

