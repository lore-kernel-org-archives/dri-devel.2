Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ADA606A684
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MuVsbTLp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dQ4MCRQf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 389E710E850;
	Mon, 28 Dec 2026 05:38:16 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EFEE10E850
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:04 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3p1qk4046330
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5PfmHBz+K+KG39gKjlO9qGpKyVLhf3KfoJ3wqu5Wwyc=; b=MuVsbTLpBCJ5ktJB
 poX5mS7fKIAUBUv20Cjl2JhhpxO5OJEO5nbtYDFLjgYUiltkl51SvNdZLzmQ1EER
 Ucm9AQgCO5CWNc6shzzQBEbXafvrpjWHShK6t3StJDKCtMtOUVezRZCXzKCBOyT2
 Tm7fDfuHo3NfYb8TLWt1qdFWVxFhMcvF9Z/RG+SOMloC5Kw43CCR5N9AWR94VI4D
 TfYr95PTowDPp4petgcdUC9TDg9WQuOz88saY5bm28kTtA1knizNgvj5/ChSljbD
 OAXCiID1ifz330C8LZnyorY9sFpr2ygr4bnCoMIS09yPkfV0KubeEmi0a9Rb4ITM
 zXYUCg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns40wf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:03 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bb93a6b92eso6436186a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436282; x=1799041082;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5PfmHBz+K+KG39gKjlO9qGpKyVLhf3KfoJ3wqu5Wwyc=;
 b=dQ4MCRQfPyLIbTvqKfi8YrUODKC9awOoRPB89miL31TwHiS0gQHodeWuUozneh5y/P
 /vPjpao1z3Hnv5zOvFjqYwRrASxnllzchIDxarg6Xkxgc5LCFBmT1FrrjIs3DtMe50GK
 tYuibDd7OPjZRKmDKfQxEK4ieidJGXdcudMCyvoClpry8Z3j6VO7ozNgtzcVHdzzi2LV
 PaYTrWiTifYnw1qLxxNOiSg2AaSR0y7zXufpkxGTpaPvfaW5Ph7r0U6UkgVuaWFixMej
 vM/LZ0v22RkN2DxOiVl7nNHEO6Y1VFnc2KAbwK4vH4mM2Xekox6LDEfX8srTwDs1XT1d
 rzsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436282; x=1799041082;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5PfmHBz+K+KG39gKjlO9qGpKyVLhf3KfoJ3wqu5Wwyc=;
 b=wdl3V64gvjOQXiojNyNdH3PGXn6NzchIeNUhg7oc/MpA/OP/CzNW9HvLIdcSJDEpyf
 BzVEZUtLsZRdft3xnZlKzojRXl73VGUtAqkUj8vzREfRqK0FrabwN592Zf2QY/i8X3Pb
 n7WXJJayBwIOo3mgUCCa9ak/hxQryeAuOsTPt0LaFT1W/bGMJILs1eycRy2V/2DbbZGc
 Ta4DTgmcFo5R3eE3fbXkQtrDSvXxK4sgwZ77rSWuLJCsl2nLl0kflj66lBOvgpS3OmA3
 WkWjiCCoizUM71DlFu8Yjr7Zjb8ZXLo1fG4inJrZZUYe4Rd91El2FEWczl+N6wbWUwNz
 kN6w==
X-Forwarded-Encrypted: i=1;
 AL+hErGWz+2G5fiDAy69m4R+8i3TM+MlTR5B3dmA059FTUY4Wq6fUG0dwdQ3Jc5Y5WCC5zTnHwV/At06qac=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFMUyxoVPhlt1iXHgjRutMkNw3WqrRIs/cXKCOnN5Ue1cuyJBXC
 y2vsdUr5C6Uz6yPFqdOS94NpCvUeXp14ucv8kjw9XZSTpASq8GcArLEM6jOdKEN29bMl5582fU5
 0ExvOYDswyrztFp3rMOL5vuOwVNngLBvcnYpjbd7+an59XhOVWhxM8WDWaff4anXHTOWKS0Y=
X-Gm-Gg: AZFdTZeSQxaL4/apZlL9K+eV+nhy36z4FRzRCvLXSm+EDQUw8eXdBMvjfbPQba2lX4p
 ZCVcw3MK3e85+96KkWGIr1SHGxbiIUpIBYd3VUZL2Ylrls8KIpkQ+57ZUMsAlK3zgzNO10xDSuV
 qxlNzL369g9HYgvASFoc/XchgyFnZymxrHtZtnLLiDQR4f3AtLtv4NvtfcOQ75DFRdZOke4I/+K
 YxOTnJ/DtJ9mhVrx1mR/Im+7XfsJgXMlS0W8rT8HrJpMbSkyHYDJT8qYRnfx/D5mllpxOpBZAJd
 ThyiPocMoUAjRR0n9Xbb8GUv61NlXo0NHhzFDMLiYjbBj2s0tGNBByfHUfcc7u4DPtpN7d/I3ll
 S2IKFpYmSWxHylhmgHSLLykhfEnhpQmuxPla+A0gO8UteLWVtRwuLWsZ10WhW4LSDc7md8E0km5
 sHh+V5O/Hy0Y6Ah/g=
