Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63917606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvMc1jTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZISIs8hK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C149810E985;
	Mon, 28 Dec 2026 05:39:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B027510E99E
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:07 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3pGw73069137
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ImZkGfw7eszXwrc+qHp9ZOMxK+wzqjjc7LBsGk0HAPM=; b=PvMc1jTb6RHl/uYR
 xZtCDWaMUP9QmAQ+jONUNfD+DPD7YKMeQeGtM3xXXFPZi01iacSjrotucdQqGppe
 BDT3v3lU/x6cbYi/4WoyEUuHqDxzaW2Dy1sIyEcKxzzfFmnE9/Nw/jS4ozL21OeB
 PYmsjAjViJXBvpnuW1Qa1AyGou895Gb/zivgWGJvWrIuedeuRaYJK6Wxl8eUhJrr
 VTgU6j/poYgL2nZzDty4fUyTOsdwGD2L3xkEitYO4UzEo+tzit/Z0Pn7aQzahoO6
 1Oh+gZp5hcQ17lS5UexBspPqtFl2xfnFN/A38NZGm1Z+lQpTdL1cjHeYlQgHYY/V
 oepAuA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6c4jf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:06 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e273be9b1aso4505912b3a.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436345; x=1799041145;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ImZkGfw7eszXwrc+qHp9ZOMxK+wzqjjc7LBsGk0HAPM=;
 b=ZISIs8hKCs4+0uzx27ka8WTO+bfkINQaIN0wAlXsMTt6TbtByMntaB7iyCd2E3Imbl
 kWIXAr6gZ+kcSk6I5omUbZ2iOWy8DFfQReg8X9uGIypffpHS885Nlf2ZIvkpLQFj8cWk
 45h9fU5Lk8I1iKA2GrI2tspOeWTpCVT+ihtZlbjjiFzPPD/LzvSoHuI5mEAhLgWhJPSd
 yYv4B8+xAFL5wUDetC6jqh2krdEZwwJG6Jbgu/yMUEyG/e7bRFdxiWRqiKK53y5PbYpk
 ghM0sZ0NWemnbNUJKuRxFQ/CO2S/FNNUtMMHCTqguRI26r+fEc3BWMCPHZVciFmDR1M3
 J2gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436345; x=1799041145;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ImZkGfw7eszXwrc+qHp9ZOMxK+wzqjjc7LBsGk0HAPM=;
 b=E3elrVTvXafwooBiyJXWer2ImBh1MYNZv3VUaMsYqhWpvovmfKg0kNM8zIk1n8v0i2
 GWH8+G3bs3ySryqAJAlsHoEjhHy3+vkxXPTtLikYYoFzQ81GodOLhFmtsKEMFYV9N/l3
 AEiyGkhQs8UJQ6KOhx22I4GetsAkpO4HRjNT0jAg2AljxbfhFOoiQEr0KuembXixzUl8
 tXrh4rW5WTC8d92e7b8wVRfM2pzb6l2of0AvWGqkqeizGRwUYlm4mHzGmqFAq5wGRrqO
 fqwmlNBX6jiY6yvNZ2hRxU2TfZ14G0OGW6sb6d+oQZT71Ko/+0iVM7+AtzK+29gqS07x
 k8pg==
X-Forwarded-Encrypted: i=1;
 AL+hErFtBttUzBbCp6I2DICm54n5tvcjOdqUo4vBr8c1fYeX4gazn4dtzmOjWKJIfEaVqmbutUScjtvPBWw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHRq9da8V2rSbELOjrNpvQ+qRhoVxmg7DJw+8zsIy9eUH7WtY2r
 95CLMztH1+atO/Ym8zGMqO636OxdO0pk3YjiKTPJUANOYLVJr1uwnfJOEIUU5HDs0EgY0F+WfYH
 6cveDO8HjPVMT3Q6qcbo7R3FuhcKpgI19e/6gykzYihA3cbEyFgaPmzVSKdJhFxORol/qcHA=
