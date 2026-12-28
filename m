Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40E8606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T7liyMTD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLZYT4JS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47FFC10E9C8;
	Mon, 28 Dec 2026 05:40:10 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9338110E9C8
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:58 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3p6sY3068839
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iN56Crwmm6id9xJNWFAjLVTSGnnidUYtDD6hjne3D0k=; b=T7liyMTD8K/KzEIR
 IVL42dBWjTDqOo+HZFgIrZi+arBtDUnGai/cJf0Us3nKVdypRQ5WehE0X/R0BOLP
 wmFmiahC+yJmP9a4ev8/qSnXVoqVlB3Rxn73YZ6sHK8mXVf77jX6/ZLKrNXdEyFO
 OxwjdUTts3/yNWXdWGXjQOycFfU8j8xIcaMHiHuzB6EeUgPZ25Gc8XMschk+H8J+
 Nx63KVzU6q7D0bF3yCsJzwbD+Bj0Opou7MFlKkEntzCik0m1sjEukFuMcuf/e6Oz
 ltUD+vOEOE9DUbX35Yumrg1pKLYYiFWjrLEpxufhyrfn+PGsKmresShWV0PUpkML
 g3T9LA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6c4pn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:57 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3bb813188f1so4531903a91.3
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436397; x=1799041197;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iN56Crwmm6id9xJNWFAjLVTSGnnidUYtDD6hjne3D0k=;
 b=FLZYT4JSyaVZoNghFSPWz806qmeAHQOK7+merBkvtSX+jRRXFkmftdTEiu7z7kTJUx
 JmGJWKny71t19XfPt37NunLa1quJAkgU4d7cRmVanGemPPS2tnxiFXQTl5EUwfpRGwgw
 6kaFlUFfz9aES0hwjcAsTGI0gUWQYTHyAvNGCtryv+SrbBIUxWwgLZ2Qti0kbL+7UW1U
 GsIC6DZjTqhZO3n7KIDvO4ZrbyqHpM+N8Grvf6ndz9yM2lC1a/+d2ujypUBClQV/ToeR
 kDpo59/kkziifxy+33xx/RdLpKClqUam7HalCg7+4SaPgBB6POp4rDizLb69C19qi7cZ
 QADQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436397; x=1799041197;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iN56Crwmm6id9xJNWFAjLVTSGnnidUYtDD6hjne3D0k=;
 b=nZejk2AMHtW7MBBNoX4gL3yWTPHckGWEAtr6h74dG0AeZrqz1IkQxhkbYUKuE9xINd
 A/JpkWJcOinuMh6a/sCH+oFuo8XO8fVBfjslNgtd/Bnev5jSWIzKJGYgNKRG8SzEzcEa
 8Ydz+3agH5yicFeVpBBjXzQTW2t+gerWOKBdvkxWBepELUACbFQSGXfXzN/PegPEaKGF
 anb/rzV4YZi+S+Zfyjv51ZoQf+xIFhWGRBLT1mQQBgDOfqtx15/6c3Pvn2YG6CiUo8rD
 2sNeTQoff1WM8NQfo7O8GIamgHFi7ctBy5jCcGqpE7RUjKX0gbUdXLFV+6YCT/1oGOI8
 qKfw==
X-Forwarded-Encrypted: i=1;
 AL+hErF13U1w73V72viwpE21+kuARsoghs1RxdLolxbv57C/JnltI0e1zVEGbOrB3QbxEb8GuOdR17tSUCc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH6NE3awcB4P+pKgQEaQCEl25tU2APZhi8Xo0Nhx6Ycx8ltOub5
 qdsrFJYHVq3OpAA+65V5YVTPoBSToRpn8+PqowO165m8e+vylwG50weAqkcJHo53zYjNnU5/wdm
 qxWnU3jfTDp1psvvLGXFhP5Mn2tLvx9k0GDVEaiC4DKlHbupOC70XINrRF/dT8ukYvmxdBtg=
