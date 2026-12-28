Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5330606A687
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7y28TlU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A1+9rDUD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DADFE10E854;
	Mon, 28 Dec 2026 05:37:54 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B45110E854
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:37:43 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3pUsl1583628
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=; b=X7y28TlUWcPX3X8N
 2fy4dfquprzAqWcB+akdFwYcoe26EJhBhMvvYznJtj4kCWr4a280yUVwXc+thVfR
 JmLpRIpjdhlRqwANtnkANpvETGOMX9WJrKhq3nmkeTfOzXZQ5g/JPa2YQFiQHO2Y
 UadUBFZfmmAcj2JjYnDr0aQD//mqAHpgEV2NNiEcbnZ1RMFHDP/hn8jCG6ufM/8y
 U0of5UfehGNSNeqeDW8QQCehz3g3LtmyszOW7/6QjLt8ulMIpA5u1pQrSQqunY6A
 gEJ/PS3da5Is3/7KaWWwU1xYOFPLfvIw7jKociD5opiKSqt6lIWZ7HLRULIO8z9q
 0wbRYw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7m1ep-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:37:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f7b17fa68bso44735345ad.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436261; x=1799041061;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=;
 b=A1+9rDUDc3QfBy2xv0+sQAZEJL4hFI8GVuDvNKQCxEQzhlBbQlZn/HdIpPFW0qqjJB
 8cvH5JfG396ECWrLT5xH2a4QazWMFXGSktD2FohRWAcdxuULo1cHCd8WJ7gaNQ8dgFoV
 erDHiuacSI2zq6Z7g82e9NA5zjKZFjWboWxowvMeo625BYcmFOiI7EtLMDQ3pSMO9BRc
 9vIMfHqOxDt7wie8PbRpqQbOMJKV/YgAideSrMw6wlm/zU8aqxdfHDVKxLYtGG1BnCsj
 d0P+gteKxYOw6PowgJZY4VjPNmolNWzFT3+PCVmEQCtbImzEZWSVEae5mkCok1No4srg
 8yQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436261; x=1799041061;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=;
 b=QEO8W9LcyJKNxN36O1K+S0MLbfncVtQrANsPMDDv3CXfvMaWW+YQhYEMCnzdeMew7R
 4YJU2JMEoUbcm7QZDvKe39r2abuE2arl1Y3vhBUdiD+ZwyuUW0/2bLpPM3IY4t9LbEPN
 tFA50lUUjVc53OEOPXCIyoyTV7gKZDrOi84eBJUBU1RBPBoivRllq82G69IcCm4kZNtz
 EjHZBeBATUlmWP9oAuDTNKKRNqzEChTUVdPj2EFkncnzTH3TN95HmuunpU9Esv3ZI1zA
 N56z8/NBx/JuzHo8KkiixB+pjFWodMyjzaFJV3aagzHI91Xs8M58fKKKk0CZ1s5u2ksq
 Hxmg==
X-Forwarded-Encrypted: i=1;
 AL+hErHYWU/srzcHWlPyWlps2d/s/+k0iMKzKcVvNqMmApX7ZbY7JTnwUFvYFApOoPrz0KyRPNYJQgfN+iU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGKVnOsQcy9huRh5piX/makQcn7o9HstO/0UoE0ooNkZcIBFBoc
 ge++EpvpNTKwNTRc8sxCbL3W5WQq7t+YMFxqtnDzwux7si0ZeZdHsGozrYG5Ts6ur4OHN/5Nfjq
 3bqExisqkizREiDYhqJak498QLjx6vNtlhnZg1kjc43MSbXNiw1Z9NBYOlHIrpIpqykgRL7M=
