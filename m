Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB71606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvnNnBNc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3ReU0rh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39AF610E174;
	Mon, 28 Dec 2026 05:37:21 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 461A710E5F9
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:37:10 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3pjIT1010795
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:37:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZP2eHMojbvLgXGnkndB+N23H+ecMA6vZaFR+yD83uck=; b=CvnNnBNc36dIFp1d
 e0+uXBSMbc6j6XQSssQD7dmN2RTdip7l/Y6ZWWBIF77TsZCVLtKU79cnWe8LmPXk
 /6Ipz84tTat14CbxTkkBJm2U9GF9pJqzCe9Zt/PmBNUS4bNnSS+lEeAC3bCiw8n0
 n1JVFblyzsoN5BCdH4ZGW883uz5lNx107Fgp6AsmOkWCcC3eIiesF9h5VSP1rhYI
 8DHy+subm4tjg8kqNa0EnLLB97lhakpPZ08uvcwi670mUoq4U5bfsSOe46bShqqx
 miGDdCDXXsO21DHEQoXafMWOouTOQk67QiT8ibFkb27z5rpXG8VQ8vcbi2P+2tl3
 O2oi5A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9uwv5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:37:09 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b9c4f48b8aso6406755a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436229; x=1799041029;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZP2eHMojbvLgXGnkndB+N23H+ecMA6vZaFR+yD83uck=;
 b=X3ReU0rhrq4UlI/ncj2P9qqHa7p8oUoZ5JzEHOsBYKQZdSFkB2gKsp6MKB/8rkAsmM
 3BGgydiKTyS5QZEv5NWKB7qoTq+jN9DfAFHWnWebbUEqFDj2j9Vms73JJzkw2zhvqZed
 +sJ/5CzG8TiwkJkwACmXgXrZn0mVDCgASIPCtVocEBHEb43lvy8a7hNakP6fslkQ9A2s
 4DM29ROuPZZsLadvqco7s0yayN1HrPdOt9bw9WUtYUnpbdsuu95SUruZCcvV/PfDS9BG
 Rk+d7XvcklJHsltJ/q8QkGr1zHoySVmju6dEoIjhhw0ADYBVj6QtHcYoNJlmZurQyZQ5
 invg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436229; x=1799041029;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZP2eHMojbvLgXGnkndB+N23H+ecMA6vZaFR+yD83uck=;
 b=Kuu6qJBmohTUhx+qg2a/z2TKLHZSNMrfMhZPU9SS6HJKXeSvzpRZdIs7pvXulGTBpX
 ynKPmc4BkFWHQtm/nyN6eeqJV2KbyTbqvYcNCZYkNbsXPBIV10nne9xmF3vFNZWSNpfg
 XM8OBo4PikyYXEiOQr0Bmeb0Fl1AwDel9k1YAXAXsknmJ9J3LnRVsDONBt13hw3gXpTu
 fu7U34Xld/DmhS3m2ThBKIgofFdduzPU16s+VYeBvbmL8au6w8AhGWshg8SiBJ5z2P+V
 kaNK1ueoMfJujuWAi4EwzcmeA4Yp+IeiXomJwRfIqdiWFYBVBxzB3E5rBdcCNk31G4tG
 vQCA==
X-Forwarded-Encrypted: i=1;
 AL+hErHbojgd+SpskWUzf5OPxUNqxiU8vsWUsKDjJ8sOXuCe8xcUIPFvKjVyCg202rfSQtzq6Kc3EyOvvv4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHxrYRr0Q3NfBjK2dlN3fzFfN8LaE/N9pN14pe65IDUlEJ7GF/q
 S0oDgdAnifEBTUArSkkCT8Q8TGKMgBzBvweaqBybS3fTIsM5cd3uXD2K6cWMAFocetDXe0NRR52
 S3F+a8hvSs+dULyX/qtFX5JuHYMU/qmJrHmVQxEy2lkIKWMrDwbJZXM+FBBG1uPRnA6NCU+8=