X-Gm-Gg: AZFdTZcL0IO4gR9Au5VxMP/dvE4ZS4a+zdlKNzLhRkCWzTNRqDh3tRoKecvA5iyL6OY
 xcYnAPR+20wiAQm4lp96NuXwIfAfPvXEO6rpzAkqER2p6/I6RnZPsmKzlsiRVDvupRs0po2lE6b
 g/aJo56OBBroy97dvWH6SiNS6dRpMqEIPCpHih0zc2cWtIX2WpY71DFLTxe9WEWSPiUo6tleAtK
 YeUA+xdNFI831BD97d8kSV4/QXQ7HVk8GU/1bpOxyjZwpP5aCPQ0CuBDUnBTjW4YB14yQZm85Wl
 D1V+ZMk6Np/9wo355cSSj9x/+nVNWKti1l5cSVZJWdSTUzD8pOMfvTKN8VoUmiOVu1gVJZbZfOv
 P4KyiylnCEjAXOR99B06yowhNGJ6a9rDi4QHO4oIhwrI/Rd7MNX9SreXev/OuG+oTg2j1C0Frt5
 fRNNuSla948knLKaw=
X-Received: by 2002:a17:90b:1809:b0:3bb:47bc:e88a with SMTP id
 98e67ed59e1d1-3bbbb6b6092mr14747342a91.52.1798436396233; 
 Sun, 27 Dec 2026 21:39:56 -0800 (PST)
X-Received: by 2002:a17:90b:1809:b0:3bb:47bc:e88a with SMTP id
 98e67ed59e1d1-3bbbb6b6092mr14747314a91.52.1798436395560; 
 Sun, 27 Dec 2026 21:39:55 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.39.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:39:55 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:57 +0530
Subject: [PATCH v5 26/26] accel/qda: Let the ADSP share a context bank
 between sessions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-26-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436113; l=13436;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=eWdo1D3tvx2atWO8noeBAsyZidxgqtaAgZcyrBZIjSU=;
 b=qEIivd9iBzaObdb5W8spGrN9og0AbWxNOBncYZgmZskDpby78tJC8V7Sbqq0C5DAniPKmETHo
 koiGlrYOs4qCpm6BRtaVoEa7WL7+0RfXQUQMubq+llB1G6XVLjj9qq7
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: mQLnViRI07RiuVrcX8cO4drnLVfWfWFG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX9M4jn9qeJNfy
 uVmWAv1ceQkIGofK+NVvOEUGvnbhAEr3vMm/fMChxTqxgGaB8i0DKlxoTGj6/oJ7rkpW5wH0mg2
 BStqn2zeNkyDvZlunRhUbLMJPGkyzw4=
X-Proofpoint-GUID: mQLnViRI07RiuVrcX8cO4drnLVfWfWFG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX7w+q8RrmJ7tw
 u8cphA6PFF9UKXAQuUT5Vq3jcQNIsi5xoqLuLiyedJ4FqYTZFI9PTiklvYzYIQLPYLWxxFFh6pT
 AIGN/qp2k+mtnzxccoaOtz3HnFzj1vJQPntyNOTJ2G9w4/i9fYcY3ztOVl26GqJ1gyzv4/cVZxc
 r2yMXs1uOw6z21DaikBI5rgrVrX7/d4SP2zrTixAfA0a6jwF7s9kxWQ2ZeXcZZIyM8E6ojK0u/l
 Gdmbj5ZuFsotbBg25Y1ENXvDdzm+DdWZZ5/hEw7dFWGpg6eW/coIMz785kGPwsjPDFzYeDnXVxh
 BTwjrvPCWQz45ErXZNl4aIUzdzTT4WfkQjB1+hD+kbNy3E00GRRQklDSVWJHKRcSroAdo6BuwVD
 CBKULqVsJVoUcpHfTbC3XRGXL11aGth0XcPCZA8zfkz6b+QS+xmWyRWptYce4FqPSAFT5Vvvizn
 dECwNa7GdgU+E92kt1g==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b31f62d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=BavCWqW9b-vOobYpsckA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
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

A session is given a context bank of its own, so that one session cannot
reach another's buffers through an address the DSP accepts. The ADSP
cannot keep that promise for everyone: it has only a handful of context
banks, and the FastRPC daemons hold a session each, so an application
that starts afterwards finds none left and fails.

The DSP does not require a session to have a bank to itself, so let one
bank serve several sessions rather than refuse them. Count the sessions
holding a bank instead of naming the single one that owns it, and let
the ADSP raise that limit on its last bank to five, which is the total
the "qcom,nsessions" property the legacy driver read from the devicetree
asked for. A bank that may be shared is only handed out once every
exclusive bank is held, so sessions are kept apart for as long as there
is a bank to keep them apart in.