X-Received: by 2002:a17:90b:35cc:b0:3b9:568f:61b8 with SMTP id
 98e67ed59e1d1-3bbbb7d4a2emr15137653a91.43.1798436281785; 
 Sun, 27 Dec 2026 21:38:01 -0800 (PST)
X-Received: by 2002:a17:90b:35cc:b0:3b9:568f:61b8 with SMTP id
 98e67ed59e1d1-3bbbb7d4a2emr15137611a91.43.1798436281095; 
 Sun, 27 Dec 2026 21:38:01 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.37.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:38:00 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:46 +0530
Subject: [PATCH v5 15/26] accel/qda: Add DSP process creation and release
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-15-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=30603;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=NvPXNj9pbz3lZG5rsiArxPUJK8BFzs4flt0z7GQwucM=;
 b=Ode/npPW85IFI3NWXnFmypntWenxD5jFMq82T7bOM90TLpLaGmq2ZW9YNRDcIyXgvHP2LD6WK
 f1lETCX07eVChUC8/0qkBTAwqC1ZW0U3TP2zwZYjCz/U29Nl14pgNIt
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXzPDeSFPTfOti
 SAJOeBhRHsc7Abbvly8eR51DoT0ShocbS+1YZ/dw+ns2N3yj6nEi3MQMspKVbxfXky9GBsjmBmn
 6SjDvYOh+VoVuCzlyHTuSRnTmTbObKU=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b31f5bb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=BBEz0wyoQRS3Ha8IDwwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: z7Y5pcyR3lOKdU0vHgCeqOt8Ql5hc6YS
X-Proofpoint-ORIG-GUID: z7Y5pcyR3lOKdU0vHgCeqOt8Ql5hc6YS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX5t/jm68Y2rFB
 cCPjAIaIpc4gavjEwsqb0c5cgEhak/yQDB0waF9KO5+B6ZpvsKODFKMwJ5RsUuNxMzlByb6O047
 FVg/euiUKMp2KIO9zhywZJZAiUN2gC7rtrtycy+vd//Qa33DwNbeGXkf5/NW3y0pYd9tK4ov9/2
 xK64nMTg6OpXpBJdDz+aJgMlViXK6GRdknX1w5mTq3l1+vIED8iS4duXFgZc4syHce5eFCr048t
 sorGoYwYL+OkWcs4h+SL0GJ0dWz2wsZPqq0ppDQIxNTJv3oTqHnryXqMCkLJJoiAh/xWlV2tf24
 YKE1TRdX/ZlxUOUOe0aoW7+frQyP3OVJb1k93kOKFfpwkVNgEU5QU049Mc38Rhy2Y6m3Ejmumeq
 lurdm6WnbQqQMXwhjDqy8bAcHUA74V+2Ebfq7o7r07CTqylSFH5qIK0kTGCV2i92VBHY5aBSUv5
 fv+lteNVfROexCGIM8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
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

An application needs a process on the DSP to run its own code, and that
process has to be torn down when the application goes away. Add the
requests that create and release one, and the ioctl that creates it.

Creating a process hands the DSP an ELF image, which the caller names by
buffer handle, together with a block of memory the DSP loads the image
into. The kernel does not parse, relocate or execute the image; the DSP
enforces its own signing policy on it.

That memory is the process heap: the DSP uses it for as long as the
process exists, so it is held by the session rather than by the request
that created it. The session takes it over whether the create succeeded
or not, because a create that failed after the DSP had already mapped
the heap must not drop it, and a later close still issues the release.
Only a successful create switches the session into the new protection
domain. A process created again on the same session replaces the first,
and the memory held for the previous one is dropped once the new one is
in place.

The release is sent when the session closes, whether or not the
transport is still there: the heap cannot be dropped while the DSP may
still be writing into it, and a request that fails because the channel
has gone is the one case where the DSP is known to be finished with it.
The memory is released with the session.

Process attributes are acted on by the DSP, which the kernel does not
interpret, and some of them ask for a more privileged protection domain.
Only the unsigned-module attribute may therefore be set without
CAP_SYS_ADMIN; a signed process, and any other attribute, requires it.
Attributes outside that set are rejected rather than forwarded, so an
attribute a later kernel gives a meaning to cannot be set by a caller
that predates it.

