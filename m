Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713CB606A33C
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBmvUqyq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE96210E282;
	Sun, 20 Dec 2026 11:04:05 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1405E10E569
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 20:22:48 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-94caa6bc4d1so316609085a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797625367; x=1798230167; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h2GvXsc9ffl4Z7DIVOmAvMrOgLpGKmg5zJC+IwLF6sk=;
 b=kBmvUqyqUva2FDonO113+YEPJIofVAMmHcY2kp/E96Ym28zHBfe6Cqnp0fLJvVRixK
 KRzGOxeIhiZ2ebnYy5FV1oEvXUzrysfGkxadLfsG7tW6Dgtlid/BhLrvOPFGSQbUE5Xm
 C11o3EEybONCeuInWPOoN2E66lrJQYN/1VuFqNp/vxzboDm6PbsRM/+Yt0BQ+Zp7+gZo
 MkXZBFbA8RH5/oooZZtq9XCCPpOPcjIHl046Y1lZmLSGiWSVicQPxvbZ759hSRGALiXw
 DdNC6T0vILxzUGYXMmWlNg+APrm5XXxUpHl/E3W9AGLej2wxSiH0/1+6tSMp90CBHFSu
 aFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625367; x=1798230167;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h2GvXsc9ffl4Z7DIVOmAvMrOgLpGKmg5zJC+IwLF6sk=;
 b=VrWsDhGui01pqr82idSfDN92tsBNul+ZLjGIhx3IssNB6F54U/j37tlbTbyNMc9UgS
 wKMOJLxpBYjetCnoyOdoU+Vdd2nNXbiGbZc/O0C+qgV5QI6via7+j/y+yqCSm2vJ3y0R
 WNSCDZCU1y4rqDcyGw4/MlK6jtCIDIeNdV57nt5QiWjerxEJXPfeRC1iPTowr25buOl3
 K1TWvCSzFH8/hNvmHPUZK+3AKisKi8hoAFTGO3lHtdKF+CE48+zcVvpt6102pW3DtC/Q
 LsFf0xBpOJj0LTwl2mn8UOQHRu99ntwNX0DiILWF7JBX7vmnJEl3VXT6lWJUkPeEE1t0
 ixxg==
X-Forwarded-Encrypted: i=1;
 AL+hErGfjIw2tBMHYKdB8KbxVYK9DfkSYDtKr1mKhvTxbCYXGdtetEbD7+Ypg0z1kNF0gnsgcHzC8Nr9eAE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGMAW9GplU2THR8VfMkRlsApyExRYUX3ng3h1zDBQo1Ss+6Jtet
 fQ4ZXRG/RY6zM+cWE6+k29yhCqODre4L/vxXWWDm88FH8zTXNY1pfx3w
X-Gm-Gg: AZFdTZfVPFw4a/RW9N1hvHpMqwHtOn6zP3Murw8A0qKlQ/13Q+ECGYb6+HrgMVn6Mfd
 AweSI/hf2w8P0EP9G/riVJC8LkC1lENXygLoDW1GLodjFtInxlPQsHbbNLfvrFXU8xvPtpS1Bpd
 ghQMjQptIRkdoCbemhuSelMX0enfYsguzNAmmJkezxk45a0AL6DeW3lqRdYz80MUtGguzsjQJPC
 twI+t8J0lrgrSLQnX4eaA5+qqTkLSBNCHX0rflDTKeOUTRn905EDcCluXOXsaXfHzJ/44FfdxlB
 TzuXbuTHEZybQn/vcslRQoIaEp8wN7TBVDBfkZP66h97EvIQy1fxVx628euK8sGbW55gD/7qbMv
 6Xbd4fH26ZfiY+5AMF3hciPv5d1Jh6PcLCyCfTD0iLM5CmSav234EfjSVZBDysN+1Hfp+7mRr7d
 Eun0UO6Dg2fWIkmG6408IjOxnpbxAFqrq35wgiR8EX9KMFsKjVXqgwcVOgbOMnuwGLDPnAi651M
 /cgfuEMqclT9WbvYhZ6gDlFZVCZePDSE6atjOohbCaGks7+LHgSBmToZZzDzsRSTmiEABYISBqR
 nBO8PPNX2XLc0n+9gEswpt7Tf9uQtCjE0u9AxzLFiGWYFmUiBawi8tZ9fLvy+z+USv5waQWHrok
 IpZOYquLoUKWBwONIiKTGtavra/6SLKJq5EtLwS8RCR+x9yIChhl5+teOMFu5n2GTDdcdhw==
X-Received: by 2002:a05:620a:a813:b0:93e:7dfa:2f3f with SMTP id
 af79cd13be357-94f13654c90mr1068684285a.62.1797625366855; 
 Fri, 18 Dec 2026 12:22:46 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df63e14sm741566485a.13.2026.12.18.12.22.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:22:46 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v2 1/5] drm/amdgpu: clear asic_reset_res when a GPU reset
 fails