X-Gm-Gg: AZFdTZe3oLpq47OArLX62QY5br3rfDBk8HoADPIThl31/AeZJAz3lj37DT8IqqcxCLs
 L8dE+69Mujpr4ZO8zYb+h6ammvTXCQxFJlPZfp3fgUCKSMghO9cXMvcW8T9EIpAzbry+cYAf9wD
 p6aW2+5UsWtog4CBM7Hrk1DyO/UIE/D5GyEkYw2DYaVf3i4nDqvpGUWiwSky1TvMIwx7dSDR/HA
 8E+MRp3Hk78Bh2ILqtrZi3rhvlRHm9UiQd/nR8K8BBusC0gQNtq063fs4bqqYtXLXQMAZI4nE4Y
 6UaY6frlFyKCk/M96Lqg3FnupK0jYylCxOrsKNZzwsIgqSxM0tOC5kHQKaisyYi/SP3YN9Gp9+0
 pg2SfHJdsUqScRpHsOo/AOPzLEdwZi91My8wJWeQ+mcx1UZ2h2lSVtBsElmHmAaHdxTLyz73XoB
 UCzN/fhB3fj1ngUbE=
X-Received: by 2002:a17:90b:4ad0:b0:3b7:e593:a377 with SMTP id
 98e67ed59e1d1-3bbbb6b5d2cmr15396017a91.28.1798436228968; 
 Sun, 27 Dec 2026 21:37:08 -0800 (PST)
X-Received: by 2002:a17:90b:4ad0:b0:3b7:e593:a377 with SMTP id
 98e67ed59e1d1-3bbbb6b5d2cmr15396002a91.28.1798436228426; 
 Sun, 27 Dec 2026 21:37:08 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.36.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:37:06 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:41 +0530
Subject: [PATCH v5 10/26] accel/qda: Add FastRPC invocation contexts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-10-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
 andersson@kernel.org, rob.clark@oss.qualcomm.com,
 lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
 sandheep@qti.qualcomm.com, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Daniel Pereira <danielmaraboo@gmail.com>,
 Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Bharath Kumar <quic_bkumar@quicinc.com>,
 Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=9016;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=J2ZpCzqUwPiWUW2NNYZcykU1ertU2PSNnI15jTw2HWQ=;
 b=5GV5RFALG0PZimIRWMLM+HZjbu+Z3l9/qjdVPpt3aHBTlhczrvqceePPmKxLX5kN/MCirncAd
 8IpFlJcbiPsB6HhSm27YiI3H04pmRcn3KE0BjnyT84Cd3HH17sNsKOE
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b31f585 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pp-U2aTCg7ZuiRvsgaoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: jdUcY8gU55TYU7gL3k_a_yGYHa_dXrSI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX4QxbWYv4BWtQ
 htVIj6qwxfimsM/5zKRU/NFP5vTZ4cSmuRVWkhNFRgh6k6Dqh+5EdqomKTygAKVFcYUC5Ko86Zp
 lSzFkgM2Jo3CrMXqhsBu2vBpkrZDtN/VXm7Atk4tsRUwcyzVHFfXojVX+59IIWGZq/HEPRBWLVI
 q2fsiS8z0h0CIzCUevx3qfAggzDeb/KmhrKaOwEQbY/kxAX9Lymv063zQCVKR25ht+zORKni/lJ
 KqAvP3RiqUx/+nUhUxT9FczsLS4P4ZYfyZSkQ00dNnru04uLgMc46ldobuzn5CQL3gwkMsE+4YZ
 eJcacXgX3eULzJWdHAYaEPFDYirFWKGc6a/vh3Xy+N54kqk6O9H3ahZU5eIu7tusspGZmRX8jiO
 VdQzgpCX1gJGEpBIAokTscA57NbkKmRH6AGct52rMcqHD8usfZEXRuZhKkOqknOCjaeBlwj1YYb
 CKViPhvL5Jw207NVMFw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXxAWpA+jSi84f
 CO3GOnCceJDv839bWvXUBNnNNya0IWPXKCRrZTbIKgtplCNw6wWs+5auxtB0Fn6EoMZHxMkIhzj
 LiGNCPvtz+M/yV+XxcUoVivDc2ShQxs=
X-Proofpoint-GUID: jdUcY8gU55TYU7gL3k_a_yGYHa_dXrSI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Running something on the DSP means sending it a message and waiting for
the reply. Add the bookkeeping for an invocation that has been sent and
not yet answered, before there is anything to send.

The DSP identifies an invocation by a context value it echoes back in
its response, so each invocation gets an entry in a per-device lookup
table and the entry's index is placed in that value. The index is only 8
bits wide and is reused as soon as its invocation is freed, so a late or
duplicate response could otherwise name an ID that now belongs to a
different invocation and complete it early, with its caller then reading
a buffer the DSP is still writing. To tell the two apart, each context
also carries a sequence number that does not repeat in practice, for the
response handler to check.

