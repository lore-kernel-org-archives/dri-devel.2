Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03150606A68A
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aue2a5WN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LmInOO2U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54BC010E718;
	Mon, 28 Dec 2026 05:36:39 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1549910E6B8
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:36:28 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3pGx0042239
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:36:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 uiMeeh9wytY+V2hKKWiqO1cTb66VKzeofKRXaJAo27E=; b=aue2a5WN6XCjIp5O
 qxh+Af6rxnwiegwCi4acvrwO70S3kvQgHY3SSjxsb7wZ/vU76gNsI7Ego2puJA/e
 WrZcHXyC/dLBvMOXtlbucCoODMaFjCwuUPkUyCCL1cW/9Vu1xoaejTp5dLKkZl+z
 IIfRvnOnvPLTt55EBY6kOZutxLohdRZw42m+Xq1EJr23ulsU30yZ5lxA0hwbIE6B
 FOQUtP3JUD7E+xH+69swkx5F9HerTK3wsmg+ocv8qgu9oNMVZ5+8tIG3q1yGZdjX
 b1RS7fOQiJ4TUCSVnB45VBfTFwpZ7CoDlbVtuwJZEpIxWgwMQDZ0ZC3Jr7RJwNOx
 7n7O4g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjuwj3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:36:27 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3bc6cd56a05so1296613a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436187; x=1799040987;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uiMeeh9wytY+V2hKKWiqO1cTb66VKzeofKRXaJAo27E=;
 b=LmInOO2UWBjdA4JnliOnartEUuUoyu4PR/5X+eht+K1i72RJ/TIkyZ2txJeP8nx15o
 W3rzQC+OwTy9gHzEOqp5Xs2AJC/TDCATYlmdfQlHwyj1T3FUsRMxxzIQck3WjgZsHcaD
 U9In1weMQuzcViaBlktN5xjsYVkYOyA5MCWTMb6urtKpnzS/4mCk7gSyZ/RVwTTADk8E
 JAjWRwdrpddL8AoPwBVhhP7IiCcNj9xHeKS7zzyLsAUQpGcP3LgEszWquSoUZx7XCMzG
 lU0tHxsutiZICHK3k/zraac3BAUHEn2KzWnpf/DaRylU6mEh28rpJW9awdfUejH39cE3
 YKmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436187; x=1799040987;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uiMeeh9wytY+V2hKKWiqO1cTb66VKzeofKRXaJAo27E=;
 b=piGl4BSR1cVXz1HtbVG/auSkyhllJ3lnhrtDC/mEI02tGYYdny7YgTNgqWMbf4/aOy
 zLf/AMhA4wCbl98tF9WepFfi0TD4pxgHNWBCC6CKXmPjEWeFCuIrMy1ri6z4N5Z2iLdZ
 GhxSFOI4UoOKO0HC00PBOe1F6cZVuRNzOQvomt0DqFeqpdghkLFcFechN8cRXf/BPDfJ
 TX3yWOAAITEaKV3KaoKkcfm6V1o0TweRkP0OV3DWF1xYSJf1GCAStNE1mdGeCOBdFFLR
 C1FqfUQBX+T6FXW3Gr6RxtXKBki/JMyubgpDq4so7Nm7ZTlhg/IZjcjqPGCVHviNm6Cu
 nJCw==
X-Forwarded-Encrypted: i=1;
 AL+hErFVKGmtG6//8ees/Dn6mzpeFJeksK6sv/dfX3FTSflCiMBYYs3k2squkbxhtLQX+Ks4l4WMEFC3xZY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFK/RDLqxfc6OQuw4kjMoF7JdvREGG6b/7LjaHW3nx7R19/v0le
 cF2vBkSsf9MfMppk6pU6kIOfnHRZWt+8JPz4zi+gQojSu9F13huKw5pDRtPSUC5Q6B14/jw6dCX
 QiDBkR0izQT38j/sGAPfT/xUF0IGw7cUGMI1GhyyxTiiBMOFa/nmOYfMaNw0TW6Qzh7bFEDA=
X-Gm-Gg: AZFdTZc5zhvuGN/4RtNolQJLmYG5C7TtQ+OxPhS0qUQ2x3bw1QXDOJmyLE0h3hIy6c/
 LezxlcR4g/Q1skLHqHFqzNFrL8E3rdAyGj7G0PENO4WgoiTARrsPsn7MNWgcq9zVrOAUMQDAV8W
 3Cr6wficT9rwI6x3lCqcipDGAGktGLBiq7yEYRDSG8E2Jyvzd7ZsDzwbqc2mHxvgwAPocUhzcZO
 fwKS3/lrcP2XdjJAlz3231mSTnDo0+Chd/y1mLr/Hyz9Qys0eCUkOKxPL47TaEwjp/jM+i8Ub6U
 9jJq18Dsvdv5JLw4dYD6ZOkZjoVfJnVb3qWMIn6R0KdBQNH/dBEodRN46pyxaWeanQUVcYmA3M8
 4qL+/oKjiqk0iqZcFt2lmSOvA9QnUvuh//+bKN+1zpSg04Ftas5nlc+uVcC98ey80XQZKqPIdDB
 FxoGlpZSrMQDe8uIo=
