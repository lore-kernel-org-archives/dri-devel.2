Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02AF606A327
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IAKhT7mc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgS/LnyT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46CE11125FE;
	Wed,  9 Dec 2026 19:26:31 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 737FD1125FA
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:26:19 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9IfCPG008777
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 19:26:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=oR5QqeePKOs
 UJv2rELItWrQEZPCtOmE2QZKBghNtt4g=; b=IAKhT7mcDaanM4mV5IA7CpPaM3B
 m2L9E4yHwcewKl3kKdVb/ehZpFFNy/jMmH/8dNZkjIWE1cQT/UXjOkK6gAxgfgM3
 iDIBQaLUB1+sSKJe8JitB92G7DRU0V5WAxGUmWPlb7zgpjuozAMW/OCK3WG9SHWG
 G1iFleo0ef2HXQ3Tih8kqjWOii7c+16NEwIn/4zSII3C2iKmR/9c8UJ4No60FDOn
 fCcTEgdmy1MBGKndOWt4uTzRXybaa5Vxpq8tBoYsIEQtJ+1VQQxrOmuEA2FpbmuF
 jBco/duqKKkUOvsK4oAVFUEBRL6NOewJnedQNzjC/rrOAPDjYmNzAt6Sr3Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg005m9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 19:26:18 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b5c5797c3eso1286700a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 11:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796844377; x=1797449177;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oR5QqeePKOsUJv2rELItWrQEZPCtOmE2QZKBghNtt4g=;
 b=JgS/LnyTf8tv7C5M7LWCckrGpfd6T2xWE1cgM9BTum27fz6ikMrCz1JV6cPNd+gjZH
 X3JuhNklp5uPk0lPETrjIqLy6DGXbW7Z8pyCeMD8eU5UFBhI3TfpjFbX/CiN2s4Okfb+
 BbRE2z4eOyNzexHtADWP1x7j2gQ2RYCWpzHJQc6+DJg/WIgD3Fc7estvJ53QS7pT4hF9
 4iFeyV6rty6MLw0OmHwuwfm5Jnd8XokvwoRWq8Qf/I0PmN85uQjAVmAKaRUlQ6d9wwkT
 xnM8YCNsNEQNI4zjZzNvbXFUhuM2ZjuNMaK0DaRmGokRY3IFWMesZwamE1yPT2qSXd55
 Bmzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844377; x=1797449177;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oR5QqeePKOsUJv2rELItWrQEZPCtOmE2QZKBghNtt4g=;
 b=Zh1V9Q61/CEqQgkCePnMw75IOs7YQQjLD/9Y8P0TScu9PMf8GOAxbBJLlkKX9uQte4
 sk0QpIh+4sgHP2iAQpXjOg9Zipo7zTTQGfOVHNaPeYKW+1Oc4UXpXQZYX0Rr9QcFWcis
 ZJIo3AAWG68EGmhI0h+BJisljA/KZ8fn/2bVgNiEAhaO22q4dSWavnlxLDE6nKgi5s+o
 8fwO1HZPhjW4zh2qc6hOpnFDWvleeOLbmeqwZhfwN5F8PXoLHZ2R/1L7zZ+Bvee9+eP2
 mMPZeg8/i7mRmD9sOyf3hvU/k6mepe1x4TOzZdh5dENuSENc7tuQRkdlScF+GVoabd3W
 AQaA==
X-Forwarded-Encrypted: i=1;
 AL+hErHGYXmpU8/zDCXPFlVqiUGOlVzehy9S182NMCM5zWMJl50keIH5R3jcz7XDFvH5YKKadJX7thJ2Jgc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uElcPE7mAmsP8jWwgOZG8CqBP9NPuyHy6s/rBZ5dSWOJ5rTsT87
 FjdVrLv2mDn/FmDUbNY+a8l/dM67+29ytlzmOzq+0kshtWuksj7yRW9okiflqAtW+C/ylI96Twa
 iX435WogkmIxfDQ25+r1FmgBHbHBGZcV93M5bVwTzfO1KHozHHxN2X+EC2GsliqjYn+Dk5V0=