X-Gm-Gg: AZFdTZequiG7WfRlersVk5wp2CeJ4Tqsf2vZr63E6a7oxM82WoQ2+GL5ipT98Quk1/q
 U8eGDXBhNRBMLCyfFP0i6gIvyXC4z1n/ZNaHjDAdLqDTu1z4+XQHm3jtRK/f9wfXAxjfqAIiG1t
 SlOsRGjpVZ/DElhbbheuZSQUl17LmK0eXIp1objw3rgNkQfy2n9wZM9Xr+aZ41PNz5lT4O86VXh
 iq3hkT0gaZIDYPFbH16XFzmUemIRGnd8QBnEBktvqpN/h9cp4yjoio7nzQCjvSbwtSJJf1JaqBA
 T5eeMAp5OelpBO+eYzhJ1fH+PeNvP7IQ7vTqAJbnurjeNHAHLeiNw4nu1NzRK5Neb786url7V6J
 jnPIlE7cTg7MUaWtUXeFikGDDRdqsea91hCfyI+3YO1rC1w58+jRxE+QnHROCgPcVV7NPmUbDBB
 JtqOLRYyMZjW7lHQ0=
X-Received: by 2002:a17:90b:4a90:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3bbbb8db03amr11592888a91.41.1798436344685; 
 Sun, 27 Dec 2026 21:39:04 -0800 (PST)
X-Received: by 2002:a17:90b:4a90:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3bbbb8db03amr11592863a91.41.1798436343617; 
 Sun, 27 Dec 2026 21:39:03 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:39:03 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:52 +0530
Subject: [PATCH v5 21/26] accel/qda: Add Audio protection domain attach and
 its remote heap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-21-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=15493;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=sATxfc0YTT5/fqXOcsC+j1vonsj0pKWzNgWfCpY3row=;
 b=p3nMWnYnQaBVB5UUuOS+0aifE8bOdn69C2q7Z/JcYo73IGL5YYaps0yN0VJWwl646WKtbBZwC
 5BwDgv59ZSZB6EYjtGTALkk6ZXQfb+fq4zUZyH6A9eCwKG4X554Rsno
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: S7MpV7u4AyuIl6UbQMmYZOdh9PF8Q-aD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX/rzVVe4Xcd8M
 OSuENPn8uPr57uPkdWsxZTuYiiHxdPGK59mGzr2SKPWvJ+la4CEnxIaH5zQ759zp3DfJKrczej/
 el2j6o62dy3K65FB8hqhCDg5lxUzJIo=
X-Proofpoint-GUID: S7MpV7u4AyuIl6UbQMmYZOdh9PF8Q-aD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX5Y6NsCpxa16V
 26gS5UlIGXEBKY17nHcolcgbsVoPW2PlRA4lEXCDdpP2MWvdic+/PNr+gTFuEoYu0EECvxEt2MQ
 /b8FNl+sxVPwmtktFBlxS5ku7jU5umu88ijkefoqjw/radrr4q61PIgH88b5Pg00KWzTVOf4fEF
 YyL3CCXYidSJHdjTASH+97eKYU7fxEZ5M0aoLAkrM9HLoYtVUbRYGTkZRKNRywIDwzIyFgquIQB
 BClQ+gSttt+NLm2jj/oz3hEC8di3Xhhh1w1mz0sjAwDo/v94c+vZgqIRY1EaZqNWkyNqjC+WMZc
 5DBtvNoOun9FSbpGc/vLAOx0xoYXksrYHyR7Swmk/1GcUatzzTykMXcoe1TVcBR3JDhMVL1qle5
 8e07FWeo8RcRtI6FtYLQ86CxvUVLmaiA3P3cJndyIGXNIurVfcic7MVerYmLWXIYruxPW0ZAOGt
 u/t4H9xMfaWcs894r/g==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b31f5fa cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hCFGQVwNc0uK5KlOGT8A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280021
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

Attaching to the Audio PD differs from Root and Sensors PD attach in two
ways: it names a static PD by a string rather than a fixed protection
domain value, and the DSP expects a region of memory reserved for it in
the device tree to be handed over the first time any session attaches
to it.

Parse the "qcom,vmids" property into a VM permission table and the
reserved-memory region into a physical range at probe time, and use
qcom_scm_assign_mem() to grant the DSP's VMs access to that range. Only
the first successful attach on a device sends the region to the DSP;
later attaches, including after a daemon restart, reuse it. The region
is handed back to HLOS when the rpmsg channel goes away.

