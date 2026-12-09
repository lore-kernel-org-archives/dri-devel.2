Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8699606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVQNlW8q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIA2dSrH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 476D21125DB;
	Wed,  9 Dec 2026 19:25:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 632631125DB
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:25:31 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9GWdDW1063573
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 19:25:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=9J0xFFKYLz5
 2QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=; b=JVQNlW8qRJKZoVNGOgxl1K3zfOq
 OswQV0P4TTHH2pBU/579kxcSJepTNPqz2ipfmSWgg66jYWHS5LLE0ilNXeUtUTbq
 Y8MsbdphHg9ewKPnKgrW5Jt1uPXym9L+SDYj5xnCUA4aI7xQmSPmxIalPmDtTybM
 569btF7ll1EZlHljziKnJffvFCqhXSxxXpYMPHwsRN5zz8UeMFRv98XohB6h5wk3
 bYoOWsKLj8v6FZdWxsIVnC/e0t1mpWxCkOg5jukh8aBaGOMqoLaXKS6vB29x08xR
 3ONHxt5c9pF6X6mC6caaLqBTspnxCY1yolxX/H/PIFOmRVuvA4GHACUPhyQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqtd53-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 19:25:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b42c3dba96so695495a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 11:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796844329; x=1797449129;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
 b=jIA2dSrHNJ1q/e+TynHe9muhthAdvcNxGxN9w//J/cOJfu3Yy7ir3CdZzoM+XoDZ2q
 tA3co9Zz+7vmNYWdql+DpPi+XXd0Z1cm7AC1VRuI1jLw+9AFs0q18JJIFiTGp0mEooDl
 slUBM+vGx2SKmrljTv5gwbNFwjO271M9NW6D20503oaJBe83HjJbHebzZKiOroNlo0RX
 //CA6MwPW3Ht7pfe78iqNBroGNdS/9+EfBGhTzcL/n1kmKD652nW1YzaqnY/1BjaZp7s
 SmBc1RqSvwNTg8tGU9vjSGXp93teaPsYAix+B4jkEgiel5NBEpYQxB/+PJ66PX1WIxEE
 lTng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844329; x=1797449129;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
 b=mgMBCeVJ0ixOS08oh4M8nJ2ikpaYWfqTw+WZLDeherhcqEGVzhzcIctZNl9xch2poq
 pb0G4pOYDvc3mgjcbfsZLKa0p+JYaxMpg8CmgwaI2McEQi9tRvN+56HU8nBE7TrePbOK
 PbNkqpahCyg2BiibiK9PFWAIBSUSluxSxunEylNqswrovu4UkSGgbTAk4SLtFILJ/BsY
 3JVsj8mjIAy9zy253UJfwUZkeRsg+OIzTw/nl78HSYMOiLO1Y1pQjaUjsMrgmmb86qXA
 SYZ5l1zP3coFMuhm9lryZFYWPw864xkLra0ZnqGVjbehKQRrrKjiznbSWaSpmxzAv/24
 9+jQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHP1C7QyY+AgpkfoIqpdftaJDwbwZbCR2HsvI9i36UfHN3VPCxFdN4/CpIT9eUdSnoEzNikbDE2EpY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH7DToZz2R6OOzPtDJxaOqAp+hJf7FFwGtgnckYnTMT8lHHa4yq
 O6jKFhv1yutChvjqV9qK33pMKITNBQaaB1p7ed1DPw7cqGZ+bh6V/Kgn7eeecjMqbNVyyZk7cFn
 Tzpqe66UqfNaTfu/sJChPsMkXFevOXXQt8l9qejsrxRyJWJ68sAPilyIT5iDXkAQuGfhhs38=
X-Gm-Gg: AZFdTZeUrkOU4vz6GGBcyk7zJ4iKZ0nPlMLg2BAHsABBsvXsk7otYJRnL++c2BoqOD0
 JzYCuCEfcRBLpbdH5+fh3Ftd+gn0zBBI16xSpajdgPwN8Zu0WJnyXDfbbg6Hcpww1yYUl4JGBlz
 RHFoPAVcGjAsyBckKB/khxS3Mi4/mvLAtDunuCw+Epsv56h6281bJz1SoZlaJiFhftkP5vDgHjh
 9dLJkiVZBtRfEnjT829VUD9EgfOeLtLQqQpCbRr1aI7P5xjUnM+Ah+qNbPPAgwuNdW7p0rqvWMS
 tiIvWFBCnPxESLmhBTxFZ9SezAoOPicrWLKAXcJ+NwkdbaOtG/NDjd9fi93yHtFalYweaWS6oNr
 qAc/BDPeRtNKauBzrVufEMknSo365RZ0TUwqLRsKqXLRLpP/xduz4tHJPxrDQ9nbplUW4gnbS8L
 aJ
X-Received: by 2002:a17:90a:e7c1:b0:3b1:bdc8:c32b with SMTP id
 98e67ed59e1d1-3b86f4f9603mr4499553a91.53.1796844328806; 
 Wed, 09 Dec 2026 11:25:28 -0800 (PST)