X-Gm-Gg: AZFdTZe6eo69CWpR9qYeyLewdZVHZPMcw6sH0dOEc21j5N05kElTAjzhK1yOJ7NgH/8
 ozsGpwDcyXEyYsc7qKJ+ZDM9YBhGtbqEc7umoXAmCy/3qLNQVVrs7ccuUBg9dawb0hLkkWQ1hiB
 7upS9Q/WlzFCTpa5lmsMnoTt6bzpfBCRVGBavH/P4z2OfgMPxshRMQmPj9kZbhlXYhGdQLTDoIF
 9iyEDSaOCKFqMYSqWdQrt3C50oUETzgYHj9/HHOtBlSu8lOUawPJ0DOqB2ylZvNcQGdctT1ojvN
 UgKcMviu6wxYC5OQpwAnXXxwEBuZcRyJLSmkLZr+Pwh/n2PIhUPjSgU1WzRofCHth1BEccDfPtR
 wf5YJ2Qd2VrNUVsf7H6wQWeSlWXQsNMxM0Tpmkv6zVZ9AD7UtiwKN6V6DyCACmpVYOlfylaoI+D
 s9
X-Received: by 2002:a17:90a:da8b:b0:3b4:22d:e078 with SMTP id
 98e67ed59e1d1-3b86f0eb7fbmr4090326a91.1.1796844376789; 
 Wed, 09 Dec 2026 11:26:16 -0800 (PST)
X-Received: by 2002:a17:90a:da8b:b0:3b4:22d:e078 with SMTP id
 98e67ed59e1d1-3b86f0eb7fbmr4090301a91.1.1796844376256; 
 Wed, 09 Dec 2026 11:26:16 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 11:26:15 -0800 (PST)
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
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 7/9] wifi: ath12k: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:49 +0530
Message-ID: <20261209192451.2978605-8-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: DtwTvY5uNQSBed0pR70nvoQH40NLJ_28
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX75l/VyHzqu0l
 4Gzb9qh+TyqA7jR44E+yHUUshVrr0XlSiGe4HOEpxFZhe+QllVJlDkIHohZRE/jjcIKBGz9QtL6
 ZmPATkTifOzEoDYvifuU45y/67bssepdUu8oyfCOQKN7bzeqGZWw8wwI7aQkOPWHTFMRwD4zDwK
 eRa+T4G/oAd89ozlABXVuXS7jK0NbJUbUUEFtiZKo4Zb6gvEkMNjDzJWOl8VNe0bN3kdyD0q2G6
 UTzZGOL+BbZiB7Mv3LPxJ6BtS7uc0ziYIclHzN5wEOku6+Mitf32PPVe4J8coISIj5cKjmmfZfA
 2ZtFfZo5H7IFH8Fs9fI7Vk/3Xv8GI2bwO3ctNoo5cQzkzvbITZTcwTZQ0A9dYSuCnckM35HNm10
 nTNvectwEU+z4rEQIlKqagqvGeSBFRoQbW66v2BFVADv6qiZC96Yh4vJkbNhcBxLQ1+p2k4I+jZ
 eY3vE+vbz7gpWop2/PA==
X-Proofpoint-ORIG-GUID: DtwTvY5uNQSBed0pR70nvoQH40NLJ_28
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX9vMyPVIFGZV/
 cdZz3Kc3a7Fe2+yQm2R+O7jPzJnfZ+HjUN/mFxMcV4XtFx8m79CxYOn7MATs4j7Ahouf6c/rY02
 ChgKyl71udVHp8h/MTbHr7JNQeL1r4o=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b19ab5a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=tFPd4D2tFowRDCwbfnIA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073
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