The region is optional; without it an Audio PD attach fails.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/Kconfig       |  1 +
 drivers/accel/qda/qda_drv.c     |  2 +
 drivers/accel/qda/qda_drv.h     | 19 +++++++++
 drivers/accel/qda/qda_fastrpc.c | 54 +++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h | 27 +++++++++++++
 drivers/accel/qda/qda_ioctl.c   | 52 +++++++++++++++++++++++-
 drivers/accel/qda/qda_rpmsg.c   | 90 ++++++++++++++++++++++++++++++++++++++++-
 7 files changed, 243 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/qda/Kconfig b/drivers/accel/qda/Kconfig
index 640e690a1e03..a2e5ac8aefcd 100644
--- a/drivers/accel/qda/Kconfig
+++ b/drivers/accel/qda/Kconfig
@@ -9,6 +9,7 @@ config DRM_ACCEL_QDA
 	depends on ARCH_QCOM || COMPILE_TEST
 	depends on RPMSG
 	select AUXILIARY_BUS
+	select QCOM_SCM
 	help
 	  Enables the DRM-based accelerator driver for Qualcomm's Hexagon DSPs.
 	  This driver provides a standardized interface for offloading computational
diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index a26a63bcbf12..7d787db631b4 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -267,6 +267,7 @@ struct qda_dev *qda_alloc_device(struct device *dev)
 
 	INIT_LIST_HEAD(&qdev->cb_devs);
 	mutex_init(&qdev->import_lock);
+	mutex_init(&qdev->remote_heap_lock);
 	xa_init_flags(&qdev->ctx_xa, XA_FLAGS_ALLOC1);
 	qdev->ctx_next = 1;
 	atomic64_set(&qdev->ctx_seq, 0);
@@ -294,6 +295,7 @@ void qda_deinit_device(struct qda_dev *qdev)
 {
 	qda_memory_manager_exit(qdev->iommu_mgr);
 	xa_destroy(&qdev->ctx_xa);
+	mutex_destroy(&qdev->remote_heap_lock);
 	mutex_destroy(&qdev->import_lock);
 }
 
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 46e21780e098..fa4cf242b607 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -9,6 +9,7 @@
 #include <linux/atomic.h>
 #include <linux/auxiliary_bus.h>
 #include <linux/device.h>
+#include <linux/firmware/qcom/qcom_scm.h>
 #include <linux/kref.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
@@ -31,6 +32,9 @@
  */
 #define QDA_LEGACY_AUXDEV_NAME "fastrpc"
 
+/* Upper bound on the "qcom,vmids" DT property */
+#define QDA_MAX_VMIDS	16
+
 /**
  * enum qda_domain - DSP domain an rpmsg channel reaches
  * @QDA_DOMAIN_ADSP: Audio DSP
@@ -184,6 +188,21 @@ struct qda_dev {
 	 * to, or NULL if it could not be created
 	 */
 	struct auxiliary_device *legacy_auxdev;