Sessions sharing a bank share its SMMU address space, and the DSP sees
them under the same stream ID, so they are not isolated from each other.
That is the trade the ADSP has to make, and it is confined to it: every
other domain, and every other bank of the ADSP, stays exclusive to one
session. Documentation/accel/qda/qda.rst states both the guarantee and
this exception.

The limit is raised before the accel device is registered, while no
session can hold the bank, and the rule that a bank holding buffers but
no session is not handed out again is unchanged, so a buffer that
outlives its session still cannot land in the address space of the next
one.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_cb.c             |  34 +++++++++++
 drivers/accel/qda/qda_memory_manager.c | 101 +++++++++++++++++++++++++--------
 drivers/accel/qda/qda_memory_manager.h |  24 +++++---
 3 files changed, 126 insertions(+), 33 deletions(-)

diff --git a/drivers/accel/qda/qda_cb.c b/drivers/accel/qda/qda_cb.c
index 524e0bb5b294..4898c131ab90 100644
--- a/drivers/accel/qda/qda_cb.c
+++ b/drivers/accel/qda/qda_cb.c
@@ -11,6 +11,14 @@
 #include "qda_memory_manager.h"
 #include "qda_soc.h"
 
+/*
+ * Sessions the shared ADSP context bank may serve at once. This is the value
+ * the "qcom,nsessions" devicetree property carried for the legacy driver,
+ * which is now deprecated because the count is a property of the DSP rather
+ * than of the board.
+ */
+#define QDA_ADSP_SHARED_CB_SESSIONS	5
+
 static int qda_cb_setup_device(struct qda_dev *qdev, struct device *cb_dev, u32 sid)
 {
 	struct qda_iommu_device *iommu_dev;
@@ -129,6 +137,30 @@ static int qda_create_cb_device(struct qda_dev *qdev, struct device_node *cb_nod
 	return ret;
 }
 
+/*
+ * The ADSP has too few context banks to give every process one, and the
+ * FastRPC daemons hold a session each, so an application that starts
+ * afterwards would find none left. Let its last bank serve several sessions
+ * instead of refusing them; every other bank, and every other DSP, stays
+ * exclusive to one session. Runs before the accel device is registered, so
+ * no session can be holding the bank yet.
+ */
+static void qda_cb_share_adsp_sessions(struct qda_dev *qdev)
+{
+	struct qda_iommu_device *iommu_dev;
+	struct qda_cb_dev *entry;
+
+	if (qdev->domain != QDA_DOMAIN_ADSP || list_empty(&qdev->cb_devs))
+		return;
+
+	entry = list_last_entry(&qdev->cb_devs, struct qda_cb_dev, node);
+	iommu_dev = dev_get_drvdata(&entry->pdev->dev);
+	if (!iommu_dev)
+		return;
+
+	qda_memory_manager_set_max_sessions(iommu_dev, QDA_ADSP_SHARED_CB_SESSIONS);
+}
+
 int qda_cb_populate(struct qda_dev *qdev, struct device_node *parent_node)
 {
 	struct device_node *child;
@@ -156,6 +188,8 @@ int qda_cb_populate(struct qda_dev *qdev, struct device_node *parent_node)
 				 child, ret);
 	}
 
+	qda_cb_share_adsp_sessions(qdev);
+
 	return 0;
 }
 
diff --git a/drivers/accel/qda/qda_memory_manager.c b/drivers/accel/qda/qda_memory_manager.c
index c9314bba6507..efacb56308f6 100644
--- a/drivers/accel/qda/qda_memory_manager.c
+++ b/drivers/accel/qda/qda_memory_manager.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 
+#include <linux/minmax.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <drm/drm_print.h>
@@ -53,34 +54,63 @@ void qda_iommu_device_put_buffer(struct qda_iommu_device *iommu_dev)
 	kref_put(&iommu_dev->ref, iommu_device_free);
 }
 