ath12k_ahb_power_up() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. Later it calls qcom_pas_auth_and_reset() for
TrustZone authentication, which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Replace qcom_mdt_load() with qcom_pas_context_init() +
qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset() with
qcom_pas_prepare_and_auth_reset(), using a stack-allocated struct
qcom_pas_context in ath12k_ahb_power_up(). The non-scm_auth path
retains qcom_mdt_load_no_init() with the caller-provided mem_region.

Apply the same pattern to ath12k_ahb_load_auth_shared_fw() for
consistency.

Acked-by: Jeff Johnson <jjohnson@kernel.org>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/ahb.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless/ath/ath12k/ahb.c
index 8a3919675134..75d3141f968f 100644
--- a/drivers/net/wireless/ath/ath12k/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/ahb.c
@@ -418,6 +418,7 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 	struct ath12k_ahb_rproc_info *rproc_info = ab_ahb->rproc_info;
 	char fw_name[ATH12K_USERPD_FW_NAME_LEN];
 	char fw2_name[ATH12K_USERPD_FW_NAME_LEN];
+	struct qcom_pas_context ctx;
 	struct device *dev = ab->dev;
 	const struct firmware *fw, *fw2;
 	unsigned long time_left;
@@ -451,14 +452,15 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 		ATH12K_AHB_UPD_SWID;
 
 	/* Load FW image to a reserved memory location */
-	if (ab_ahb->scm_auth_enabled)
-		ret = qcom_mdt_load(dev, fw, fw_name, pasid, rproc_info->mem_region,
-				    rproc_info->mem_phys, rproc_info->mem_size,
-				    NULL);
-	else
+	if (ab_ahb->scm_auth_enabled) {
+		qcom_pas_context_init(&ctx, dev, pasid,
+				      rproc_info->mem_phys, rproc_info->mem_size);
+		ret = qcom_mdt_pas_load(&ctx, fw, fw_name, NULL);
+	} else {
 		ret = qcom_mdt_load_no_init(dev, fw, fw_name, rproc_info->mem_region,
 					    rproc_info->mem_phys, rproc_info->mem_size,
 					    NULL);
+	}
 	if (ret) {
 		ath12k_err(ab, "Failed to load MDT segments: %d\n", ret);
 		goto err_fw;
@@ -492,7 +494,7 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 
 	if (ab_ahb->scm_auth_enabled) {
 		/* Authenticate FW image using peripheral ID */
-		ret = qcom_pas_auth_and_reset(pasid);
+		ret = qcom_pas_prepare_and_auth_reset(&ctx);
 		if (ret) {
 			ath12k_err(ab, "failed to boot the remote processor %d\n", ret);
 			goto err_fw2;
@@ -1056,6 +1058,7 @@ static int ath12k_ahb_load_auth_shared_fw(struct ath12k_base *ab,
 					  struct ath12k_ahb_rproc_info *rproc_info,
 					  const char *fw_name, u32 pasid)
 {
+	struct qcom_pas_context ctx;
 	int ret;
 
 	const struct firmware *fw __free(firmware) = NULL;
@@ -1074,14 +1077,16 @@ static int ath12k_ahb_load_auth_shared_fw(struct ath12k_base *ab,
 	ath12k_dbg(ab, ATH12K_DBG_AHB, "loading firmware %s, size %zd\n", fw_name,
 		   fw->size);
 
-	ret = qcom_mdt_load(ab->dev, fw, fw_name, pasid, rproc_info->mem_region,
-			    rproc_info->mem_phys, rproc_info->mem_size, NULL);
+	qcom_pas_context_init(&ctx, ab->dev, pasid,
+			      rproc_info->mem_phys, rproc_info->mem_size);
+
+	ret = qcom_mdt_pas_load(&ctx, fw, fw_name, NULL);
 	if (ret) {
 		ath12k_err(ab, "failed to load RO firmware %s: %d\n", fw_name, ret);
 		return ret;
 	}
 
-	ret = qcom_pas_auth_and_reset(pasid);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
 	if (ret)
 		ath12k_err(ab, "failed to authenticate and boot shared firmware: %d\n",
 			   ret);
-- 
2.56.1