X-Received: by 2002:a17:90b:4f44:b0:3b9:5a39:fd2b with SMTP id
 98e67ed59e1d1-3bbbaeb7d3bmr16331298a91.9.1798436186254; 
 Sun, 27 Dec 2026 21:36:26 -0800 (PST)
X-Received: by 2002:a17:90b:4f44:b0:3b9:5a39:fd2b with SMTP id
 98e67ed59e1d1-3bbbaeb7d3bmr16331275a91.9.1798436185597; 
 Sun, 27 Dec 2026 21:36:25 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.36.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:36:25 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:37 +0530
Subject: [PATCH v5 06/26] accel/qda: Add buffer allocation for the DSP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-6-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=29420;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=23ylOJgjOi+mXeIAcPw4i6CcY3rAaVxdz96ZwleB+1Q=;
 b=PUmk9FGbqgM2BLU1hQsM9UzbBOFmTqWOfuwM23BhuzG6vPvssnnvrJWDie+7aZGQuShuMTm36
 sYh9upfVPjXDy7UsrUg0cI4kAQYk8xDmza3g0kDfLMAWlzbHv7N/HuO
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX1fNrD4A/oNKQ
 FCpR73Q3eYNWfFpIkfLV2Gjxzi9/R7kxCU0LgVaMba11auA8NrzUOCdWGAYUGxXzM3V40iHtFyR
 4kCnugrkIERRHrZIG9tTb1TYOSfo/YU=
X-Proofpoint-ORIG-GUID: PivbvxIUemH1ozFSsrvUlYwZJo5jbyax
X-Proofpoint-GUID: PivbvxIUemH1ozFSsrvUlYwZJo5jbyax
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b31f55b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=euQIq59wgnV4BVrYGvAA:9 a=n0gj8UI9KvVfkaML:21
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX75sKiBVM8ebH
 wkxpG5Uw26hk0rCOenM2Wm2+y3+VJRgMgmVKl2AK5nX3dkxG+8MLJxCXBpHf55I6QP610MlActM
 v1G3z/OHFKgl6k4uTTKvSSfs+xAfdK66vbmCp9iygTrsLC7YPIJ4iGz8yQKqUdHQQw9xSs8OMxy
 V85tUgEhFceMW65EsyfLPI3BBYbX9ClTztk6Y+EBvFhyy6xXkbLjxJ6Q54QzCnxsP767EQVN/0I
 zJwXwR0ZOYUfgVCknCjKDjitb3fsE1OJ8d/RBoNiMlatv00wgGbTCq7YKaCdCAWZSs6sdrpEIrb
 q0pUzTl/oANHmyolwSntKyyhyRcmwIFbW2geFzBvCLWnOWBhhhPUsLB/KiXtFTwzIUhy2pCeaQ1
 VjcJO/j805XXPJpCp1ldXxu20GWLu+XmxiXeRzkuealq+bQuLNnTxDAM+eI2I8ignTnys0nB2ql
 QOlfHh72eM/oTGphckw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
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

Offloading work to the DSP means handing it buffers, and the DSP can
only reach memory mapped into one of its context banks. Allocate those
buffers as GEM objects so that user space gets the usual handle-based
lifetime and the usual mmap path, and so that buffers can later be
shared with other drivers through PRIME.

Buffers are allocated with dma_alloc_coherent() from the context bank
the session owns, which is assigned on the session's first allocation.
Coherent memory avoids explicit cache maintenance on every invocation,
at the cost of uncached CPU access.

The DSP does not take a context bank identifier alongside an address.
It derives the context bank from the upper bits of the address itself,
so the stream ID of the bank is folded into every address handed to it,
at a bit position that differs between SoCs. The DMA API must never see
those bits, so they are stripped again before each free and mmap. This
is also why the context bank devices are given a DMA mask covering only
the lower bits: the allocator must not hand back an address that would
overlap the stream ID field.

Add DRM_IOCTL_QDA_GEM_CREATE to allocate a buffer and
DRM_IOCTL_QDA_GEM_MMAP_OFFSET to find the offset to mmap() it at.
Nothing passes these buffers to the DSP yet; that comes with the
invocation path.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/Makefile             |   2 +
 drivers/accel/qda/qda_cb.c             |  24 ++++-
 drivers/accel/qda/qda_drv.c            |   4 +-
 drivers/accel/qda/qda_gem.c            | 154 +++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_gem.h            |  52 +++++++++++
 drivers/accel/qda/qda_ioctl.c          |  45 ++++++++++
 drivers/accel/qda/qda_ioctl.h          |   2 +
 drivers/accel/qda/qda_memory_dma.c     |  96 ++++++++++++++++++++
 drivers/accel/qda/qda_memory_dma.h     |  22 +++++
 drivers/accel/qda/qda_memory_manager.c |  86 +++++++++++++++++-
 drivers/accel/qda/qda_memory_manager.h |  34 +++++++-
 drivers/accel/qda/qda_soc.c            |   2 +
 drivers/accel/qda/qda_soc.h            |  28 ++++++
 include/uapi/drm/qda_accel.h           |  38 +++++++-
 14 files changed, 580 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/qda/Makefile b/drivers/accel/qda/Makefile