Every request after a successful create is directed at the new
protection domain, so the session remembers which one it is in and the
message built for a request carries it. Requests addressed to the
initialisation handle carry session ID 0, since the session has no
process yet to identify.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c     |  21 +++-
 drivers/accel/qda/qda_drv.h     |  11 ++
 drivers/accel/qda/qda_fastrpc.c | 234 +++++++++++++++++++++++++++++++++++++---
 drivers/accel/qda/qda_fastrpc.h |  60 ++++++++++-
 drivers/accel/qda/qda_ioctl.c   |  60 ++++++++++-
 drivers/accel/qda/qda_ioctl.h   |   1 +
 drivers/accel/qda/qda_rpmsg.c   |  24 ++++-
 include/uapi/drm/qda_accel.h    |  46 ++++++++
 8 files changed, 434 insertions(+), 23 deletions(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index a5a87f4074cd..a86c8d08deb4 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -13,6 +13,7 @@
 
 #include "qda_drv.h"
 #include "qda_fastrpc.h"
+#include "qda_gem.h"
 #include "qda_ioctl.h"
 #include "qda_prime.h"
 
@@ -72,6 +73,9 @@ static void qda_session_release(struct kref *ref)
 
 	qda_session_msg_buf_pool_destroy(session);
 
+	if (session->init_mem_gem_obj)
+		drm_gem_object_put(&session->init_mem_gem_obj->base);
+
 	if (session->assigned_iommu_dev)
 		qda_memory_manager_release_device(session->assigned_iommu_dev);
 
@@ -101,7 +105,21 @@ EXPORT_SYMBOL_FOR_MODULES(qda_session_put, "qda_fastrpc_shim");
 
 static void qda_postclose(struct drm_device *dev, struct drm_file *file)
 {
-	qda_session_put(file->driver_priv);
+	struct qda_session *session = file->driver_priv;
+
+	/*
+	 * Only a session that created a process has one to release. The
+	 * release is attempted whether or not the device is still plugged:
+	 * the init memory is the process heap, which the DSP uses for as long
+	 * as the process exists, so it must not be dropped while the DSP may
+	 * still be writing into it. If the transport is gone the request
+	 * fails, which is the one case where the DSP is known not to be using
+	 * it any more.
+	 */
+	if (READ_ONCE(session->init_mem_gem_obj))
+		qda_release_dsp_process(session->qda_dev, session);
+
+	qda_session_put(session);
 }
 
 DEFINE_DRM_ACCEL_FOPS(qda_accel_fops);
@@ -111,6 +129,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_GEM_CREATE, qda_ioctl_gem_create, 0),
 	DRM_IOCTL_DEF_DRV(QDA_GEM_MMAP_OFFSET, qda_ioctl_gem_mmap_offset, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_INVOKE, qda_ioctl_invoke, 0),
+	DRM_IOCTL_DEF_DRV(QDA_REMOTE_SESSION_CREATE, qda_ioctl_init_create, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 36249e589384..0b0dcc62c516 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -78,6 +78,14 @@ struct qda_session {
 	struct qda_iommu_device *assigned_iommu_dev;
 	/** @remote_session_id: Identifies this session to the DSP */
 	int remote_session_id;
+	/** @pd: Protection domain this session's requests are directed at */
+	int pd;
+	/**
+	 * @init_mem_gem_obj: Memory the DSP loaded this session's process
+	 * into, held for as long as the process runs. Swapped with xchg(), as
+	 * ioctls on one file can run concurrently.
+	 */
+	struct qda_gem_obj *init_mem_gem_obj;
 	/**
 	 * @msg_buf_pool: Invoke header buffers this session is done with,
 	 * kept for its later invocations to reuse.
@@ -170,4 +178,7 @@ struct qda_session *qda_session_alloc(struct qda_dev *qdev);
 void qda_session_get(struct qda_session *session);
 void qda_session_put(struct qda_session *session);
 
+/* DSP process management */
+int qda_release_dsp_process(struct qda_dev *qdev, struct qda_session *session);
+
 #endif /* __QDA_DRV_H__ */
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index cc7c02f6b5f3..1eb26e30ace1 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -1,10 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 #include <linux/bitfield.h>
+#include <linux/capability.h>
 #include <linux/dma-mapping.h>
 #include <linux/limits.h>
 #include <linux/mm.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 #include <linux/uaccess.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_print.h>
@@ -253,6 +256,9 @@ void qda_fastrpc_context_free(struct kref *ref)
 	if (ctx->msg_gem_obj)
 		qda_session_msg_buf_put(ctx->session, &ctx->msg_gem_obj->base);
 
+	if (ctx->init_mem_gem_obj)
+		drm_gem_object_put(&ctx->init_mem_gem_obj->base);
+
 	if (ctx->session)
 		qda_session_put(ctx->session);
 
@@ -389,6 +395,49 @@ struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev)
 	return ctx;
 }
 