-static struct qda_iommu_device *assign_available_device(struct qda_memory_manager *mem_mgr,
-							struct qda_session *session)
+/*
+ * A bank that no session holds but whose buffers have not gone is not
+ * reusable: its address space still describes those buffers, so handing it to
+ * another session would place them in that session's address space. A bank
+ * that may serve several sessions is handed out again while it is already
+ * held, which is the whole point of the extra sessions, but it too is only
+ * taken from scratch once it is empty.
+ */
+static bool iommu_device_take(struct qda_iommu_device *iommu_dev)
+{
+	guard(spinlock_irqsave)(&iommu_dev->lock);
+
+	if (iommu_dev->session_count >= iommu_dev->max_sessions)
+		return false;
+
+	if (!iommu_dev->session_count && iommu_dev->buffer_count)
+		return false;
+
+	iommu_dev->session_count++;
+
+	return true;
+}
+
+/* Take the first bank that is shareable or not, as @shared asks for */
+static struct qda_iommu_device *take_device(struct qda_memory_manager *mem_mgr, bool shared)
 {
-	struct qda_iommu_device *selected_dev = NULL;
 	int i;
 
 	for (i = 0; i < mem_mgr->max_devices; i++) {
 		struct qda_iommu_device *iommu_dev = mem_mgr->devices[i];
 
-		if (!iommu_dev)
+		if (!iommu_dev || (iommu_dev->max_sessions > 1) != shared)
 			continue;
 
-		guard(spinlock_irqsave)(&iommu_dev->lock);
-		/*
-		 * A bank whose session has gone but whose buffers have not is
-		 * not reusable: its address space still describes those
-		 * buffers, so handing it to another session would place them
-		 * in that session's address space.
-		 */
-		if (!iommu_dev->assigned_session && !iommu_dev->buffer_count) {
-			iommu_dev->assigned_session = session;
-			selected_dev = iommu_dev;
-			kref_get(&selected_dev->ref);
-			break;
+		if (iommu_device_take(iommu_dev)) {
+			kref_get(&iommu_dev->ref);
+			return iommu_dev;
 		}
 	}
 
-	return selected_dev;
+	return NULL;
+}
+
+static struct qda_iommu_device *assign_available_device(struct qda_memory_manager *mem_mgr)
+{
+	struct qda_iommu_device *selected_dev;
+
+	/*
+	 * Exclusive banks first: a bank that may be shared is only handed out
+	 * once every other one is held, so sessions are kept apart for as long
+	 * as there is a bank to keep them apart in.
+	 */
+	selected_dev = take_device(mem_mgr, false);
+	if (selected_dev)
+		return selected_dev;
+
+	return take_device(mem_mgr, true);
 }
 
 /**
@@ -88,9 +118,10 @@ static struct qda_iommu_device *assign_available_device(struct qda_memory_manage
  * @mem_mgr: Memory manager of the device
  * @session: Session to assign a context bank to
  *
- * Assigns a free context bank to @session, which then owns it exclusively
- * until the session is released. Does nothing if the session already has
- * one.
+ * Assigns a context bank to @session, which holds it until the session is
+ * released. A bank is exclusive to one session unless it has been allowed to
+ * serve several, and such a bank is only handed out once every exclusive one
+ * is held. Does nothing if the session already has a bank.
  *
  * On success the session owns a reference on the context bank and must
  * release it with qda_memory_manager_release_device().
@@ -107,7 +138,7 @@ int qda_memory_manager_assign_device(struct qda_memory_manager *mem_mgr,
 	if (session->assigned_iommu_dev)
 		return 0;
 
-	selected_dev = assign_available_device(mem_mgr, session);
+	selected_dev = assign_available_device(mem_mgr);
 	if (!selected_dev) {
 		drm_dbg_driver(&session->qda_dev->drm_dev, "No context bank available\n");
 		return -EBUSY;
@@ -122,13 +153,13 @@ int qda_memory_manager_assign_device(struct qda_memory_manager *mem_mgr,
  * qda_memory_manager_release_device() - Release a session's context bank
  * @iommu_dev: Device previously obtained from qda_memory_manager_assign_device()
  *
- * Drops the session's reference and frees the context bank up for the next
- * session.
+ * Drops the session's reference and frees a place on the context bank up for
+ * the next session.
  */
 void qda_memory_manager_release_device(struct qda_iommu_device *iommu_dev)
 {
 	scoped_guard(spinlock_irqsave, &iommu_dev->lock)
-		iommu_dev->assigned_session = NULL;
+		iommu_dev->session_count--;
 
 	kref_put(&iommu_dev->ref, iommu_device_free);
 }
@@ -182,7 +213,8 @@ int qda_memory_manager_register_device(struct qda_memory_manager *mem_mgr,
 
 	spin_lock_init(&iommu_dev->lock);
 	kref_init(&iommu_dev->ref);
-	iommu_dev->assigned_session = NULL;
+	iommu_dev->session_count = 0;
+	iommu_dev->max_sessions = 1;
 
 	guard(mutex)(&mem_mgr->assignment_lock);
 	for (i = 0; i < mem_mgr->max_devices; i++) {
@@ -220,6 +252,25 @@ void qda_memory_manager_unregister_device(struct qda_memory_manager *mem_mgr,
 	kref_put(&iommu_dev->ref, iommu_device_free);
 }
 
+/**
+ * qda_memory_manager_set_max_sessions() - Let a context bank serve several sessions
+ * @iommu_dev: Context bank to raise the limit of
+ * @max_sessions: Sessions the bank may serve at once
+ *
+ * Sessions sharing a context bank share its SMMU address space, so this gives
+ * up the isolation between them; see Documentation/accel/qda/qda.rst. It
+ * exists for DSPs with too few context banks to give every process one, where
+ * the alternative is to refuse the session outright. Call before the accel
+ * device is registered, while no session can hold the bank.
+ */
+void qda_memory_manager_set_max_sessions(struct qda_iommu_device *iommu_dev,
+					 unsigned int max_sessions)
+{
+	guard(spinlock_irqsave)(&iommu_dev->lock);
+
+	iommu_dev->max_sessions = max(max_sessions, 1U);
+}
+
 /**
  * qda_memory_manager_init() - Initialise the context bank registry
  * @mem_mgr: Memory manager to initialise
diff --git a/drivers/accel/qda/qda_memory_manager.h b/drivers/accel/qda/qda_memory_manager.h
index 1e5a8a26f68e..e9154fb4a758 100644
--- a/drivers/accel/qda/qda_memory_manager.h
+++ b/drivers/accel/qda/qda_memory_manager.h
@@ -20,9 +20,10 @@ struct qda_soc_data;
 /**
  * struct qda_iommu_device - A context bank available for memory allocation
  *
- * Wraps one compute context bank device. Each one is exclusively owned by at
- * most one session at a time, which is what keeps the buffers of one session
- * out of the address space of another.
+ * Wraps one compute context bank device. A context bank serves at most
+ * @max_sessions sessions at a time, which is one for all but the shared ADSP
+ * bank; that is what keeps the buffers of one session out of the address
+ * space of another.
  *
  * The object outlives its registration: a session keeps a reference through
  * @ref, so the context bank can be unregistered while a session still holds
@@ -46,18 +47,23 @@ struct qda_iommu_device {
 	 * have to reach the device through @qdev.
 	 */
 	const struct qda_soc_data *soc_data;
-	/** @assigned_session: Session owning this device, or NULL if free */
-	struct qda_session *assigned_session;
+	/** @session_count: Sessions currently holding this context bank */
+	unsigned int session_count;
+	/**
+	 * @max_sessions: Sessions this context bank may serve at once. One,
+	 * unless qda_memory_manager_set_max_sessions() has raised it.
+	 */
+	unsigned int max_sessions;
 	/**
 	 * @buffer_count: Buffers still allocated or imported from this
-	 * context bank. The bank only returns to the free pool once this
+	 * context bank. The bank only takes a first session again once this
 	 * drops to zero, so a buffer that outlives its session cannot be
 	 * placed in the address space of the next owner.
 	 */
 	unsigned int buffer_count;
 	/** @ref: Reference count controlling when the object is freed */
 	struct kref ref;
-	/** @lock: Protects @assigned_session and @buffer_count */
+	/** @lock: Protects @session_count, @max_sessions and @buffer_count */
 	spinlock_t lock;
 };
 
@@ -65,7 +71,7 @@ struct qda_iommu_device {
  * struct qda_memory_manager - Registry of the device's context banks
  *
  * Holds every context bank of one QDA device and hands them out to sessions,
- * one each.
+ * one each unless a bank has been allowed to serve several.
  */
 struct qda_memory_manager {
 	/** @devices: Array of registered context banks, sized to @max_devices */
@@ -83,6 +89,8 @@ int qda_memory_manager_register_device(struct qda_memory_manager *mem_mgr,
 				       struct qda_iommu_device *iommu_dev);
 void qda_memory_manager_unregister_device(struct qda_memory_manager *mem_mgr,
 					  struct qda_iommu_device *iommu_dev);
+void qda_memory_manager_set_max_sessions(struct qda_iommu_device *iommu_dev,
+					 unsigned int max_sessions);
 
 int qda_memory_manager_assign_device(struct qda_memory_manager *mem_mgr,
 				     struct qda_session *session);

-- 
2.34.1