index 402e7dbebbf0..2d3bcc3050eb 100644
--- a/drivers/accel/qda/Makefile
+++ b/drivers/accel/qda/Makefile
@@ -8,7 +8,9 @@ obj-$(CONFIG_DRM_ACCEL_QDA)	:= qda.o
 qda-y := \
 	qda_cb.o \
 	qda_drv.o \
+	qda_gem.o \
 	qda_ioctl.o \
+	qda_memory_dma.o \
 	qda_memory_manager.o \
 	qda_rpmsg.o \
 	qda_soc.o
diff --git a/drivers/accel/qda/qda_cb.c b/drivers/accel/qda/qda_cb.c
index ec1e891cbda8..524e0bb5b294 100644
--- a/drivers/accel/qda/qda_cb.c
+++ b/drivers/accel/qda/qda_cb.c
@@ -11,7 +11,7 @@
 #include "qda_memory_manager.h"
 #include "qda_soc.h"
 
-static int qda_cb_setup_device(struct qda_dev *qdev, struct device *cb_dev)
+static int qda_cb_setup_device(struct qda_dev *qdev, struct device *cb_dev, u32 sid)
 {
 	struct qda_iommu_device *iommu_dev;
 	int ret;
@@ -20,12 +20,21 @@ static int qda_cb_setup_device(struct qda_dev *qdev, struct device *cb_dev)
 	if (!iommu_dev)
 		return -ENOMEM;
 
-	iommu_dev->dev = cb_dev;
+	/*
+	 * The context bank platform device is destroyed when the rpmsg channel
+	 * goes away, but buffers allocated from it can be freed later still,
+	 * for example when a DMA-BUF fd is closed after the device node. Hold
+	 * a reference so the device outlives every buffer that names it.
+	 */
+	iommu_dev->dev = get_device(cb_dev);
 	iommu_dev->qdev = qdev;
+	iommu_dev->soc_data = qdev->soc_data;
+	iommu_dev->sid = sid;
 
 	ret = qda_memory_manager_register_device(qdev->iommu_mgr, iommu_dev);
 	if (ret) {
 		drm_err(&qdev->drm_dev, "Failed to register context bank: %d\n", ret);
+		put_device(iommu_dev->dev);
 		kfree(iommu_dev);
 		return ret;
 	}
@@ -51,8 +60,17 @@ static int qda_create_cb_device(struct qda_dev *qdev, struct device_node *cb_nod
 	struct qda_cb_dev *entry;
 	struct platform_device *pdev;
 	u32 dma_bits;
+	u32 sid = 0;
 	int ret;
 
+	/*
+	 * The stream ID identifies the context bank to the DSP. A node without
+	 * one is accepted so that buffers can still be allocated from it, but
+	 * the DSP will then see every such bank as stream ID 0.
+	 */
+	if (of_property_read_u32(cb_node, "reg", &sid))
+		drm_info(&qdev->drm_dev, "No stream ID in %pOFn, using 0\n", cb_node);
+
 	pdev = of_platform_device_create(cb_node, NULL, qdev->dev);
 	if (!pdev) {
 		drm_err(&qdev->drm_dev, "Failed to create CB device for %pOFn\n", cb_node);
@@ -89,7 +107,7 @@ static int qda_create_cb_device(struct qda_dev *qdev, struct device_node *cb_nod
 		goto err_destroy;
 	}
 
-	ret = qda_cb_setup_device(qdev, &pdev->dev);
+	ret = qda_cb_setup_device(qdev, &pdev->dev, sid);
 	if (ret)
 		goto err_destroy;
 
diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index e722135238f3..37019ff38ecb 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -58,10 +58,12 @@ DEFINE_DRM_ACCEL_FOPS(qda_accel_fops);
 
 static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_QUERY, qda_ioctl_query, 0),
+	DRM_IOCTL_DEF_DRV(QDA_GEM_CREATE, qda_ioctl_gem_create, 0),
+	DRM_IOCTL_DEF_DRV(QDA_GEM_MMAP_OFFSET, qda_ioctl_gem_mmap_offset, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
-	.driver_features = DRIVER_COMPUTE_ACCEL,
+	.driver_features = DRIVER_GEM | DRIVER_COMPUTE_ACCEL,
 	.fops = &qda_accel_fops,
 	.open = qda_open,
 	.postclose = qda_postclose,
diff --git a/drivers/accel/qda/qda_gem.c b/drivers/accel/qda/qda_gem.c
new file mode 100644
index 000000000000..05c7ed29bfea
--- /dev/null
+++ b/drivers/accel/qda/qda_gem.c
@@ -0,0 +1,154 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/dma-mapping.h>
+#include <linux/slab.h>
+#include <drm/drm_gem.h>
+#include "qda_drv.h"
+#include "qda_gem.h"
+#include "qda_memory_dma.h"
+#include "qda_memory_manager.h"
+
+static void qda_gem_free_object(struct drm_gem_object *gem_obj)
+{
+	struct qda_gem_obj *qda_gem_obj = to_qda_gem_obj(gem_obj);
+
+	if (qda_gem_obj->virt)
+		qda_memory_manager_free(qda_gem_obj);
+
+	drm_gem_object_release(gem_obj);
+	kfree(qda_gem_obj);
+}
+
+static int qda_gem_mmap_obj(struct drm_gem_object *gem_obj, struct vm_area_struct *vma)
+{
+	struct qda_gem_obj *qda_gem_obj = to_qda_gem_obj(gem_obj);
+	int ret;
+
+	/* The fake offset only identifies the object, it does not index into it */
+	vma->vm_pgoff = 0;
+
+	ret = qda_dma_mmap(qda_gem_obj, vma);
+	if (ret)
+		return ret;
+
+	vm_flags_set(vma, VM_DONTEXPAND | VM_DONTDUMP);
+
+	return 0;
+}
+
+/*
+ * drm_gem_mmap_obj() takes a reference on the object for the mapping and
+ * leaves vm_ops to manage it: close drops it when the mapping goes away, and
+ * open takes another when the VMA is split or inherited across fork. Without
+ * these the reference taken on every mmap() is never released.
+ */
+static const struct vm_operations_struct qda_gem_vm_ops = {
+	.open = drm_gem_vm_open,
+	.close = drm_gem_vm_close,
+};
+
+/*
+ * Lets another context bank map this buffer when a session imports the
+ * dma-buf this object was exported as: see qda_gem_prime_import().
+ */
+static struct sg_table *qda_gem_get_sg_table(struct drm_gem_object *gem_obj)
+{
+	struct qda_gem_obj *qda_gem_obj = to_qda_gem_obj(gem_obj);
+	struct sg_table *sgt;
+	int ret;
+
+	if (drm_gem_is_imported(gem_obj))
+		return ERR_PTR(-EOPNOTSUPP);
+
+	sgt = kzalloc_obj(*sgt);
+	if (!sgt)
+		return ERR_PTR(-ENOMEM);
+
+	ret = qda_dma_get_sgtable(qda_gem_obj, sgt);
+	if (ret) {
+		kfree(sgt);
+		return ERR_PTR(ret);
+	}
+
+	return sgt;
+}
+
+const struct drm_gem_object_funcs qda_gem_object_funcs = {
+	.free = qda_gem_free_object,
+	.mmap = qda_gem_mmap_obj,
+	.vm_ops = &qda_gem_vm_ops,
+};
+
+/**
+ * qda_gem_create_object() - Allocate a buffer the DSP can access
+ * @drm_dev: DRM device
+ * @iommu_mgr: Memory manager to allocate from
+ * @size: Requested size in bytes
+ * @session: Session the buffer belongs to
+ *
+ * Return: The new GEM object on success, ERR_PTR on failure
+ */
+struct drm_gem_object *qda_gem_create_object(struct drm_device *drm_dev,
+					     struct qda_memory_manager *iommu_mgr,
+					     u64 size, struct qda_session *session)
+{
+	struct qda_gem_obj *qda_gem_obj;
+	size_t aligned_size;
+	int ret;
+
+	/*
+	 * Rounding up must not wrap, and the result has to be representable
+	 * as the size_t the allocator takes, so that no caller is given a
+	 * buffer smaller than the one it asked for.
+	 */
+	if (size > SIZE_MAX - (PAGE_SIZE - 1))
+		return ERR_PTR(-EINVAL);
+
+	aligned_size = PAGE_ALIGN((size_t)size);
+	if (!aligned_size)
+		return ERR_PTR(-EINVAL);
+
+	qda_gem_obj = kzalloc_obj(*qda_gem_obj);
+	if (!qda_gem_obj)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drm_gem_object_init(drm_dev, &qda_gem_obj->base, aligned_size);
+	if (ret) {
+		kfree(qda_gem_obj);
+		return ERR_PTR(ret);
+	}
+
+	qda_gem_obj->base.funcs = &qda_gem_object_funcs;
+	qda_gem_obj->size = aligned_size;
+
+	ret = qda_memory_manager_alloc(iommu_mgr, qda_gem_obj, session);
+	if (ret) {
+		drm_gem_object_release(&qda_gem_obj->base);
+		kfree(qda_gem_obj);
+		return ERR_PTR(ret);
+	}
+
+	return &qda_gem_obj->base;
+}
+
+/**
+ * qda_gem_create_handle() - Give user space a handle to a GEM object
+ * @file_priv: DRM file to install the handle in
+ * @gem_obj: Object to install
+ * @handle: Returned handle
+ *
+ * Consumes the caller's reference on @gem_obj: the handle holds one of its
+ * own, so on success the object stays alive until user space closes it, and
+ * on failure it is destroyed here.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_gem_create_handle(struct drm_file *file_priv, struct drm_gem_object *gem_obj, u32 *handle)
+{
+	int ret;
+
+	ret = drm_gem_handle_create(file_priv, gem_obj, handle);
+	drm_gem_object_put(gem_obj);
+
+	return ret;
+}
diff --git a/drivers/accel/qda/qda_gem.h b/drivers/accel/qda/qda_gem.h
new file mode 100644
index 000000000000..af966a37931e
--- /dev/null
+++ b/drivers/accel/qda/qda_gem.h
@@ -0,0 +1,52 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+#ifndef __QDA_GEM_H__
+#define __QDA_GEM_H__
+
+#include <linux/dma-mapping.h>
+#include <drm/drm_device.h>
+#include <drm/drm_file.h>
+#include <drm/drm_gem.h>
+
+struct qda_iommu_device;
+struct qda_memory_manager;
+struct qda_session;
+
+/**
+ * struct qda_gem_obj - A buffer the DSP can access
+ */
+struct qda_gem_obj {
+	/** @base: DRM GEM object base; must be first member */
+	struct drm_gem_object base;
+	/**
+	 * @iommu_dev: Context bank this buffer is mapped into. The buffer
+	 * holds a counted reference on it, and through it on its device, so
+	 * both outlive the buffer however the two are torn down.
+	 */
+	struct qda_iommu_device *iommu_dev;
+	/** @virt: Kernel virtual address of the buffer */
+	void *virt;
+	/**
+	 * @dma_addr: Plain DMA API address of the buffer. The stream ID that
+	 * tells the DSP which context bank this is only gets folded in when an
+	 * address is handed to it; see qda_gem_dsp_addr().
+	 */
+	dma_addr_t dma_addr;
+	/** @size: Size of the buffer in bytes */
+	size_t size;
+};
+
+/**
+ * to_qda_gem_obj - Cast a drm_gem_object pointer to qda_gem_obj
+ * @gem_obj: Pointer to the embedded drm_gem_object
+ */
+#define to_qda_gem_obj(gem_obj) container_of(gem_obj, struct qda_gem_obj, base)
+
+struct drm_gem_object *qda_gem_create_object(struct drm_device *drm_dev,
+					     struct qda_memory_manager *iommu_mgr,
+					     u64 size, struct qda_session *session);
+int qda_gem_create_handle(struct drm_file *file_priv, struct drm_gem_object *gem_obj, u32 *handle);
+
+#endif /* __QDA_GEM_H__ */
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 6ba2bbbf5fd5..3f1415177ce2 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -3,8 +3,10 @@
 #include <linux/string.h>
 #include <drm/drm_device.h>
 #include <drm/drm_file.h>
+#include <drm/drm_gem.h>
 #include <drm/qda_accel.h>
 #include "qda_drv.h"
+#include "qda_gem.h"
 #include "qda_ioctl.h"
 
 /**
@@ -35,3 +37,46 @@ int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_pr
 		return -EINVAL;
 	}
 }
+
+/**
+ * qda_ioctl_gem_create() - Allocate a buffer the DSP can access
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_gem_create)
+ * @file_priv: DRM file private data
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct qda_dev *qdev = qda_dev_from_drm(dev);
+	struct drm_qda_gem_create *args = data;
+	struct drm_gem_object *gem_obj;
+
+	if (args->pad)
+		return -EINVAL;
+
+	gem_obj = qda_gem_create_object(dev, qdev->iommu_mgr, args->size,
+					file_priv->driver_priv);
+	if (IS_ERR(gem_obj))
+		return PTR_ERR(gem_obj);
+
+	return qda_gem_create_handle(file_priv, gem_obj, &args->handle);
+}
+
+/**
+ * qda_ioctl_gem_mmap_offset() - Get the mmap offset of a buffer
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_gem_mmap_offset)
+ * @file_priv: DRM file private data
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct drm_qda_gem_mmap_offset *args = data;
+
+	if (args->pad)
+		return -EINVAL;
+
+	return drm_gem_dumb_map_offset(file_priv, dev, args->handle, &args->offset);
+}
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index b8fd536a111f..d1cbbfb6d965 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -9,5 +9,7 @@
 #include "qda_drv.h"
 
 int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/drivers/accel/qda/qda_memory_dma.c b/drivers/accel/qda/qda_memory_dma.c
new file mode 100644
index 000000000000..cab941e4abf9
--- /dev/null
+++ b/drivers/accel/qda/qda_memory_dma.c
@@ -0,0 +1,96 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/dma-mapping.h>
+#include "qda_drv.h"
+#include "qda_gem.h"
+#include "qda_memory_dma.h"
+#include "qda_memory_manager.h"
+#include "qda_soc.h"
+
+/*
+ * The DSP identifies the context bank a buffer belongs to from the upper bits
+ * of its address, so the stream ID is folded in when an address is handed to
+ * it. @dma_addr itself stays the plain DMA API address, which is what every
+ * DMA API call here needs and what the context bank's DMA mask covers.
+ *
+ * Every address that reaches the DSP must come from here. One handed over
+ * without the stream ID resolves on the DSP to a different context bank,
+ * which it then faults on, with nothing for the AP side to report because no
+ * kernel-visible operation failed.
+ */
+dma_addr_t qda_gem_dsp_addr(struct qda_gem_obj *gem_obj)
+{
+	struct qda_iommu_device *iommu_dev = gem_obj->iommu_dev;
+
+	/*
+	 * A buffer only loses its context bank in qda_dma_free(), by which
+	 * point nothing can still be packing it into a message.
+	 */
+	if (WARN_ON_ONCE(!iommu_dev))
+		return gem_obj->dma_addr;
+
+	return gem_obj->dma_addr + qda_soc_sid_offset(iommu_dev->soc_data, iommu_dev->sid);
+}
+
+/**
+ * qda_dma_alloc() - Allocate a buffer from a context bank
+ * @iommu_dev: Context bank to allocate from
+ * @gem_obj: GEM object to back with the allocation
+ * @size: Size to allocate in bytes
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_dma_alloc(struct qda_iommu_device *iommu_dev,
+		  struct qda_gem_obj *gem_obj, size_t size)
+{
+	dma_addr_t dma_addr;
+	void *virt;
+
+	virt = dma_alloc_coherent(iommu_dev->dev, size, &dma_addr, GFP_KERNEL);
+	if (!virt)
+		return -ENOMEM;
+
+	gem_obj->virt = virt;
+	gem_obj->dma_addr = dma_addr;
+	gem_obj->iommu_dev = iommu_dev;
+
+	/*
+	 * The buffer keeps the context bank, and the bank's device, alive for
+	 * as long as it exists: the bank is not reusable while the buffer can
+	 * still be named in its address space, and the device is needed to
+	 * free the allocation.
+	 */
+	qda_iommu_device_get_buffer(iommu_dev);
+
+	return 0;
+}
+
+/**
+ * qda_dma_free() - Release a buffer back to its context bank
+ * @gem_obj: GEM object to free
+ */
+void qda_dma_free(struct qda_gem_obj *gem_obj)
+{
+	struct qda_iommu_device *iommu_dev = gem_obj->iommu_dev;
+
+	dma_free_coherent(iommu_dev->dev, gem_obj->size, gem_obj->virt, gem_obj->dma_addr);
+
+	gem_obj->virt = NULL;
+	gem_obj->dma_addr = 0;
+	gem_obj->iommu_dev = NULL;
+
+	qda_iommu_device_put_buffer(iommu_dev);
+}
+
+/**
+ * qda_dma_mmap() - Map a buffer into user space
+ * @gem_obj: GEM object to map
+ * @vma: Virtual memory area to map into
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_dma_mmap(struct qda_gem_obj *gem_obj, struct vm_area_struct *vma)
+{
+	return dma_mmap_coherent(gem_obj->iommu_dev->dev, vma, gem_obj->virt,
+				 gem_obj->dma_addr, gem_obj->size);
+}
diff --git a/drivers/accel/qda/qda_memory_dma.h b/drivers/accel/qda/qda_memory_dma.h
new file mode 100644
index 000000000000..abcdc0a84085
--- /dev/null
+++ b/drivers/accel/qda/qda_memory_dma.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_MEMORY_DMA_H__
+#define __QDA_MEMORY_DMA_H__
+
+#include <linux/dma-mapping.h>
+#include <linux/mm_types.h>
+#include <linux/types.h>
+
+struct qda_gem_obj;
+struct qda_iommu_device;
+
+dma_addr_t qda_gem_dsp_addr(struct qda_gem_obj *gem_obj);
+int qda_dma_alloc(struct qda_iommu_device *iommu_dev,
+		  struct qda_gem_obj *gem_obj, size_t size);
+void qda_dma_free(struct qda_gem_obj *gem_obj);
+int qda_dma_mmap(struct qda_gem_obj *gem_obj, struct vm_area_struct *vma);
+
+#endif /* __QDA_MEMORY_DMA_H__ */
diff --git a/drivers/accel/qda/qda_memory_manager.c b/drivers/accel/qda/qda_memory_manager.c
index 87e8d3485e81..c9314bba6507 100644
--- a/drivers/accel/qda/qda_memory_manager.c
+++ b/drivers/accel/qda/qda_memory_manager.c
@@ -5,11 +5,52 @@
 #include <linux/spinlock.h>
 #include <drm/drm_print.h>
 #include "qda_drv.h"
+#include "qda_gem.h"
+#include "qda_memory_dma.h"
 #include "qda_memory_manager.h"
 
 static void iommu_device_free(struct kref *ref)
 {
-	kfree(container_of(ref, struct qda_iommu_device, ref));
+	struct qda_iommu_device *iommu_dev = container_of(ref, struct qda_iommu_device, ref);
+
+	/*
+	 * Paired with the get_device() taken when the context bank was set up.
+	 * The platform device is destroyed when the rpmsg channel goes away,
+	 * so this reference is what keeps it alive for buffers that are only
+	 * freed afterwards.
+	 */
+	put_device(iommu_dev->dev);
+	kfree(iommu_dev);
+}
+
+/**
+ * qda_iommu_device_get_buffer() - Account a buffer against a context bank
+ * @iommu_dev: Context bank the buffer was allocated or imported from
+ *
+ * Takes a reference on the context bank for the buffer and counts it, so that
+ * the bank is not handed to another session while the buffer still exists.
+ */
+void qda_iommu_device_get_buffer(struct qda_iommu_device *iommu_dev)
+{
+	kref_get(&iommu_dev->ref);
+
+	guard(spinlock_irqsave)(&iommu_dev->lock);
+	iommu_dev->buffer_count++;
+}
+
+/**
+ * qda_iommu_device_put_buffer() - Drop a buffer's claim on a context bank
+ * @iommu_dev: Context bank the buffer was allocated or imported from
+ *
+ * Undoes qda_iommu_device_get_buffer(). Once the last buffer is gone and the
+ * owning session has been released, the bank returns to the free pool.
+ */
+void qda_iommu_device_put_buffer(struct qda_iommu_device *iommu_dev)
+{
+	scoped_guard(spinlock_irqsave, &iommu_dev->lock)
+		iommu_dev->buffer_count--;
+
+	kref_put(&iommu_dev->ref, iommu_device_free);
 }
 
 static struct qda_iommu_device *assign_available_device(struct qda_memory_manager *mem_mgr,
@@ -25,7 +66,13 @@ static struct qda_iommu_device *assign_available_device(struct qda_memory_manage
 			continue;
 
 		guard(spinlock_irqsave)(&iommu_dev->lock);
-		if (!iommu_dev->assigned_session) {
+		/*
+		 * A bank whose session has gone but whose buffers have not is
+		 * not reusable: its address space still describes those
+		 * buffers, so handing it to another session would place them
+		 * in that session's address space.
+		 */
+		if (!iommu_dev->assigned_session && !iommu_dev->buffer_count) {
 			iommu_dev->assigned_session = session;
 			selected_dev = iommu_dev;
 			kref_get(&selected_dev->ref);
@@ -86,6 +133,41 @@ void qda_memory_manager_release_device(struct qda_iommu_device *iommu_dev)
 	kref_put(&iommu_dev->ref, iommu_device_free);
 }
 
+/**
+ * qda_memory_manager_alloc() - Allocate a buffer for a session
+ * @mem_mgr: Memory manager of the device
+ * @gem_obj: GEM object to back with the allocation
+ * @session: Session the buffer belongs to
+ *
+ * Allocates from the context bank the session owns, assigning it one on its
+ * first allocation.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_memory_manager_alloc(struct qda_memory_manager *mem_mgr, struct qda_gem_obj *gem_obj,
+			     struct qda_session *session)
+{
+	int ret;
+
+	ret = qda_memory_manager_assign_device(mem_mgr, session);
+	if (ret)
+		return ret;
+
+	return qda_dma_alloc(session->assigned_iommu_dev, gem_obj, gem_obj->size);
+}
+
+/**
+ * qda_memory_manager_free() - Release a buffer
+ * @gem_obj: GEM object to free
+ *
+ * The buffer remembers the context bank it was allocated from, so no
+ * memory manager is needed here.
+ */
+void qda_memory_manager_free(struct qda_gem_obj *gem_obj)
+{
+	qda_dma_free(gem_obj);
+}
+
 /**
  * qda_memory_manager_register_device() - Add a context bank to the registry
  * @mem_mgr: Memory manager of the device
diff --git a/drivers/accel/qda/qda_memory_manager.h b/drivers/accel/qda/qda_memory_manager.h
index 13354158674b..1e5a8a26f68e 100644
--- a/drivers/accel/qda/qda_memory_manager.h
+++ b/drivers/accel/qda/qda_memory_manager.h
@@ -13,7 +13,9 @@
 #include <linux/types.h>
 
 struct qda_dev;
+struct qda_gem_obj;
 struct qda_session;
+struct qda_soc_data;
 
 /**
  * struct qda_iommu_device - A context bank available for memory allocation
@@ -27,15 +29,35 @@ struct qda_session;
  * it.
  */
 struct qda_iommu_device {
-	/** @dev: The context bank device to allocate from */
+	/**
+	 * @dev: The context bank device to allocate from. A reference is
+	 * held on it for as long as this object lives, because the platform
+	 * device is destroyed when the rpmsg channel goes away while buffers
+	 * allocated from it may still be freed afterwards.
+	 */
 	struct device *dev;
 	/** @qdev: Back-pointer to the parent QDA device */
 	struct qda_dev *qdev;
+	/** @sid: Stream ID the DSP identifies this context bank by */
+	u32 sid;
+	/**
+	 * @soc_data: SoC parameters needed to translate between DMA and
+	 * DSP-visible addresses. Held here so that freeing a buffer does not
+	 * have to reach the device through @qdev.
+	 */
+	const struct qda_soc_data *soc_data;
 	/** @assigned_session: Session owning this device, or NULL if free */
 	struct qda_session *assigned_session;
+	/**
+	 * @buffer_count: Buffers still allocated or imported from this
+	 * context bank. The bank only returns to the free pool once this
+	 * drops to zero, so a buffer that outlives its session cannot be
+	 * placed in the address space of the next owner.
+	 */
+	unsigned int buffer_count;
 	/** @ref: Reference count controlling when the object is freed */
 	struct kref ref;
-	/** @lock: Protects @assigned_session */
+	/** @lock: Protects @assigned_session and @buffer_count */
 	spinlock_t lock;
 };
 
@@ -66,4 +88,12 @@ int qda_memory_manager_assign_device(struct qda_memory_manager *mem_mgr,
 				     struct qda_session *session);
 void qda_memory_manager_release_device(struct qda_iommu_device *iommu_dev);
 
+void qda_iommu_device_get_buffer(struct qda_iommu_device *iommu_dev);
+void qda_iommu_device_put_buffer(struct qda_iommu_device *iommu_dev);
+
+int qda_memory_manager_alloc(struct qda_memory_manager *mem_mgr,
+			     struct qda_gem_obj *gem_obj,
+			     struct qda_session *session);
+void qda_memory_manager_free(struct qda_gem_obj *gem_obj);
+
 #endif /* __QDA_MEMORY_MANAGER_H__ */
diff --git a/drivers/accel/qda/qda_soc.c b/drivers/accel/qda/qda_soc.c
index ffe0bb7a23cb..b826fa2135ff 100644
--- a/drivers/accel/qda/qda_soc.c
+++ b/drivers/accel/qda/qda_soc.c
@@ -4,11 +4,13 @@
 #include "qda_soc.h"
 
 const struct qda_soc_data kaanapali_soc_data = {
+	.sid_pos = 56,
 	.dma_addr_bits_cdsp = 34,
 	.dma_addr_bits_default = 32,
 };
 
 const struct qda_soc_data default_soc_data = {
+	.sid_pos = 32,
 	.dma_addr_bits_cdsp = 32,
 	.dma_addr_bits_default = 32,
 };
diff --git a/drivers/accel/qda/qda_soc.h b/drivers/accel/qda/qda_soc.h
index b052964f11ae..fb5b786d0928 100644
--- a/drivers/accel/qda/qda_soc.h
+++ b/drivers/accel/qda/qda_soc.h
@@ -6,6 +6,8 @@
 #ifndef __QDA_SOC_H__
 #define __QDA_SOC_H__
 
+#include <linux/bits.h>
+#include <linux/dma-mapping.h>
 #include <linux/types.h>
 
 struct qda_dev;
@@ -16,6 +18,8 @@ struct qda_dev;
  * Selected by OF match on the fastrpc node; see qda_rpmsg.c.
  */
 struct qda_soc_data {
+	/** @sid_pos: Bit position of the stream ID in DSP-visible addresses */
+	u32 sid_pos;
 	/** @dma_addr_bits_cdsp: DMA address width of CDSP context banks */
 	u32 dma_addr_bits_cdsp;
 	/** @dma_addr_bits_default: DMA address width of all other context banks */
@@ -27,4 +31,28 @@ extern const struct qda_soc_data default_soc_data;
 
 u32 qda_soc_dma_addr_bits(const struct qda_dev *qdev);
 
+/**
+ * qda_soc_sid_offset() - Stream ID bits to fold into a DSP-visible address
+ * @soc_data: SoC parameters of the device
+ * @sid: Stream ID of the context bank
+ *
+ * Return: @sid shifted to its SoC-specific position
+ */
+static inline u64 qda_soc_sid_offset(const struct qda_soc_data *soc_data, u32 sid)
+{
+	return (u64)sid << soc_data->sid_pos;
+}
+
+/**
+ * qda_soc_dma_addr() - Recover the DMA API address from a DSP-visible address
+ * @soc_data: SoC parameters of the device
+ * @iova: Address with the stream ID folded in
+ *
+ * Return: @iova with the stream ID bits cleared
+ */
+static inline dma_addr_t qda_soc_dma_addr(const struct qda_soc_data *soc_data, u64 iova)
+{
+	return iova & GENMASK_ULL(soc_data->sid_pos - 1, 0);
+}
+
 #endif /* __QDA_SOC_H__ */
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index e99b024d9c04..825324a4e647 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -12,10 +12,16 @@
 extern "C" {
 #endif
 
-#define DRM_QDA_QUERY		0x00
+#define DRM_QDA_QUERY			0x00
+#define DRM_QDA_GEM_CREATE		0x01
+#define DRM_QDA_GEM_MMAP_OFFSET		0x02
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
+#define DRM_IOCTL_QDA_GEM_CREATE	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_GEM_CREATE, \
+					 struct drm_qda_gem_create)
+#define DRM_IOCTL_QDA_GEM_MMAP_OFFSET	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_GEM_MMAP_OFFSET, \
+					 struct drm_qda_gem_mmap_offset)
 
 /* Query type definitions for drm_qda_query */
 #define QDA_QUERY_DSP_NAME		1
@@ -53,6 +59,36 @@ struct drm_qda_query {
 	} payload;
 };
 
+/**
+ * struct drm_qda_gem_create - Buffer allocation parameters
+ * @size: Size of the buffer to allocate in bytes (input)
+ * @handle: Handle of the new buffer (output)
+ * @pad: Must be zero
+ *
+ * Allocates a buffer the DSP can access and returns a handle to it. The
+ * handle identifies the buffer in later ioctls, and the buffer is released
+ * when the last handle to it is closed.
+ */
+struct drm_qda_gem_create {
+	__u64 size;
+	__u32 handle;
+	__u32 pad;
+};
+
+/**
+ * struct drm_qda_gem_mmap_offset - Buffer mmap offset query
+ * @offset: Offset to pass to mmap() (output)
+ * @handle: Handle of the buffer (input)
+ * @pad: Must be zero
+ *
+ * Returns the offset at which a buffer can be mmap()ed on the accel node.
+ */
+struct drm_qda_gem_mmap_offset {
+	__u64 offset;
+	__u32 handle;
+	__u32 pad;
+};
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.34.1

