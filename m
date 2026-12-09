Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00909606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzWRG5rK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6858F1124F2;
	Wed,  9 Dec 2026 17:25:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A316D1124F2
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 17:25:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4EBBB41267;
 Wed,  9 Dec 2026 17:25:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796837107;
 b=oSY8YeF15HD5TR8rqe39kz+Vv+IF0h9U+hcdXs8+B0PWl4N8BJjq7rjVJEGLAEQ3Ncr+
 y9B2LmJj/047era4uptMZLclgg5O2cCrgdqpz7Gs+jenow6iOE4UgFcfRuXi13BqrCGlh
 RGq3HFqH8WTPl3N9zXkfFOqI/CtRttNLI4u63Kgl5seNN0T7d8DQUeclcYYldCefwI6A7
 4/a1Q1/fsCjaa8HE/KGbQ1OGJCyM/ZdQzuTm4ZqxNtNO3QlfYfw+ZQOxMu5OiaLB7alSn
 WgEZ6MlOX5LxcD2BNNivOT5HRUBpWvvfHtJqPKVDTrsQIgo36WccxFHVhEw2t4+w0cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796837107;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=M6zZKqG7QPJ6Myi1PPda35u5ap4IogeLDIL/5mgLKGY=;
 b=gZqBMvUwryDnkdA7TNhL6nzImMgIj/WSMVa0wEUxN945ua414yRGEIsGFwXrahBANDBh
 geywVhHKqm/82xucIVZQakYXy+TBgJm7C/P3AE0lqe5hZB9EFSaC5kVOJaNlAfuPc6oTP
 fhnXu1whtwDPkM1YcsG38JX7Q97bqiGf++w/fXEIlg0aPkEmsrk42J59XH4FQzV4f042m
 m8LfPtlQgpd+f6DkAtLl6F6QxMkduTczpKly0kx/17Nqry/RlCExa2pEoRhfvmFjXGfSj
 4/hxb8yJ5LsozuVcWc3gEC7bB+VT0O+W0HaM0KeqR7Yu7fjFGtyLuFNMZ8egb0lSjfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9AEB11F0092B;
 Wed,  9 Dec 2026 17:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796837107;
 bh=M6zZKqG7QPJ6Myi1PPda35u5ap4IogeLDIL/5mgLKGY=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=MzWRG5rKRUVMgF3pKb/xEn96Pw4vADF1WFub1E1HrrhIIlQvL0ev+QfROv5EZUTH3
 hmTx0ujP4NihP+4JzTsq6M5jscQzJruL7LgXbVdKh5dg3F5CMJqHxhrUJTAmWiolx4
 y8eexLI+GBVG47djvhjzZqy2D71nKUHLzeOJubRIRjfS+++m09QnS6KJUidkjh0vgU
 VDuXstrz1qvnd7PhZ/RooNDmrBWSK5DQU9vyZ3rBEANLHP5wYweBJ1pPxNH+NYSRTw
 W5V3NDdJ4Rc7Ksd4AS+L8xrVBx13dbDEw46ekICx9MxxadEBVgmDo6FADHdGOzvuty
 WVmGIS9cyreEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1B51D51A9E;
 Wed,  9 Dec 2026 17:25:06 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 17:25:05 +0000
Subject: [PATCH RFC] accel/ivpu: Require CAP_PERFMON to start the metric
 streamer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-ivpu-ms-rfc-v1-1-090dc16b4d01@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPCOGWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3cyyglLd3GLdorRk3cREyxTLlNRkC9MkAyWgjoKi1LTMCrBp0Up
 Bbs5KsRDB4tKkrNTkEpA5SrW1AKUvmk50AAAA
X-Change-ID: 20261209-ivpu-ms-rfc-aa9d9dec85b0
To: ogabbay@kernel.org, andrzej.kacprowski@linux.intel.com, 
 dawid.osuchowski@linux.intel.com, karol.wachowski@linux.intel.com
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 jacek.lawrynowicz@linux.intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796837105; l=3131;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=bpTbAIfoUtBMmbdLBbYRnXUf/du+kx22MeNtAmszzl0=;
 b=F107liA/9ST64ZTHA3r5Sm1+px7K4R9Yn+T5UkuYjEZrrs9f4TxYooRnZY2sIWNkvbqcbD20q
 ycCPo1rzMirCa+SI0Jrl17ZJkT/fMhtqYteQgME3HjG/dz6lluS7KL/
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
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
Reply-To: shyckless@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

The metric streamer ioctls need no privilege, so any user who can open
the accel node can sample NPU metrics. The request that
ivpu_jsm_metric_streamer_start() sends to the firmware only carries the
metric group mask, the sampling rate and the buffer:

	req.payload.metric_streamer_start.metric_group_mask = metric_group_mask;
	req.payload.metric_streamer_start.sampling_rate = sampling_rate;
	req.payload.metric_streamer_start.buffer_addr = buffer_addr;
	req.payload.metric_streamer_start.buffer_size = buffer_size;

There is no context ID, so the driver does not ask the firmware to
limit the counters to the caller's work. Intel's VTune documentation
for NPU profiling also says that it "collects metrics system-wide,
similar to CPU uncore metrics" [1]. If that holds for these metric
groups, the counters, such as DMA bandwidth and cache hits and misses,
include the work of other users.

i915 restricts global OA sampling with perfmon_capable() when
perf_stream_paranoid is enabled. Propose the same capability
requirement for starting an IVPU metric streamer: return -EACCES unless
the caller has CAP_PERFMON or CAP_SYS_ADMIN.

Found with a static analysis tool and checked by hand.

Link: https://www.intel.com/content/www/us/en/docs/vtune-profiler/user-guide/2026-0/npu-exploration-analysis.html [1]
Fixes: cdfad4db7756 ("accel/ivpu: Add NPU profiling support")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
This is an RFC because I can't see in the driver what the firmware
actually samples, and because it changes what users in the render or
video group can do. Two questions:

- Intel's NPU profiling documentation describes metric collection as
  system-wide. Does that scope apply to the metric groups exposed
  through this ioctl on all supported devices and firmware versions?
  If they only count the caller's own work, this patch is not needed.
- If they are system-wide, should IVPU use a direct perfmon_capable()
  check as here, follow the system-wide perf permission policy (as xe
  does with perf_allow_cpu()), or provide an administrator-controlled
  opt-out like i915's perf_stream_paranoid, so that unprivileged
  profiling keeps working where the admin allows it?

Found by code inspection; compile tested only (W=1), not tested on
hardware.
---
 drivers/accel/ivpu/ivpu_ms.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/accel/ivpu/ivpu_ms.c b/drivers/accel/ivpu/ivpu_ms.c
index 489ab51d3341..2d19b089792a 100644
--- a/drivers/accel/ivpu/ivpu_ms.c
+++ b/drivers/accel/ivpu/ivpu_ms.c
@@ -4,6 +4,7 @@
  */
 
 #include <drm/drm_file.h>
+#include <linux/capability.h>
 #include <linux/pm_runtime.h>
 
 #include "ivpu_drv.h"
@@ -46,6 +47,9 @@ int ivpu_ms_start_ioctl(struct drm_device *dev, void *data, struct drm_file *fil
 	    args->sampling_period_ns < MS_MIN_SAMPLE_PERIOD_NS)
 		return -EINVAL;
 
+	if (!perfmon_capable())
+		return -EACCES;
+
 	ret = ivpu_rpm_get(vdev);
 	if (ret < 0)
 		return ret;