X-Received: by 2002:a17:90a:e7c1:b0:3b1:bdc8:c32b with SMTP id
 98e67ed59e1d1-3b86f4f9603mr4499524a91.53.1796844328368; 
 Wed, 09 Dec 2026 11:25:28 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 11:25:28 -0800 (PST)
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
Subject: [PATCH v4 2/9] remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load()
 and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:44 +0530
Message-ID: <20261209192451.2978605-3-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19ab2a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=BENypEIf3hN4rM3MEzYA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX8fMWexNWw5ck
 xM3X2ZoO1lE10gG7g4ytcuSfDlyhvNxk4xHujY7tsUCFgspM8oN3NO6e34vji0snuiZbl1yqAsd
 R8sWW0aSuBdt19ufIfw5oKlLRBViflw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX3MU2yA/gAZri
 7I0xOrI0JmqB4wnGTvZ9AfOCfAGPyF6VOOLUh1YufLqGM+QQVPXffVH2Fo3IMZRTwQ17s6H1VGp
 s9LJFj3p3OGURU7RT5l5xAQi6zwJXlcHW8Vl1XOZYzPGmWjEo/b0McYGDEJnCRC2apoMkvs63bC
 bTkts7pUG3HeGjaH3pYo25W929yNSMDC6cNDbSbzcrp8hzdb/7niRXc2sotNKw/ljPZ5z6+cQYG
 vm0VA5KAaHa9TCiU2PzhfBo7xxL6v9roU2Qc2oVSg5nSiDDjnObA9JbdDiVj45PGvy6oVtXbyfc
 Aq3SPwrrjBK6hXYkf0lVdU2wRO37N8j5ALPcLD0LvxhbMec0D8Z6ThmWt7oYfIUH5rghfs6R0z1
 9G39R7oj26XavVKe0HKjEkQR49lggchPARBFXncZkUYeqjD79c1cxl1B7OnxUlwa0+qM7ihZ6lT
 Sy5PAbwGC14/rq93GUg==
X-Proofpoint-ORIG-GUID: HzDv3fk_oa4pr1Ex5evDq6iQSgupDAQO
X-Proofpoint-GUID: HzDv3fk_oa4pr1Ex5evDq6iQSgupDAQO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

wcnss_load() calls qcom_mdt_load(), which bundles metadata init,
memory setup, and segment loading into a single API that does not
expose a PAS context, and wcnss_start() calls
qcom_pas_auth_and_reset() for TrustZone authentication, which is
the intended behaviour. However, a new qcom_mdt_pas_load() has
recently been introduced that works with a PAS context and can
handle everything qcom_mdt_load() provides, along with additional
functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to
run while Linux runs at EL2.

Allocate a qcom_pas_context in wcnss_probe() via
devm_qcom_pas_context_alloc() and store it in struct qcom_wcnss.
Replace qcom_mdt_load() with qcom_mdt_pas_load() in wcnss_load()
and replace qcom_pas_auth_and_reset() with
qcom_pas_prepare_and_auth_reset() in wcnss_start(). The existing
devm_ioremap_wc() mapping is retained for wcnss_da_to_va()
address translation.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_wcnss.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/remoteproc/qcom_wcnss.c b/drivers/remoteproc/qcom_wcnss.c
index 02f38fe29f20..840fa67a6928 100644
--- a/drivers/remoteproc/qcom_wcnss.c
+++ b/drivers/remoteproc/qcom_wcnss.c
@@ -96,6 +96,7 @@ struct qcom_wcnss {
 	phys_addr_t mem_reloc;
 	void __iomem *mem_region;
 	size_t mem_size;
+	struct qcom_pas_context *pas_ctx;
 
 	struct qcom_rproc_subdev smd_subdev;
 	struct qcom_sysmon *sysmon;
@@ -157,9 +158,7 @@ static int wcnss_load(struct rproc *rproc, const struct firmware *fw)
 	struct qcom_wcnss *wcnss = rproc->priv;
 	int ret;
 
-	ret = qcom_mdt_load(wcnss->dev, fw, rproc->firmware, WCNSS_PAS_ID,
-			    (__force void *)wcnss->mem_region, wcnss->mem_phys,
-			    wcnss->mem_size, &wcnss->mem_reloc);
+	ret = qcom_mdt_pas_load(wcnss->pas_ctx, fw, rproc->firmware, &wcnss->mem_reloc);
 	if (ret)
 		return ret;
 
@@ -257,7 +256,7 @@ static int wcnss_start(struct rproc *rproc)
 	wcnss_indicate_nv_download(wcnss);
 	wcnss_configure_iris(wcnss);
 
-	ret = qcom_pas_auth_and_reset(WCNSS_PAS_ID);
+	ret = qcom_pas_prepare_and_auth_reset(wcnss->pas_ctx);
 	if (ret) {
 		dev_err(wcnss->dev,
 			"failed to authenticate image and release reset\n");
@@ -599,6 +598,11 @@ static int wcnss_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	wcnss->pas_ctx = devm_qcom_pas_context_alloc(wcnss->dev, WCNSS_PAS_ID,
+						     wcnss->mem_phys, wcnss->mem_size);
+	if (IS_ERR(wcnss->pas_ctx))
+		return PTR_ERR(wcnss->pas_ctx);
+
 	wcnss->pmu_cfg = mmio + data->pmu_offset;
 	wcnss->spare_out = mmio + data->spare_offset;
 
-- 
2.56.1