+/*
+ * Allocate one DMA-coherent object to hold every buffer the driver builds for
+ * one of its own requests, so they cost a single page rather than one each.
+ * The memory is cleared, so output slots start out clean.
+ */
+static struct qda_gem_obj *alloc_kernel_gem(struct qda_fastrpc_invoke_ctx *ctx, size_t size)
+{
+	struct qda_dev *qdev = ctx->qdev;
+	struct drm_gem_object *gem_obj;
+
+	gem_obj = qda_gem_create_object(&qdev->drm_dev, qdev->iommu_mgr, size, ctx->session);
+	if (IS_ERR(gem_obj))
+		return ERR_CAST(gem_obj);
+
+	memset(to_qda_gem_obj(gem_obj)->virt, 0, to_qda_gem_obj(gem_obj)->size);
+
+	return to_qda_gem_obj(gem_obj);
+}
+
+/* The context releases whatever has been allocated here if a later step fails */
+static int alloc_kernel_args(struct qda_fastrpc_invoke_ctx *ctx, u32 nargs)
+{
+	ctx->args = kzalloc_objs(*ctx->args, nargs);
+	if (!ctx->args)
+		return -ENOMEM;
+
+	ctx->gem_objs = kzalloc_objs(*ctx->gem_objs, nargs);
+	if (!ctx->gem_objs)
+		return -ENOMEM;
+
+	return 0;
+}
+
+/* Describe the region at @ptr in @kernel_gem as argument @idx, taking a reference on it */
+static void assign_kernel_gem_arg(struct qda_fastrpc_invoke_ctx *ctx, int idx,
+				  struct qda_gem_obj *kernel_gem, void *ptr, size_t len)
+{
+	ctx->args[idx].offset = (u8 *)ptr - (u8 *)kernel_gem->virt;
+	ctx->args[idx].length = len;
+	drm_gem_object_get(&kernel_gem->base);
+	ctx->gem_objs[idx] = &kernel_gem->base;
+}
+
 /*
  * Resolve the buffer an argument names, and check the region it describes
  * against that buffer's real size. A region described as larger than its
@@ -401,11 +450,12 @@ struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev)
  * whichever form its ABI uses, since the legacy ABI predates GEM handles and
  * names a region by an address in the caller's own mapping instead.
  *
- * The buffer is either one the legacy shim resolved from an fd into
- * @ctx->gem_objs[i], or a GEM handle looked up in the calling session's own
- * table, so a session cannot name another's buffer. An argument with neither
- * is rejected rather than passed through: the DSP would otherwise be handed a
- * region with nothing backing it.
+ * The buffer is either one already resolved into @ctx->gem_objs[i], by the
+ * legacy shim from an fd or by the driver for one of its own requests, or a
+ * GEM handle looked up in the calling session's own table, so a session cannot
+ * name another's buffer. An argument with neither is rejected rather than
+ * passed through: the DSP would otherwise be handed a region with nothing
+ * backing it.
  *
  * On success @ctx->gem_objs[i] owns a reference, released when the invocation
  * is freed.
@@ -449,12 +499,13 @@ static int resolve_arg_buffer(struct qda_fastrpc_invoke_ctx *ctx, int i,
  * region of it this argument describes, are validated by
  * resolve_arg_buffer().
  *
- * The two ABIs describe that region differently. The accel UAPI names an
- * offset within the buffer directly. The legacy ABI predates GEM handles and
- * names an address in the caller's own mapping of the buffer, or 0 for the
- * start of it, so that address is first translated into an offset within the
- * buffer; only then is it checked, so the legacy form cannot skip the bounds
- * check the accel form gets.
+ * Callers name that region in two ways. The accel UAPI gives a byte offset
+ * within the buffer, and so do the requests the driver builds for itself,
+ * which pre-resolve their object into @ctx->gem_objs[i]. The legacy ABI
+ * predates GEM handles and instead gives an address in the caller's own
+ * mapping of the buffer, or 0 for the start of it, so that address is first
+ * translated into a byte offset. Only then is it checked, so no form can skip
+ * the bounds check.
  */
 static int process_msg_buffer(struct qda_fastrpc_invoke_ctx *ctx, int i,
 			      union qda_remote_arg *rpra,
@@ -466,7 +517,7 @@ static int process_msg_buffer(struct qda_fastrpc_invoke_ctx *ctx, int i,
 	u64 offset;
 	int err;
 
-	if (ctx->gem_objs[i]) {
+	if (ctx->legacy && ctx->gem_objs[i]) {
 		offset = 0;
 		if (ctx->args[i].offset) {
 			err = calculate_vma_offset(ctx->args[i].offset, &offset);
@@ -645,9 +696,18 @@ int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *
 	/* Ensure the payload is visible to the DSP before the doorbell */
 	dma_wmb();
 
-	msg->fastrpc.remote_session_id = ctx->session->remote_session_id;
+	/*
+	 * A request the driver builds for itself carries no session ID: it
+	 * names the session in its own payload where it needs to, and a
+	 * process being created has none yet to name.
+	 */
+	if (ctx->type == QDA_FASTRPC_RMID_INVOKE_DYNAMIC)
+		msg->fastrpc.remote_session_id = ctx->session->remote_session_id;
+	else
+		msg->fastrpc.remote_session_id = 0;
+
 	msg->fastrpc.tid = current->pid;
-	msg->fastrpc.ctx = ctx->ctxid | QDA_USER_PD;
+	msg->fastrpc.ctx = ctx->ctxid | ctx->pd;
 	msg->fastrpc.handle = ctx->handle;
 	msg->fastrpc.sc = ctx->sc;
 	msg->fastrpc.addr = msg->phys;
@@ -818,6 +878,9 @@ int qda_fastrpc_invoke_legacy(struct qda_dev *qdev, struct qda_session *session,
 	/* Dropped by qda_fastrpc_context_free(), as for the accel UAPI path */
 	qda_session_get(session);
 	ctx->session = session;
+	ctx->type = QDA_FASTRPC_RMID_INVOKE_DYNAMIC;
+	ctx->legacy = true;
+	ctx->pd = READ_ONCE(session->pd);
 	ctx->handle = handle;
 	ctx->sc = sc;
 
@@ -867,6 +930,125 @@ int qda_fastrpc_invoke_legacy(struct qda_dev *qdev, struct qda_session *session,
 	return err;
 }
 
+/*
+ * INIT_RELEASE packed layout:
+ *   [0] remote_session_id	sizeof(int)	IN
+ */
+static int qda_fastrpc_prepare_args_release_process(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	struct qda_gem_obj *kernel_gem;
+	int err;
+
+	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_RELEASE, 1, 0);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 1);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, sizeof(int));
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+
+	*(int *)kernel_gem->virt = ctx->session->remote_session_id;
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, kernel_gem->virt, sizeof(int));
+	drm_gem_object_put(&kernel_gem->base);
+
+	return 0;
+}
+
+/*
+ * INIT_CREATE / INIT_CREATE_ATTR packed layout:
+ *   [0] inbuf	sizeof(qda_fastrpc_create_process_inbuf)	IN
+ *   [1] comm	TASK_COMM_LEN					IN
+ *   [2] ELF	buffer named by the caller's handle, not packed	IN
+ *   [3] pages	sizeof(qda_phy_page), the process image memory	IN
+ *
+ * The attributes and signature length travel in @inbuf. The _ATTR method is
+ * used when any attribute is set, as in drivers/misc/fastrpc.c.
+ */
+static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct drm_qda_init_create *init = argp;
+	struct qda_fastrpc_create_process_inbuf *inbuf;
+	struct qda_dev *qdev = ctx->qdev;
+	struct drm_gem_object *gem_obj;
+	struct qda_gem_obj *kernel_gem;
+	u8 *gv;
+	int err;
+
+	const size_t off_inbuf = 0;
+	const size_t off_comm = off_inbuf + sizeof(*inbuf);
+	const size_t off_pages = off_comm + TASK_COMM_LEN;
+	const size_t total_size = off_pages + sizeof(struct qda_phy_page);
+
+	if (init->file || init->filelen > QDA_FASTRPC_INIT_FILELEN_MAX)
+		return -EINVAL;
+
+	/*
+	 * @attrs reaches the DSP unchanged in @inbuf, and the DSP acts on bits
+	 * the kernel does not interpret, some of which ask for a more
+	 * privileged protection domain. Reject anything outside the set a
+	 * caller is allowed to ask for rather than forwarding it, so that a
+	 * bit a later kernel gives a meaning to cannot be set by a caller that
+	 * predates it either.
+	 */
+	if (capable(CAP_SYS_ADMIN)) {
+		/* A signed process runs with the DSP's trust in the signature */
+	} else if (!(init->attrs & QDA_INIT_ATTR_UNSIGNED_MODULE)) {
+		return -EPERM;
+	} else if (init->attrs & ~QDA_INIT_ATTR_UNPRIVILEGED) {
+		drm_dbg_driver(&qdev->drm_dev,
+			       "Process attributes 0x%x need CAP_SYS_ADMIN\n",
+			       init->attrs & ~QDA_INIT_ATTR_UNPRIVILEGED);
+		return -EPERM;
+	}
+
+	/* The DSP loads the image into this memory and keeps using it while the process runs */
+	gem_obj = qda_gem_create_object(&qdev->drm_dev, qdev->iommu_mgr,
+					QDA_FASTRPC_INIT_FILELEN_MAX, ctx->session);
+	if (IS_ERR(gem_obj))
+		return PTR_ERR(gem_obj);
+
+	ctx->init_mem_gem_obj = to_qda_gem_obj(gem_obj);
+
+	ctx->sc = init->attrs ? QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_CREATE_ATTR, 4, 0)
+			      : QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_CREATE, 4, 0);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 4);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, total_size);
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+	gv = kernel_gem->virt;
+
+	inbuf = (struct qda_fastrpc_create_process_inbuf *)(gv + off_inbuf);
+	inbuf->remote_session_id = ctx->session->remote_session_id;
+	inbuf->filelen = init->filelen;
+	inbuf->pageslen = 1;
+	inbuf->attrs = init->attrs;
+	inbuf->siglen = init->siglen;
+
+	strscpy(gv + off_comm, current->comm, TASK_COMM_LEN);
+	inbuf->namelen = strlen(gv + off_comm) + 1;
+
+	setup_pages_from_gem_obj(ctx->init_mem_gem_obj, (struct qda_phy_page *)(gv + off_pages));
+
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, inbuf, sizeof(*inbuf));
+	assign_kernel_gem_arg(ctx, 1, kernel_gem, gv + off_comm, inbuf->namelen);
+	/* The image starts at the beginning of the buffer the caller named */
+	ctx->args[2].length = init->filelen;
+	ctx->args[2].handle = init->filehandle;
+	assign_kernel_gem_arg(ctx, 3, kernel_gem, gv + off_pages, sizeof(struct qda_phy_page));
+
+	drm_gem_object_put(&kernel_gem->base);
+
+	return 0;
+}
+
 /*
  * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
  * is also responsible for having imported every buffer to a GEM handle.
@@ -928,8 +1110,30 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 	 */
 	qda_session_get(session);
 	ctx->session = session;