X-Gm-Gg: AZFdTZcQayTUZpIx7I7njKiImLqcS46wfRw2D+cBfVF3ZBdent0NduPVp+aI55qE7XL
 R8EHxFEOCpRK9jznD/GIcVXXhEztVgB7ea5HM9x8yaD4rtCCgF5kS9tmxcm8WUcZlt+nM3MCwdg
 UTLNSvIxg2/Ig2kIMgw5dDhJT0Mr9dPR+63aYmWd1oq/xKXoFFWlpsU1Srw78q9l9ZJD6+zdVLd
 30ja/mzrY2efvBshwG6ZDUkTIg/xI1zsbYx/7FE7Rfa6ZWp8oIlMTSs+l+bhXdsWsW5FrHjARLI
 1oRsKIuqfjP0y7AjqVg8FjROCKnkmOEFCjCrmIc7Af2idfTlsV/W4U17cWZW1hNuybvdkIlNbS4
 oaxf3klLRDOuJGMGuKc9SjOyBn9Hjx6QF9+GnXjcfxNo/xLM8fjCUOXtbMlQE16CzMf4Sry+CTJ
 SWdm5NPg39jQv6lqM=
X-Received: by 2002:a17:90b:35cc:b0:3b9:568f:61b8 with SMTP id
 98e67ed59e1d1-3bbbb7d4a2emr15137147a91.43.1798436260887; 
 Sun, 27 Dec 2026 21:37:40 -0800 (PST)
X-Received: by 2002:a17:90b:35cc:b0:3b9:568f:61b8 with SMTP id
 98e67ed59e1d1-3bbbb7d4a2emr15137106a91.43.1798436260312; 
 Sun, 27 Dec 2026 21:37:40 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.37.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:37:39 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:44 +0530
Subject: [PATCH v5 13/26] accel/qda: Add the invocation ioctl and teardown
 on unplug
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-13-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=10289;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=ko/8Q8yzQxDHZu+L6bVPiLHjc+ATRAWffWZpQJh+iWM=;
 b=C5+ov8WaCam8ck4lzMjLw5rIgYEDSYbUA2Ho7tMHNHbxSh+vBewDddUJRTM00YZ4j2VGG7zHl
 fksSTlFkJGNDqbBgC2uB/jZ8xe9eBavRRtYqPTt72ORdOMXkk7B5q5D
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-GUID: P0i1IUlWLOVdXlXfaDOLKh-HI4NMNrfW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXycq9mg1A5oWW
 CxbuJi2R0SztIOP8ZUUZyJYovbaLboxLH+AC/ZxTRQ59/p/XvFmw0SwWbDzmW4lLNALAWy3qFXf
 11nN78d4GKb7vJg+wzTo50fzpMF9huWa+TEJ/aU0eKw+Gx0UFHklfIMHuOcU2hcO6L6XtwfvHuB
 FiqsWelaNM+EA044+kev37goepZIpnV2KUJ5EhMJZBdmjFaDr/HjeVbqjluRj9mlWUo72MW4y6E
 4beqLcFMYX1AcO7I6Z6JS2SA+ZQym2lc0h7GIZsk5mb1hfHcUfMg2148IOmBZfgFGxl5bXOT704
 7a0FwxAFlY7lu70aDQvlomsSO45r5t7nabEwhQtKh5/yDFzHCh91pPlyS+WeHgdoRXeY8noBkGC
 y4hsbvZR//y4S80yGu3fC+LQ7cmhYQ33A7wIg1QPziqH5hrEr6zMAqi4j6ypaaEWaJXptD85qUC
 DW7NehBhUMQTVQ7msfg==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b31f5a6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vY38KJAGt4qQ9b-F3R8A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: P0i1IUlWLOVdXlXfaDOLKh-HI4NMNrfW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX6+cTNHREb/9E
 ViLX4E0wbK3katSXDdbrYgm+9EW4BP2TULQGl3Hx3a7jXpR5Lvldx2Y5yIHCFv2lClPXA736NCf
 wq6dlnJQ/z+rovAwgMvtdtVE33o2pFA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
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

Tie the invocation pieces together behind an ioctl: allocate an
invocation, take its arguments from user space, build the payload, send
it to the DSP, wait, and act on the answer.

The wait is interruptible, so a DSP that never answers does not leave
the caller unkillable. An interrupted caller drops its own reference and
returns, but the invocation lives on, because the DSP still owns the
payload buffer and may write into it. It is freed once the DSP answers
or the transport goes away.

When the remote processor goes away, invocations may be waiting for
answers that will never come. Those waiters are failed with -EPIPE and
woken so they can release the buffers they hold. The flush runs after
the device is unplugged, so nothing new can be sent while it walks the
table.