An invocation is removed from the table only when its last reference is
dropped, never when its caller gives up waiting, so an ID cannot be
reused while the old invocation can still be found and completed. The
number of invocations in flight on one device is bounded by the size of
the ID space, which also bounds what they can allocate.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/Makefile      |  1 +
 drivers/accel/qda/qda_drv.c     |  4 +++
 drivers/accel/qda/qda_drv.h     |  8 +++++
 drivers/accel/qda/qda_fastrpc.c | 73 +++++++++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h | 67 +++++++++++++++++++++++++++++++++++++
 5 files changed, 153 insertions(+)

diff --git a/drivers/accel/qda/Makefile b/drivers/accel/qda/Makefile
index 0996e4ed5798..aee69cd7d150 100644
--- a/drivers/accel/qda/Makefile
+++ b/drivers/accel/qda/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_DRM_ACCEL_QDA)	:= qda.o
 qda-y := \
 	qda_cb.o \
 	qda_drv.o \
+	qda_fastrpc.o \
 	qda_gem.o \
 	qda_ioctl.o \
 	qda_legacy_ops.o \
diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index 21113deceaad..6955b98e18b0 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -100,6 +100,9 @@ struct qda_dev *qda_alloc_device(struct device *dev)
 
 	INIT_LIST_HEAD(&qdev->cb_devs);
 	mutex_init(&qdev->import_lock);
+	xa_init_flags(&qdev->ctx_xa, XA_FLAGS_ALLOC1);
+	qdev->ctx_next = 1;
+	atomic64_set(&qdev->ctx_seq, 0);
 
 	return qdev;
 }
@@ -122,6 +125,7 @@ int qda_init_device(struct qda_dev *qdev, int num_cbs)
 void qda_deinit_device(struct qda_dev *qdev)
 {
 	qda_memory_manager_exit(qdev->iommu_mgr);
+	xa_destroy(&qdev->ctx_xa);
 	mutex_destroy(&qdev->import_lock);
 }
 
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 9dc4679e6814..01f79576c84f 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -6,12 +6,14 @@
 #ifndef __QDA_DRV_H__
 #define __QDA_DRV_H__
 
+#include <linux/atomic.h>
 #include <linux/auxiliary_bus.h>
 #include <linux/device.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
 #include <linux/rpmsg.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 #include <drm/drm_device.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_file.h>
