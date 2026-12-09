Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D88D606A339
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p49g7ZSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVPA2P8z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 945CD1125EE;
	Wed,  9 Dec 2026 19:26:01 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41AD51125ED
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:25:50 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9J57tL1658565
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 19:25:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=qC2Ve+aFDHr
 CUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=; b=p49g7ZSbIju1rW6Nk4BU33zIoOB
 ovlzXgEi5b5zrkU9/eyar3fFKhw5b61awP7evkRlw7C/S5/8y4FLhJrHZPEjTkYY
 iU5o8LlvFzDwHeWlBFaEk1STgAdZUKQZCh8OzB1Yy8q6b8NR5Y4SKM+E89i6cWrY
 OB/zdx15wQf9A/fkBEr2aJdw8nQpclit4637TzFSrbeERHSoFuSThZfzQOBTZPP7
 FM9l7rKUAee/v1cjduu4ITkN9kXL58U0MKjJV4B10KqPzJnkNEpAu8mnEgCZbTLl
 gABgdQnbrNU/EwBowGoRlf1Y3hMdUiXS7CEMUMMK+8KUFS85Yo4NZaxKDMg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv9gs0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 19:25:49 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e052d513b9so944067b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 11:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796844348; x=1797449148;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
 b=MVPA2P8zaI9VBdRSdbtv2kZznqjtHWK2jj7rJdhKHsuVcgpMlWURUM2Wyssve0Ym4U
 d6b8aifb4RJtIYyju5RuA6dHgq/Uue96I3LesuEn8Lk4dmbkC3SNV7wWNTmNuSR2GnzV
 LkxDvX3EOso1snqROwO3gYQ5a4E5qrJ1qpICo3VRQ0dF0EWHR9yp498Dgl5cq0Czmr9L
 nLz5mwJ5VgE1wiVfpc5fpzWabCEQ8/9KuP0m/M9FQsffb2piCye+bKXKd3snrKt5aeHq
 bVKiOJ95JiwCbBoX49yhR085kLRia1M2FAlgKgeEwx68bTvR69tzqY2iU4YBizeVdSJN
 +/FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844348; x=1797449148;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
 b=Wtt1oy0lqLns3tsxIaCWkqJRoF7TMSp3zQ9w+694A+ErOfoPyoehuLyRkfvWa2QXSg
 4FEeLIsdFztPPS8mOSZ0AuvuhstWXUNTyXQJHK+7O5sSb7V3XijGkk//KsyKPdA/cH+V
 vJpntNqYNUmOTUucq1bhFPK1GGiblmxb24XTRPSADgDajeFjE0TBTA3u/2gucox9iyJf
 PprPlesn0cggKu0lihndMb6NVvNYgjXauRyVR5mxkUelJkbGEr8+/fvR86Bx7bp6mAsU
 eFu2CW5emOfTTA/ARSFQi4JPPq4FlKQQdKiMIjbeCFRiZRY3R66eSMJgoA8oiqrWy7Fr
 v7UA==
X-Forwarded-Encrypted: i=1;
 AL+hErGW1t3oE3WbAtq+ob++LHBaNNasGJZQy+vnyC8jsxJUbUZEhoS7jhwGXtw2fqyJiPPHQQfz8EEwdD4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGOsQJ8MhKT0vlPQr83FIdOtbSsPkyD/ePC3t9bOxzccN4e+Mnj
 2adFnnOPFegDi+pyE5k+8YGIA+7hvikoESs+n1Mabq7O6N0ouxZTQu4p+epUsYTB4RaqAvtzMpn
 f8UsLbtzHKZvAE5WEzaHopMshOfXhqSpvvyTV5AlgyuXZaZGW/sa7n0n0W7HbPxvVw5rLAgg=
X-Gm-Gg: AZFdTZchc8g8gBW0Ky9vdYJbHYyS9sESiDw9j3iQjGODwqRp83NI60+SXnRQcw01ZvU
 JSnOV2smkX9BpJkpwhflF8zpqiuhO7JdwzV+EhLtxJN0cGRkKFzSDig7ytxbwgk9qMrE/vFbqC5
 ey2qqK8MvZ/Oiop7Dz94bxfMPN+9xKrSfgb8M38fvnMKBUeCX0nLa+jJaqGiktHuMNECUOBA7X/
 nqWZ0tKnJxnkkWGEKjUH0FUUNkFh2DI6zDxuSaZ0f+uziLtb+BVg7xBWJalkBiI39mG042yvc5r
 VKbCFHOE0UeRHaqeDEok+9ZKM5JMmkz6vxLea+SdR740zCvYx/AHFNixW5PZe4h8ckoslgP3fSH
 MuolzvM9XBifl4TGiteIWCihVNyJShM3HkuXOOCHanX+0jci+A1AYUCT7Q16qIBxw1sfwNBXdJ1
 7G