Date: Fri, 18 Dec 2026 16:22:28 -0400
Message-ID: <20261218202232.1584120-2-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_asic_reset() and amdgpu_device_reinit_after_reset() store
the error of a failed reset in adev->asic_reset_res for each device. The
field is reported and cleared only in amdgpu_device_sched_resume(). When
the ASIC reset fails, amdgpu_device_gpu_recover() goes to reset_unlock
without calling amdgpu_device_sched_resume(), so the field keeps the
error.

The next recovery of the device then reaches amdgpu_device_sched_resume()
with the stale value. The function logs "GPU reset(...) failed" and
returns the old error, even when that recovery's reset succeeded, and the
recovery takes the failure path.

Before commit 11bb33766f66 ("drm/amdgpu: refactor
amdgpu_device_gpu_recover"), a failed ASIC reset fell through to the
scheduler restart, which read the field and cleared it.

On the failure path, report the error of each device whose
asic_reset_res is set and clear the field before the reset lock is
released. The report moves into a helper that both places use: it logs
the error, unless a RAS recovery reports the bad page threshold instead,
and passes it to the host of a virtual function. It logs with dev_err()
instead of dev_info(), and it accepts the NULL reset_context that
amdgpu_pci_resume() passes to amdgpu_device_sched_resume().

Testing: the series was tested as a backport to RHEL 9
(5.14.0-741.29.1.el9_9), not on mainline or amd-staging, on a Ryzen 5
7600X (Raphael iGPU, VCN 3.1.2), single runs. A test-only patch skipped
the per-ring reset, so a full MODE2 reset ran and failed on the hardware
(vcn_dec_0 ring test, -110). After a suspend to RAM and resume, which
power-cycles the VCN, a recovery started through debugfs logged "GPU
reset(2) succeeded!" and an encode ran again. Recoveries after failures
injected by a test-only patch also reported success.

Fixes: 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 54 ++++++++++++++++------
 1 file changed, 39 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7..bd755f7d2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5765,6 +5765,23 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 	return r;
 }
 
+/*
+ * Report the error of a failed reset of @adev. For a RAS error, the bad page
+ * threshold message replaces it: report the GPU as bad instead of the reset
+ * failure. reset_context is NULL in the PCI error recovery.
+ */
+static void amdgpu_device_report_reset_failure(struct amdgpu_device *adev,
+					       struct amdgpu_reset_context *reset_context)
+{
+	if (!reset_context || reset_context->src != AMDGPU_RESET_SRC_RAS ||
+	    !amdgpu_ras_eeprom_check_err_threshold(adev))
+		dev_err(adev->dev, "GPU reset(%d) failed with error %d\n",
+			atomic_read(&adev->gpu_reset_counter),
+			adev->asic_reset_res);
+	amdgpu_vf_error_put(adev, AMDGIM_ERROR_VF_GPU_RESET_FAIL, 0,
+			    adev->asic_reset_res);
+}
+
 static int amdgpu_device_sched_resume(struct list_head *device_list,
 			      struct amdgpu_reset_context *reset_context,
 			      bool   job_signaled)
@@ -5788,21 +5805,7 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 			drm_helper_resume_force_mode(adev_to_drm(tmp_adev));
 
 		if (tmp_adev->asic_reset_res) {
-			/* bad news, how to tell it to userspace ?
-			 * for ras error, we should report GPU bad status instead of
-			 * reset failure
-			 */
-			if (reset_context->src != AMDGPU_RESET_SRC_RAS ||
-			    !amdgpu_ras_eeprom_check_err_threshold(tmp_adev))
-				dev_info(
-					tmp_adev->dev,
-					"GPU reset(%d) failed with error %d\n",
-					atomic_read(
-						&tmp_adev->gpu_reset_counter),
-					tmp_adev->asic_reset_res);
-			amdgpu_vf_error_put(tmp_adev,
-					    AMDGIM_ERROR_VF_GPU_RESET_FAIL, 0,
-					    tmp_adev->asic_reset_res);
+			amdgpu_device_report_reset_failure(tmp_adev, reset_context);
 			if (!r)
 				r = tmp_adev->asic_reset_res;
 			tmp_adev->asic_reset_res = 0;
@@ -5819,6 +5822,25 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 	return r;
 }
 
+/*
+ * amdgpu_device_sched_resume() reports and clears asic_reset_res, but it does
+ * not run when the ASIC reset fails. Report the error of each device here and
+ * clear the field, so that the next recovery does not report this failure.
+ */
+static void amdgpu_device_clear_asic_reset_res(struct list_head *device_list,
+					       struct amdgpu_reset_context *reset_context)
+{
+	struct amdgpu_device *tmp_adev = NULL;
+
+	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		if (!tmp_adev->asic_reset_res)
+			continue;
+
+		amdgpu_device_report_reset_failure(tmp_adev, reset_context);
+		tmp_adev->asic_reset_res = 0;
+	}
+}
+
 static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
 			      struct list_head *device_list,
 			      bool   need_emergency_restart)
@@ -5961,6 +5983,8 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		goto reset_unlock;
 reset_unlock:
+	if (r)
+		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
-- 
2.52.1