@@ -97,6 +99,12 @@ struct qda_dev {
 	 * calling file to.
 	 */
 	struct qda_session *importing_session;
+	/** @ctx_xa: Invocations in flight, keyed by context ID */
+	struct xarray ctx_xa;
+	/** @ctx_next: Where the next context ID search starts, under @ctx_xa's lock */
+	u32 ctx_next;
+	/** @ctx_seq: Distinguishes invocations that reuse a context ID */
+	atomic64_t ctx_seq;
 	/** @soc_data: Per-SoC DSP integration parameters */
 	const struct qda_soc_data *soc_data;
 	/**
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
new file mode 100644
index 000000000000..5b1bf6a226fa
--- /dev/null
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -0,0 +1,73 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/bitfield.h>
+#include <linux/slab.h>
+#include "qda_drv.h"
+#include "qda_fastrpc.h"
+
+/**
+ * qda_fastrpc_context_free() - Release an invocation
+ * @ref: Reference counter embedded in the invocation
+ *
+ * Runs when the last reference goes. The invocation leaves the lookup table
+ * here and not earlier, so that its ID cannot be handed to a new invocation
+ * while this one can still be found and completed.
+ */
+void qda_fastrpc_context_free(struct kref *ref)
+{
+	struct qda_fastrpc_invoke_ctx *ctx =
+		container_of(ref, struct qda_fastrpc_invoke_ctx, refcount);
+
+	xa_erase(&ctx->qdev->ctx_xa, FIELD_GET(QDA_FASTRPC_CTXID_MASK, ctx->ctxid));
+	kfree(ctx);
+}
+
+/**
+ * qda_fastrpc_context_alloc() - Allocate an invocation and give it an ID
+ * @qdev: Device the invocation is issued on
+ *
+ * The caller holds the initial reference and drops it with
+ * qda_fastrpc_context_free().
+ *
+ * The invocation becomes findable in the lookup table here, before anything
+ * is sent to the DSP, so teardown can see an invocation that is still being
+ * prepared. Only the caller's reference exists at that point, which is why
+ * @send_ref_held starts clear: nothing but the send path may drop a
+ * reference on the response handler's behalf.
+ *
+ * Return: The new invocation, or ERR_PTR on failure
+ */
+struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev)
+{
+	struct qda_fastrpc_invoke_ctx *ctx;
+	u32 id;
+	int ret;
+
+	ctx = kzalloc_obj(*ctx);
+	if (!ctx)
+		return ERR_PTR(-ENOMEM);
+
+	init_completion(&ctx->work);
+	kref_init(&ctx->refcount);
+	ctx->qdev = qdev;
+	/* Anything but a status the DSP could send, until it answers */
+	ctx->retval = -1;
+
+	/*
+	 * ID 0 is never used, so a zeroed context in a response matches
+	 * nothing. Allocated cyclically, so a busy table does not cost a walk
+	 * of the whole range under the xarray lock.
+	 */
+	ret = xa_alloc_cyclic(&qdev->ctx_xa, &id, ctx, XA_LIMIT(1, QDA_FASTRPC_CTXID_MAX),
+			      &qdev->ctx_next, GFP_KERNEL);
+	if (ret < 0) {
+		kfree(ctx);
+		return ERR_PTR(ret);
+	}
+
+	ctx->ctxid = FIELD_PREP(QDA_FASTRPC_CTXID_MASK, id) |
+		     FIELD_PREP(QDA_FASTRPC_CTXID_SEQ_MASK,
+				(u64)atomic64_inc_return(&qdev->ctx_seq));
+
+	return ctx;
+}
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
new file mode 100644
index 000000000000..b6daf5b44149
--- /dev/null
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -0,0 +1,67 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_FASTRPC_H__
+#define __QDA_FASTRPC_H__
+
+#include <linux/bits.h>
+#include <linux/completion.h>
+#include <linux/kref.h>
+#include <linux/types.h>
+
+struct qda_dev;
+
+/*
+ * Layout of the context the DSP echoes back in its response:
+ *   [63:16] sequence number
+ *   [15:8]  context ID, the key in the device's lookup table
+ *   [7:0]   reserved for the protection domain, set when the message is built
+ *
+ * The context ID is narrow and is reused as soon as its invocation is freed,
+ * so a late or duplicate response could name an ID that now belongs to a
+ * newer invocation. The sequence number, which never repeats in practice,
+ * lets the response handler tell the two apart.
+ */
+#define QDA_FASTRPC_CTXID_MASK		GENMASK_ULL(15, 8)
+#define QDA_FASTRPC_CTXID_SEQ_MASK	GENMASK_ULL(63, 16)
+#define QDA_FASTRPC_CTXID_MAX		(QDA_FASTRPC_CTXID_MASK >> 8)
+
+/**
+ * struct qda_fastrpc_invoke_ctx - One invocation in flight
+ */
+struct qda_fastrpc_invoke_ctx {
+	/** @qdev: Device the invocation was issued on */
+	struct qda_dev *qdev;
+	/** @ctxid: Wire context with the protection domain bits clear */
+	u64 ctxid;
+	/** @retval: Status the DSP reported, or an error if it never answered */
+	int retval;
+	/** @work: Completed once the DSP has answered */
+	struct completion work;
+	/**
+	 * @refcount: Keeps the invocation alive for everyone who may still
+	 * touch it: the caller and, once a message is sent, the response
+	 * handler.
+	 */
+	struct kref refcount;
+	/**
+	 * @send_ref_held: Whether the reference taken on behalf of the
+	 * response handler is still outstanding.
+	 *
+	 * The caller's reference is taken here, before any message is sent,
+	 * while the response handler's is taken only once the message goes
+	 * out. Both the response handler and the teardown path that fails
+	 * outstanding invocations have to drop that second reference, and
+	 * exactly one of them may do so. Each test-and-clears this flag under
+	 * the xarray lock, so whichever gets there first owns the drop and
+	 * the other leaves it alone.
+	 */
+	bool send_ref_held;
+};
+
+struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
+void qda_fastrpc_context_free(struct kref *ref);
+
+#endif /* __QDA_FASTRPC_H__ */

-- 
2.34.1