An invocation is findable from the moment it is allocated, which is
before anything is sent, and the response handler may already have
answered one whose waiter has not run yet. Neither holds the reference
the send path takes for whoever finishes the invocation, so the flush
does not assume it owns that reference: it and the response handler each
claim it, and only the one that succeeds completes the waiter and drops
it. Without that, a DSP crash racing an in-flight invocation would drop
a reference nobody took, freeing a context the ioctl is still using.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c     |   1 +
 drivers/accel/qda/qda_fastrpc.c | 102 ++++++++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h |   2 +
 drivers/accel/qda/qda_ioctl.c   |  36 ++++++++++++++
 drivers/accel/qda/qda_ioctl.h   |   1 +
 drivers/accel/qda/qda_rpmsg.c   |   1 +
 include/uapi/drm/qda_accel.h    |   3 ++
 7 files changed, 146 insertions(+)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index 2bc9fc5ab0cb..a5a87f4074cd 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -110,6 +110,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_QUERY, qda_ioctl_query, 0),
 	DRM_IOCTL_DEF_DRV(QDA_GEM_CREATE, qda_ioctl_gem_create, 0),
 	DRM_IOCTL_DEF_DRV(QDA_GEM_MMAP_OFFSET, qda_ioctl_gem_mmap_offset, 0),
+	DRM_IOCTL_DEF_DRV(QDA_REMOTE_INVOKE, qda_ioctl_invoke, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 8badcfe513f5..b460aa5c7985 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -12,6 +12,7 @@
 #include "qda_fastrpc.h"
 #include "qda_gem.h"
 #include "qda_memory_dma.h"
+#include "qda_rpmsg.h"
 
 /*
  * The caller owns the returned reference and must drop it with
@@ -612,6 +613,107 @@ int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *
 	return 0;
 }
 
+/**
+ * qda_fastrpc_flush_pending() - Fail every invocation still in flight
+ * @qdev: Device whose invocations should be failed
+ *
+ * The DSP has gone away and will never answer, so stand in for the response
+ * handler: wake each waiter with an error so it tears its invocation down and
+ * releases the buffers it holds.
+ *
+ * An invocation is findable here from the moment it is allocated, which is
+ * before anything is sent, and the response handler may already have answered
+ * one whose waiter has not run yet. Neither of those holds the reference the
+ * send path takes, so the reference is only dropped by whichever of this and
+ * the response handler claims it, and only the claimer completes the waiter.
+ *
+ * Must run after drm_dev_unplug() has drained the response handler, so that
+ * nothing new can be sent while this walks the table.
+ */
+void qda_fastrpc_flush_pending(struct qda_dev *qdev)
+{
+	struct qda_fastrpc_invoke_ctx *ctx;
+	unsigned long idx;
+
+	/*
+	 * The walk restarts from the beginning each time, because the lock has
+	 * to be dropped to complete an invocation and release it: the final
+	 * put erases the entry, which takes the same lock. Claiming the send
+	 * reference marks an invocation as dealt with, so a restarted walk
+	 * skips everything already handled and the loop still terminates.
+	 */
+	do {
+		ctx = NULL;
+
+		scoped_guard(spinlock_irqsave, &qdev->ctx_xa.xa_lock) {
+			struct qda_fastrpc_invoke_ctx *entry;
+
+			xa_for_each(&qdev->ctx_xa, idx, entry) {
+				if (!entry->send_ref_held)
+					continue;
+
+				/*
+				 * Claim it here, under the same lock the lookup
+				 * ran under, so the invocation cannot be freed
+				 * between being found and being completed.
+				 */
+				entry->send_ref_held = false;
+				ctx = entry;
+				break;
+			}
+		}
+
+		if (!ctx)
+			break;
+
+		ctx->retval = -EPIPE;
+		complete(&ctx->work);
+		kref_put(&ctx->refcount, qda_fastrpc_context_free);
+	} while (true);
+}
+
+/**
+ * qda_fastrpc_invoke_common() - Shared tail of a FastRPC invocation
+ * @qdev: Device to invoke on
+ * @ctx: Invocation whose arguments are already prepared
+ *
+ * Packs the invocation into a message, sends it, waits for the DSP, and acts
+ * on the answer. Common to the accel UAPI and the legacy shim, once each has
+ * prepared ctx->args and ctx->gem_objs by its own means.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx)
+{
+	struct qda_msg msg = {};
+	int err;
+
+	err = qda_fastrpc_invoke_pack(ctx, &msg);
+	if (err)
+		return err;
+
+	err = qda_rpmsg_send_msg(qdev, &msg);
+	if (err)
+		return err;
+
+	err = qda_rpmsg_wait_for_rsp(ctx);
+	if (err)
+		return err;
+
+	/* Ensure the results written by the DSP are visible before reading */
+	dma_rmb();
+
+	err = ctx->retval;
+	if (err) {
+		drm_dbg_driver(&qdev->drm_dev, "DSP returned status %d\n", ctx->retval);
+		return err;
+	}
+
+	qda_fastrpc_cleanup_handlelist(ctx);
+
+	return 0;
+}
+
 /*
  * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
  * is also responsible for having imported every buffer to a GEM handle.
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index c82ab1cf89ff..3f612510f5be 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -230,5 +230,7 @@ void qda_session_msg_buf_pool_destroy(struct qda_session *session);
 int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 			     struct qda_session *session, void *argp);
 int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *msg);
+int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx);
+void qda_fastrpc_flush_pending(struct qda_dev *qdev);
 
 #endif /* __QDA_FASTRPC_H__ */
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 3f1415177ce2..e7993c3ae7c5 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -6,6 +6,7 @@
 #include <drm/drm_gem.h>
 #include <drm/qda_accel.h>
 #include "qda_drv.h"