+	ctx->pd = READ_ONCE(session->pd);
 
-	err = qda_fastrpc_prepare_args_invoke(ctx, argp);
+	/*
+	 * RELEASE tells the DSP to stop using memory that is released as soon
+	 * as the request returns, and it issues from the close of the file, so
+	 * its wait does not give up when a signal arrives; see
+	 * qda_rpmsg_wait_for_rsp().
+	 */
+	switch (ctx->type) {
+	case QDA_FASTRPC_RMID_INIT_RELEASE:
+		ctx->is_teardown = true;
+		err = qda_fastrpc_prepare_args_release_process(ctx);
+		break;
+	case QDA_FASTRPC_RMID_INIT_CREATE:
+		/* The new process is in the user PD, and so is the request creating it */
+		ctx->pd = QDA_USER_PD;
+		err = qda_fastrpc_prepare_args_init_create(ctx, argp);
+		break;
+	case QDA_FASTRPC_RMID_INVOKE_DYNAMIC:
+		err = qda_fastrpc_prepare_args_invoke(ctx, argp);
+		break;
+	default:
+		return -EINVAL;
+	}
 	if (err)
 		return err;
 
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index 952d6323b1b7..93e44835c88f 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -33,13 +33,21 @@ struct qda_session;
 						 QDA_REMOTE_SCALARS_INHANDLES(sc) + \
 						 QDA_REMOTE_SCALARS_OUTHANDLES(sc))
 