+	/** @vmperms: VMs the remote heap is shared with, from qcom,vmids */
+	struct qcom_scm_vmperm vmperms[QDA_MAX_VMIDS];
+	/** @vmcount: Number of valid entries in @vmperms */
+	int vmcount;
+	/** @remote_heap_addr: Physical base of the reserved region, or 0 */
+	phys_addr_t remote_heap_addr;
+	/** @remote_heap_size: Size of the reserved region, or 0 */
+	u64 remote_heap_size;
+	/**
+	 * @remote_heap_lock: Held across an Audio PD attach, so the heap is
+	 * handed to the DSP by exactly one of them. Protects @audio_init_mem.
+	 */
+	struct mutex remote_heap_lock;
+	/** @audio_init_mem: True once the DSP has been given the remote heap */
+	bool audio_init_mem;
 };
 
 /**
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 239f2b978dfc..9067456f8fd5 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -1121,6 +1121,56 @@ static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *c
 	return err;
 }
 
+/*
+ * INIT_CREATE_STATIC packed layout:
+ *   [0] inbuf	sizeof(qda_fastrpc_create_static_inbuf)	IN
+ *   [1] name	namelen, including the NUL		IN
+ *   [2] heap	sizeof(qda_phy_page)			IN
+ *
+ * The heap descriptor is always present; its size is zero, and so pageslen,
+ * when the DSP already has the remote heap.
+ */
+static int qda_fastrpc_prepare_args_create_static(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct qda_static_pd_args *sargs = argp;
+	struct qda_fastrpc_create_static_inbuf *inbuf;
+	struct qda_gem_obj *kernel_gem;
+	u8 *gv;
+	int err;
+
+	const size_t off_inbuf = 0;
+	const size_t off_name = off_inbuf + sizeof(*inbuf);
+	const size_t off_heap = ALIGN(off_name + sargs->namelen, sizeof(u64));
+	const size_t total_size = off_heap + sizeof(struct qda_phy_page);
+
+	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_CREATE_STATIC, 3, 0);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 3);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, total_size);
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+	gv = kernel_gem->virt;
+
+	inbuf = (struct qda_fastrpc_create_static_inbuf *)(gv + off_inbuf);
+	inbuf->remote_session_id = ctx->session->remote_session_id;
+	inbuf->namelen = sargs->namelen;
+	inbuf->pageslen = sargs->heap.size ? 1 : 0;
+
+	memcpy(gv + off_name, sargs->name, sargs->namelen);
+	memcpy(gv + off_heap, &sargs->heap, sizeof(sargs->heap));
+
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, gv + off_inbuf, sizeof(*inbuf));
+	assign_kernel_gem_arg(ctx, 1, kernel_gem, gv + off_name, sargs->namelen);
+	assign_kernel_gem_arg(ctx, 2, kernel_gem, gv + off_heap, sizeof(struct qda_phy_page));
+	drm_gem_object_put(&kernel_gem->base);
+
+	return 0;
+}
+
 /*
  * Find the buffer a mapping request names and describe it to the DSP. The
  * buffer is held by the context until the request is done, so that closing its
@@ -1440,6 +1490,10 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 		ctx->pd = QDA_USER_PD;
 		err = qda_fastrpc_prepare_args_init_create(ctx, argp);
 		break;
+	case QDA_FASTRPC_RMID_INIT_CREATE_STATIC:
+		ctx->pd = QDA_USER_PD;
+		err = qda_fastrpc_prepare_args_create_static(ctx, argp);
+		break;
 	case QDA_FASTRPC_RMID_INIT_MMAP:
 		err = qda_fastrpc_prepare_args_map(ctx, argp);
 		break;
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index d404d0b182a3..e633eedde64e 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -50,6 +50,7 @@ struct qda_session;
 #define QDA_FASTRPC_RMID_INIT_MUNMAP		5
 #define QDA_FASTRPC_RMID_INIT_CREATE		6
 #define QDA_FASTRPC_RMID_INIT_CREATE_ATTR	7
+#define QDA_FASTRPC_RMID_INIT_CREATE_STATIC	8
 #define QDA_FASTRPC_RMID_INIT_MEM_MAP		10
 #define QDA_FASTRPC_RMID_INIT_MEM_UNMAP		11
 #define QDA_FASTRPC_RMID_INVOKE_DYNAMIC		0xFFFFFFFFU
@@ -166,6 +167,20 @@ struct qda_fastrpc_create_process_inbuf {
 	u32 siglen;
 };
 
+/**
+ * struct qda_fastrpc_create_static_inbuf - Input buffer for attaching to a static PD
+ *
+ * Layout the DSP expects; do not reorder.
+ */
+struct qda_fastrpc_create_static_inbuf {
+	/** @remote_session_id: Session the attach belongs to */
+	int remote_session_id;
+	/** @namelen: Length of the static PD name including the NUL */
+	u32 namelen;
+	/** @pageslen: Number of remote heap descriptors that follow the name (0 or 1) */
+	u32 pageslen;
+};
+
 /**
  * struct qda_fastrpc_map_req_msg - Request to map a whole buffer
  *
@@ -414,6 +429,18 @@ struct qda_mem_map_args {
 	struct drm_gem_object *obj;
 };
 
+/**
+ * struct qda_static_pd_args - Kernel-side arguments for attaching to a static PD
+ */
+struct qda_static_pd_args {
+	/** @name: Kernel copy of the NUL-terminated PD name */
+	const char *name;
+	/** @namelen: Length of @name including the NUL */
+	u32 namelen;
+	/** @heap: Remote heap to hand the DSP, or zero size if it already has it */
+	struct qda_phy_page heap;
+};
+
 struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
 void qda_fastrpc_context_free(struct kref *ref);
 bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx);
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 84af8ae0e7be..ccb7dfc34aa6 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 #include <linux/capability.h>
+#include <linux/mutex.h>
 #include <linux/string.h>
 #include <drm/drm_device.h>
 #include <drm/drm_file.h>