+#include "qda_fastrpc.h"
 #include "qda_gem.h"
 #include "qda_ioctl.h"
 
@@ -80,3 +81,38 @@ int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_fil
 
 	return drm_gem_dumb_map_offset(file_priv, dev, args->handle, &args->offset);
 }
+
+static int qda_fastrpc_invoke(void *data, struct qda_session *session)
+{
+	struct qda_dev *qdev = session->qda_dev;
+	struct qda_fastrpc_invoke_ctx *ctx;
+	int err;
+
+	ctx = qda_fastrpc_context_alloc(qdev);
+	if (IS_ERR(ctx))
+		return PTR_ERR(ctx);
+
+	err = qda_fastrpc_prepare_args(ctx, session, data);
+	if (err)
+		goto out_put;
+
+	err = qda_fastrpc_invoke_common(qdev, ctx);
+
+out_put:
+	kref_put(&ctx->refcount, qda_fastrpc_context_free);
+
+	return err;
+}
+
+/**
+ * qda_ioctl_invoke() - Run a method on the DSP
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_invoke_args)
+ * @file_priv: DRM file private data
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	return qda_fastrpc_invoke(data, file_priv->driver_priv);
+}
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index d1cbbfb6d965..3bb9cfd98370 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -11,5 +11,6 @@
 int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index a99ca8fc28e7..7cf522b42afb 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -189,6 +189,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
 	 */
 	drm_dev_unplug(&qdev->drm_dev);
 	qdev->rpdev = NULL;
+	qda_fastrpc_flush_pending(qdev);
 	qda_cb_unpopulate(qdev);
 	qda_deinit_device(qdev);
 }
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 8149886cb56b..13a702a28afe 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -15,6 +15,7 @@ extern "C" {
 #define DRM_QDA_QUERY			0x00
 #define DRM_QDA_GEM_CREATE		0x01
 #define DRM_QDA_GEM_MMAP_OFFSET		0x02
+#define DRM_QDA_REMOTE_INVOKE		0x03
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -22,6 +23,8 @@ extern "C" {
 					 struct drm_qda_gem_create)
 #define DRM_IOCTL_QDA_GEM_MMAP_OFFSET	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_GEM_MMAP_OFFSET, \
 					 struct drm_qda_gem_mmap_offset)
+#define DRM_IOCTL_QDA_REMOTE_INVOKE	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_INVOKE, \
+					 struct drm_qda_invoke_args)
 
 /* Query type definitions for drm_qda_query */
 #define QDA_QUERY_DSP_NAME		1

-- 
2.34.1