+/* Encodes a method ID and the in/out buffer counts; handle counts are zero */
+#define QDA_FASTRPC_SCALARS(method, in, out)	((((method) & 0x1f) << 24) | \
+						 (((in) & 0xff) << 16) |     \
+						 (((out) & 0xff) << 8))
+
 /* FastRPC configuration constants */
 #define QDA_FASTRPC_ALIGN		128	/* Alignment the DSP expects of the payload */
 #define QDA_FASTRPC_MAX_HANDLELIST	16	/* Handles the DSP can ask to release */
 #define QDA_FASTRPC_MAX_CRCLIST		64	/* CRC list entries */
 
-/* Protection domain a session's invocations run in */
-#define QDA_USER_PD			1
+/* Methods of the initialisation handle */
+#define QDA_FASTRPC_RMID_INIT_RELEASE		1
+#define QDA_FASTRPC_RMID_INIT_CREATE		6
+#define QDA_FASTRPC_RMID_INIT_CREATE_ATTR	7
+#define QDA_FASTRPC_RMID_INVOKE_DYNAMIC		0xFFFFFFFFU
 
 /*
  * Remote handle the DSP reserves for the process and protection domain
@@ -48,6 +56,20 @@ struct qda_session;
  */
 #define QDA_FASTRPC_INIT_HANDLE		1
 
+/* Protection domains a request can be directed at */
+#define QDA_ROOT_PD			0
+#define QDA_USER_PD			1
+
+/*
+ * How long a teardown request waits for the DSP. Such a request cannot give
+ * up when a signal arrives, so the wait is bounded instead. Generous, since
+ * the only cost of waiting is the close of a file that is already going away.
+ */
+#define QDA_FASTRPC_TEARDOWN_TIMEOUT_MS	10000
+
+/* Largest ELF image a process may be created from */
+#define QDA_FASTRPC_INIT_FILELEN_MAX	(4 * 1024 * 1024)
+
 /* Idle invoke header buffers a session keeps for reuse */
 #define QDA_MSG_BUF_POOL_MAX		8
 
@@ -118,6 +140,26 @@ struct qda_invoke_buf {
 	u32 pgidx;
 };
 