X-Received: by 2002:a17:90b:1652:b0:3ab:189b:6981 with SMTP id
 98e67ed59e1d1-3b86f35ed02mr3924120a91.48.1796844347700; 
 Wed, 09 Dec 2026 11:25:47 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3ab:189b:6981 with SMTP id
 98e67ed59e1d1-3b86f35ed02mr3924096a91.48.1796844347156; 
 Wed, 09 Dec 2026 11:25:47 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 11:25:46 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 "Bryan O'Donoghue" <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 4/9] media: iris: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:46 +0530
Message-ID: <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX8JwBY9hpqXk3
 c3Q+cBwzA0aDEqvihJ6woQjyTEoZy6kyy478YKPLtn1RHBOWmkkrUv/mCM1GDrqkrfX/NhGxlmv
 yeidqS2bxJFhyTofVyhOacVQq5fZURk=
X-Proofpoint-ORIG-GUID: soCn4k6emCHPmaJNC7wTB07IBlxmPfzZ
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19ab3d cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=0taKFLn-hLWpjNWZEgwA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: soCn4k6emCHPmaJNC7wTB07IBlxmPfzZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1h95VPMOUjqD
 iF7XvZgQUGhQetGVvM1Ex+8PLm6jj3Eq9/DdBV+v3GxJ52yWQ98Q4vEQNPrsTuZ8tzJ2ffIShvy
 5yBSr5zY//vXFKCJBeq7vh2RntMmUd5JXiw3Qrb/XrF6ScJu8shUAIj/ELLV7RqjJ0rqXRKJLlw
 toAk0LcTmn6df9WoS0x6dRicrBFJ1QTZ9gldrKFh1TkenLBMH2bRmedwEwM27O4/9fwKC2UtUpA
 AyFP2gu8RpyNj4t63JnM5vU7rpEFDh9wBJZP4nAKTZ4jTLaqphJ2T3QdxPROCyMRJjlt95igKVl
 QLkdA+HJ4NTVfy3n0h7FKG6sGpCr+oneOBR1FdROPmDLvEc5HTlpxU3yCLa0tKYNzOmQPs65bsX
 M588KDLimTPROBbKiIrXQYTH0jbvfXKvxVEGUYjGb1cjx3tUkQsb+Sget6b/bRtJCi2Y+DS8WJf
 aXSINAKLyUP8z+9g3QQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iris_load_fw_to_memory() calls qcom_mdt_load(), which bundles
metadata initialization, memory setup, and segment loading into a
single API that does not expose a PAS context.  iris_fw_load()
calls qcom_pas_auth_and_reset() for TrustZone authentication,
which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with
a PAS context and can handle everything qcom_mdt_load() provides,
along with additional functionality such as shmbridge creation
and retrieving memory from the shmbridge buffer when the same
remote processor needs to run while Linux runs at EL2.

Embed a struct qcom_pas_context directly in struct iris_core and
initialize it with qcom_pas_context_init() inside
iris_load_fw_to_memory() on each call.  Replace qcom_mdt_load()
with qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset()
with qcom_pas_prepare_and_auth_reset().  The
iris_detect_firmware() scan retains a separate memremap window
after qcom_mdt_pas_load() completes, since it needs to read back
the loaded image data.

Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.h     | 3 +++
 drivers/media/platform/qcom/iris/iris_firmware.c | 9 +++++----
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf652bf39..01d1e4377812 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -9,6 +9,7 @@
 #include <linux/types.h>
 #include <linux/dma-mapping.h>
 #include <linux/pm_domain.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <media/v4l2-device.h>
 
 #include "iris_hfi_common.h"
@@ -82,6 +83,7 @@ struct qcom_ubwc_cfg_data;
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
  * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
  * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
+ * @pas_ctx: PAS context for firmware authentication
  */
 
 struct iris_core {
@@ -129,6 +131,7 @@ struct iris_core {
 	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
 	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
 	struct dma_iova_state			*iova_state;
+	struct qcom_pas_context			pas_ctx;
 };
 
 int iris_core_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
index 16e19c65c7ba..b0f07a9e5a05 100644
--- a/drivers/media/platform/qcom/iris/iris_firmware.c
+++ b/drivers/media/platform/qcom/iris/iris_firmware.c
@@ -200,6 +200,9 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 		goto err_release_fw;
 	}
 
+	qcom_pas_context_init(&core->pas_ctx, dev, IRIS_PAS_ID, mem_phys,
+			      res_size);
+
 	mem_virt = memremap(mem_phys, res_size, MEMREMAP_WC);
 	if (!mem_virt) {
 		ret = -ENOMEM;
@@ -208,9 +211,7 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 
 	memset(mem_virt, 0, res_size);
 
-	ret = qcom_mdt_load(dev, firmware, fw_name,
-			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
-
+	ret = qcom_mdt_pas_load(&core->pas_ctx, firmware, fw_name, NULL);
 	if (!ret)
 		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
 
@@ -232,7 +233,7 @@ int iris_fw_load(struct iris_core *core)
 		return ret;
 	}
 
-	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
+	ret = qcom_pas_prepare_and_auth_reset(&core->pas_ctx);
 	if (ret)  {
 		dev_err(core->dev, "auth and reset failed: %d\n", ret);
 		return ret;
-- 
2.56.1