@@ -136,7 +137,8 @@ static int qda_fastrpc_invoke_obj(u32 type, void *data, struct qda_session *sess
 		qda_session_set_init_mem(session, ctx->init_mem_gem_obj);
 		if (!err)
 			WRITE_ONCE(session->pd, QDA_USER_PD);
-	} else if (!err && type == QDA_FASTRPC_RMID_INIT_ATTACH) {
+	} else if (!err && (type == QDA_FASTRPC_RMID_INIT_ATTACH ||
+			    type == QDA_FASTRPC_RMID_INIT_CREATE_STATIC)) {
 		/*
 		 * The session only moves to the attached domain once the DSP
 		 * has accepted it; a failed attach leaves it where it was.
@@ -244,6 +246,52 @@ bool qda_session_needs_release(struct qda_session *session)
 	return READ_ONCE(session->init_mem_gem_obj) || smp_load_acquire(&session->attached);
 }
 
+/*
+ * Attach to a static PD named by @args->name. The DSP expects the remote heap
+ * with the first attach after it booted and never again, so the heap is sent
+ * only until one attach has succeeded; the lock keeps two concurrent first
+ * attaches from both sending it.
+ */
+static int qda_attach_static_pd(struct qda_session *session,
+				const struct drm_qda_remote_attach *args)
+{
+	struct qda_dev *qdev = session->qda_dev;
+	struct qda_static_pd_args sargs = {
+		.name = (const char *)args->name,
+		.namelen = args->namelen,
+	};
+	int err;
+
+	/* @namelen counts the NUL, which must be the only one in the name */
+	if (!args->namelen || args->namelen > sizeof(args->name))
+		return -EINVAL;
+	if (strnlen(sargs.name, args->namelen) != args->namelen - 1)
+		return -EINVAL;
+	if (!mem_is_zero(args->name + args->namelen, sizeof(args->name) - args->namelen))
+		return -EINVAL;
+
+	/* A session reaches one domain, so it may neither own a process nor attach twice */
+	if (qda_session_needs_release(session))
+		return -EBUSY;
+
+	/* A DSP with no reserved region has no heap to give the domain */
+	if (!qdev->remote_heap_size)
+		return -ENODEV;
+
+	guard(mutex)(&qdev->remote_heap_lock);
+
+	if (!qdev->audio_init_mem) {
+		sargs.heap.addr = qdev->remote_heap_addr;
+		sargs.heap.size = qdev->remote_heap_size;
+	}
+
+	err = qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE_STATIC, &sargs, session);
+	if (!err)
+		qdev->audio_init_mem = true;
+
+	return err;
+}
+
 /**
  * qda_ioctl_attach() - Attach to a DSP-resident protection domain
  * @dev: DRM device structure
@@ -271,6 +319,8 @@ int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_p
 	case QDA_ATTACH_SENSORS_PD:
 		pd = QDA_SENSORS_PD;
 		break;
+	case QDA_ATTACH_AUDIO_PD:
+		return qda_attach_static_pd(session, args);
 	default:
 		return -EINVAL;
 	}
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index 17ff981bc229..326013899f03 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -6,7 +6,9 @@
 #include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_reserved_mem.h>
 #include <linux/rpmsg.h>
+#include <linux/string.h>
 #include <linux/wait.h>
 #include <drm/drm_print.h>
 
@@ -193,6 +195,81 @@ static int qda_rpmsg_cb(struct rpmsg_device *rpdev, void *data, int len,
 	return ret;
 }
 
+static int qda_init_vmperms(struct qda_dev *qdev)
+{
+	u32 vmids[QDA_MAX_VMIDS];
+	int vmcount, i;
+
+	vmcount = of_property_read_variable_u32_array(qdev->dev->of_node, "qcom,vmids",
+						      vmids, 0, QDA_MAX_VMIDS);
+	if (vmcount == -EINVAL || vmcount == -ENODATA)
+		return 0;
+	if (vmcount < 0)
+		return vmcount;
+
+	if (!qcom_scm_is_available())
+		return -EPROBE_DEFER;
+
+	for (i = 0; i < vmcount; i++) {
+		qdev->vmperms[i].vmid = vmids[i];
+		qdev->vmperms[i].perm = QCOM_SCM_PERM_RWX;
+	}
+	qdev->vmcount = vmcount;
+
+	return 0;
+}
+
+/*
+ * A DSP that has a region reserved for it in the devicetree gets it handed
+ * over on the first static PD attach. Whether a DSP has one is a property of
+ * the devicetree node, not of the domain's name: a node with no
+ * reserved-memory simply has no remote heap, and an attach that needs one is
+ * refused. The region is recorded only once it has been assigned, so teardown
+ * hands back exactly what was handed over.
+ */
+static int qda_init_remote_heap(struct qda_dev *qdev)
+{
+	u64 src_perms = BIT(QCOM_SCM_VMID_HLOS);
+	struct resource res;
+	int ret;
+
+	if (of_reserved_mem_region_to_resource(qdev->dev->of_node, 0, &res))
+		return 0;
+
+	if (qdev->vmcount) {
+		ret = qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
+					  qdev->vmperms, qdev->vmcount);
+		if (ret)
+			return ret;
+	}
+
+	qdev->remote_heap_addr = res.start;
+	qdev->remote_heap_size = resource_size(&res);
+
+	return 0;
+}
+
+static void qda_deinit_remote_heap(struct qda_dev *qdev)
+{
+	struct qcom_scm_vmperm dst_perms = {
+		.vmid = QCOM_SCM_VMID_HLOS,
+		.perm = QCOM_SCM_PERM_RWX,
+	};
+	u64 src_perms = 0;
+	int ret, i;
+
+	if (!qdev->remote_heap_size || !qdev->vmcount)
+		return;
+
+	for (i = 0; i < qdev->vmcount; i++)
+		src_perms |= BIT(qdev->vmperms[i].vmid);
+
+	ret = qcom_scm_assign_mem(qdev->remote_heap_addr, qdev->remote_heap_size,
+				  &src_perms, &dst_perms, 1);
+	if (ret)
+		dev_err(qdev->dev, "Failed to assign remote heap back to HLOS: %d\n", ret);
+}
+
 static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
 {
 	struct qda_dev *qdev = dev_get_drvdata(&rpdev->dev);
@@ -210,6 +287,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
 	qda_fastrpc_flush_pending(qdev);
 	qda_cb_unpopulate(qdev);
 	qda_deinit_device(qdev);
+	qda_deinit_remote_heap(qdev);
 }
 
 static int qda_count_cb_nodes(struct device_node *parent_node)
@@ -249,10 +327,18 @@ static int qda_rpmsg_probe(struct rpmsg_device *rpdev)
 		return ret;
 	}
 
-	ret = qda_init_device(qdev, qda_count_cb_nodes(rpdev->dev.of_node));
+	ret = qda_init_vmperms(qdev);
+	if (ret)
+		return ret;
+
+	ret = qda_init_remote_heap(qdev);
 	if (ret)
 		return ret;
 
+	ret = qda_init_device(qdev, qda_count_cb_nodes(rpdev->dev.of_node));
+	if (ret)
+		goto err_deinit_remote_heap;
+
 	ret = qda_cb_populate(qdev, rpdev->dev.of_node);
 	if (ret)
 		goto err_deinit;
@@ -267,6 +353,8 @@ static int qda_rpmsg_probe(struct rpmsg_device *rpdev)
 	qda_cb_unpopulate(qdev);
 err_deinit:
 	qda_deinit_device(qdev);
+err_deinit_remote_heap:
+	qda_deinit_remote_heap(qdev);
 	return ret;
 }
 

-- 
2.34.1