+/**
+ * struct qda_fastrpc_create_process_inbuf - Input buffer for process creation
+ *
+ * Layout the DSP expects; do not reorder.
+ */
+struct qda_fastrpc_create_process_inbuf {
+	/** @remote_session_id: Session the process belongs to */
+	int remote_session_id;
+	/** @namelen: Length of the process name including the NUL */
+	u32 namelen;
+	/** @filelen: Length of the ELF image in bytes */
+	u32 filelen;
+	/** @pageslen: Number of physical page descriptors */
+	u32 pageslen;
+	/** @attrs: Process attribute flags */
+	u32 attrs;
+	/** @siglen: Length of the signature data in bytes */
+	u32 siglen;
+};
+
 /**
  * struct qda_fastrpc_msg - FastRPC wire message for remote invocations
  *
@@ -171,6 +213,18 @@ struct qda_fastrpc_invoke_ctx {
 	u64 ctxid;
 	/** @retval: Status the DSP reported, or an error if it never answered */
 	int retval;
+	/** @pd: Protection domain, OR'ed into the low bits of @ctxid when packed */
+	int pd;
+	/** @type: Method being invoked (QDA_FASTRPC_RMID_*) */
+	u32 type;
+	/** @legacy: Arguments came from the legacy shim, where offsets are user VAs */
+	bool legacy;
+	/**
+	 * @is_teardown: The request takes DSP-side state down, so the DSP has
+	 * to be known to be finished with the memory before the caller
+	 * releases it; see qda_rpmsg_wait_for_rsp().
+	 */
+	bool is_teardown;
 	/** @nscalars: Total number of scalar arguments */
 	int nscalars;
 	/** @nbufs: Number of buffer arguments; the rest are handle arguments */
@@ -187,6 +241,8 @@ struct qda_fastrpc_invoke_ctx {
 	struct drm_gem_object **gem_objs;
 	/** @msg_gem_obj: GEM object backing the message payload buffer */
 	struct qda_gem_obj *msg_gem_obj;
+	/** @init_mem_gem_obj: Memory the DSP loads a new process into */
+	struct qda_gem_obj *init_mem_gem_obj;
 	/** @pages: Array of physical page descriptors inside the payload */
 	struct qda_phy_page *pages;
 	/** @work: Completed once the DSP has answered */
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index e7993c3ae7c5..0f97067d4499 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -82,7 +82,22 @@ int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_fil
 	return drm_gem_dumb_map_offset(file_priv, dev, args->handle, &args->offset);
 }
 
-static int qda_fastrpc_invoke(void *data, struct qda_session *session)
+/*
+ * A process created again replaces the first, so the memory held for the
+ * previous one is dropped. Swapped atomically, as ioctls on one file can run
+ * concurrently.
+ */
+static void qda_session_set_init_mem(struct qda_session *session, struct qda_gem_obj *mem)
+{
+	struct qda_gem_obj *old;
+
+	drm_gem_object_get(&mem->base);
+	old = xchg(&session->init_mem_gem_obj, mem);
+	if (old)
+		drm_gem_object_put(&old->base);
+}
+
+static int qda_fastrpc_invoke(u32 type, void *data, struct qda_session *session)
 {
 	struct qda_dev *qdev = session->qda_dev;
 	struct qda_fastrpc_invoke_ctx *ctx;
@@ -92,12 +107,28 @@ static int qda_fastrpc_invoke(void *data, struct qda_session *session)
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
+	ctx->type = type;
+
 	err = qda_fastrpc_prepare_args(ctx, session, data);
 	if (err)
 		goto out_put;
 
 	err = qda_fastrpc_invoke_common(qdev, ctx);
 
+	/*
+	 * The init memory is the process heap: the DSP keeps using it for as
+	 * long as the process exists. A create that failed after the DSP had
+	 * already mapped the heap must therefore not drop it, so the session
+	 * takes it over whichever way the request went, and a later close
+	 * still issues the release. Only a successful create switches the
+	 * session into the user PD.
+	 */
+	if (type == QDA_FASTRPC_RMID_INIT_CREATE) {
+		qda_session_set_init_mem(session, ctx->init_mem_gem_obj);
+		if (!err)
+			WRITE_ONCE(session->pd, QDA_USER_PD);
+	}
+
 out_put:
 	kref_put(&ctx->refcount, qda_fastrpc_context_free);
 
@@ -114,5 +145,30 @@ static int qda_fastrpc_invoke(void *data, struct qda_session *session)
  */
 int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv)
 {
-	return qda_fastrpc_invoke(data, file_priv->driver_priv);
+	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INVOKE_DYNAMIC, data, file_priv->driver_priv);
+}
+
+/**
+ * qda_ioctl_init_create() - Create a DSP process
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_init_create)
+ * @file_priv: DRM file private data
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, data, file_priv->driver_priv);
+}
+
+/**
+ * qda_release_dsp_process() - Tear down a session's DSP process
+ * @qdev: QDA device structure
+ * @session: Session whose process is released
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_release_dsp_process(struct qda_dev *qdev, struct qda_session *session)
+{
+	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_RELEASE, NULL, session);
 }
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index 3bb9cfd98370..da67f863c03c 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -12,5 +12,6 @@ int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_pr
 int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index 7cf522b42afb..17ff981bc229 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -3,6 +3,7 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/completion.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/rpmsg.h>
@@ -117,12 +118,29 @@ int qda_rpmsg_send_msg(struct qda_dev *qdev, struct qda_msg *msg)
  * qda_rpmsg_wait_for_rsp() - Wait for the DSP to answer an invocation
  * @ctx: FastRPC invocation context
  *
- * Return: 0 once the response arrived, or -ERESTARTSYS if a signal
- * interrupted the wait
+ * An ordinary invocation is interruptible, so a stuck DSP cannot make a
+ * process unkillable. A teardown request tells the DSP to stop using memory
+ * that is released as soon as this returns, so it waits uninterruptibly,
+ * bounded by a timeout rather than by a signal: it issues from the close of
+ * the file, where a killed client already has a fatal signal pending.
+ *
+ * Return: 0 once the response arrived, -ERESTARTSYS if a signal interrupted
+ * an interruptible wait, or -ETIMEDOUT if a teardown request went unanswered
  */
 int qda_rpmsg_wait_for_rsp(struct qda_fastrpc_invoke_ctx *ctx)
 {
-	return wait_for_completion_interruptible(&ctx->work);
+	if (!ctx->is_teardown)
+		return wait_for_completion_interruptible(&ctx->work);
+
+	if (!wait_for_completion_timeout(&ctx->work,
+					 msecs_to_jiffies(QDA_FASTRPC_TEARDOWN_TIMEOUT_MS))) {
+		drm_err_ratelimited(&ctx->qdev->drm_dev,
+				    "Timed out waiting for the DSP to drop session %d state\n",
+				    ctx->session->remote_session_id);
+		return -ETIMEDOUT;
+	}
+
+	return 0;
 }
 
 static int qda_rpmsg_cb(struct rpmsg_device *rpdev, void *data, int len,
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 13a702a28afe..7152d3d62b46 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -16,6 +16,7 @@ extern "C" {
 #define DRM_QDA_GEM_CREATE		0x01
 #define DRM_QDA_GEM_MMAP_OFFSET		0x02
 #define DRM_QDA_REMOTE_INVOKE		0x03
+#define DRM_QDA_REMOTE_SESSION_CREATE	0x04
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -25,6 +26,9 @@ extern "C" {
 					 struct drm_qda_gem_mmap_offset)
 #define DRM_IOCTL_QDA_REMOTE_INVOKE	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_INVOKE, \
 					 struct drm_qda_invoke_args)
+#define DRM_IOCTL_QDA_REMOTE_SESSION_CREATE					\
+	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_SESSION_CREATE,		\
+		 struct drm_qda_init_create)
 
 /* Query type definitions for drm_qda_query */
 #define QDA_QUERY_DSP_NAME		1
@@ -128,6 +132,48 @@ struct drm_qda_invoke_args {
 	__u64 args;
 };
 
+/* Process attribute flags for drm_qda_init_create.attrs */
+#define QDA_INIT_ATTR_UNSIGNED_MODULE	(1U << 3)
+
+/*
+ * Attributes an unprivileged caller may set. Any other bit, including one a
+ * later kernel defines, requires CAP_SYS_ADMIN: the DSP acts on attributes
+ * the kernel does not interpret, some of which select a more privileged
+ * protection domain.
+ */
+#define QDA_INIT_ATTR_UNPRIVILEGED	QDA_INIT_ATTR_UNSIGNED_MODULE
+
+/**
+ * struct drm_qda_init_create - DSP process creation parameters
+ * @filelen: Length of the ELF image in bytes
+ * @filehandle: Handle of the buffer holding the ELF image
+ * @attrs: Process attribute flags
+ * @siglen: Length of the signature data in bytes
+ * @file: Reserved, must be zero
+ *
+ * Creates a process on the DSP for this file to run in. The kernel does not
+ * parse, relocate or execute the image: it hands the buffer named by
+ * @filehandle to the DSP, which enforces its own signing policy.
+ *
+ * @attrs is passed to the DSP, which acts on bits the kernel does not
+ * interpret. Only QDA_INIT_ATTR_UNSIGNED_MODULE may be set without
+ * CAP_SYS_ADMIN, and setting it creates an unsigned process; any other bit,
+ * and a signed process, requires CAP_SYS_ADMIN. Unknown bits are rejected
+ * with -EINVAL rather than forwarded, so a bit a later kernel gives a meaning
+ * to cannot be set by a caller that predates it.
+ *
+ * Creating a process again on the same file replaces the first. The memory
+ * the DSP loaded the image into is the process heap, so it is held for as
+ * long as the process exists and is released when the file is closed.
+ */
+struct drm_qda_init_create {
+	__u32 filelen;
+	__u32 filehandle;
+	__u32 attrs;
+	__u32 siglen;
+	__u64 file;
+};
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.34.1

