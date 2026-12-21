Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DEB606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h/2MTD1H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgpmnmhK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFA2E10F30D;
	Mon, 21 Dec 2026 09:14:44 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A45610F284
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:27 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pqiK3564886
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=; b=h/2MTD1HmY+Q0dmY
 rdnSgEU0/1nIVP6WHVS8S54R4QaUFF5/aoYLYsIUAOWqrInQCREZ8jtssoRsdiNb
 UUHc/DX4HBrXzwZNqQKf0zEIyz9ib7VQJJ+BmP12L5HBizxuwSdorVd2QOmGsfEA
 1e9rjd5OHqDBAHTKBcAkevVYI0bD9+8NSoIglKWEE33Ny4mTxhTiCgK787aF5K4T
 SvnC+MjdHki8I7zTdPSj/qElWvG1xbSNpzQUVH+MwCLuLhL8FZKTgLgV7Jt7vrji
 G7EYFMFFDyNf7OdCNq5yOe+kfnJpcS/Of0b72qYfY9Po0kDjRH7PUAN9Dm+mn3XH
 9W2PfA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rn7k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:26 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e0a705db8dso3599571b3a.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844466; x=1798449266;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
 b=PgpmnmhKanp0oGzkqoVI8tbtxwUq85/gbNpmxMwmth3/gIJam4dOAqtVQQ8bQZJwKJ
 TSLZGwE1YFSx6vrQPci2sTLWYQ4i8/D/e7QTWVYl9tgF9Is6NSpCRppBvGtjerTxEdLb
 XQg0XXnq3gfS/pnfTxSBlV+GLl3ZH86ZNvfY3D5b2RplcgRwnlWao/rDdbUgoyvKBGc9
 GPigb5XUCgjHxmz8ovPseqQ+FKNxfw/+ySBxLxpvcpqZysY7QMHPxmSoPF/eIOsI7dfq
 xs5BbCYIYNK/TKf2HxWZGa+vA0ceSkAWLkIjGu9w4kx+c5b7wfouBJDTGhCs2dYObSdy
 uUcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844466; x=1798449266;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
 b=yNCBrr4Ol1m2rzTsPj5FXvmwqweq7j/ykkK32pjPJ5J4VxV1Sao7rKIDcPOJlNJAV0
 oNNWXSoBBL/QSPzMjzZh+sfnRD4WtE/FYvqypejb0ANhCNXyoXCA4XBSdvr47nlJqIfF
 Slg0oEY8qn2vHh7md3/aC1X+uoMAPx+BUD6QqfKYO2G/5KkVfUBUuKvXBMX6wvPzmDTq
 dIDxhCUulaGYreSnC8jgfvPEHy2/jOjFl7b7QjFLTZYPKSPWNFQBIhJmI/a39F5blFQx
 KLxUIffbmGkG/YawYkHhZ4C0i6ondbKozES86U22rPFrZiWojH/rjzu4nlnCPY1PT3Tu
 2Qjg==
X-Forwarded-Encrypted: i=1;
 AL+hErFT12+bD4yQOSKvqbhSBrajFnS2ojt8J1xVznL2b4nV6zMHw+u6DoYD9GNfywBFCpE3OFKAPtNVmh0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHNFOKGVNTFzRjGq+Lp1hFJzFxgfzk3nLfZ3+Cd3+kXc+a/BvUX
 qppFkz4R9eMpa7AEsoZABh36mghGrx9YfgMxqRUQ/EBnQIF/ZsWHVBCiiZq1e9cVdJ5nk2si6IE
 wYpy6KNxwOpGgiWTJPIVKNojYbP2yZQTjBuN7k404t3zW+lvuvOi9Cu2kKQ4OX8lmDuwwcIg=
X-Gm-Gg: AZFdTZezG1wcuDRBzFGpa9Q/DbmIwIKaGRCYSG0J6wKHlCvHQMBAtyyE3dq6b6GkP64
 4lwEQeFL6cWb3fVclcGKDk5xukVKx3ytKrBdjWJyYhiPOEAOR0L81zwlq2LPHlRqPPYbAyBDWGU
 uMX3k9wVgbIVqQcCZATC1ZXzskgft6yJc/jZDQRFOFvTgOQN2dPYFyAqOuY5AU2SFnk/sPh0W97
 JnT4dcv46wpOmo0YQrlqehAaGHZee05CIpIb66qWjQRNcoVXRHRy5hEKXAc9LiUrU94mwz5rnJa
 VsKQaDlsCr0ceWLP+gBVzKgiYCUFnYsYyhYy9troK7DLk/5KU44m/PjKzX4rYVRrSToHyeh47JP
 tZWIY1Kc38ZFilr6YMLdxo84I6ILuG30H1YU9lCJpitWcqgjvJGv39fdrEazsejGB09ybt/pADW
 iHUZFbz+3N9KfSnKc4QRQAG81i8xO7bk6X6JGk
X-Received: by 2002:a05:6a00:4107:b0:8e0:d480:816 with SMTP id
 d2e1a72fcca58-8f2460ecf93mr4014920b3a.37.1797844465857; 
 Mon, 21 Dec 2026 01:14:25 -0800 (PST)
X-Received: by 2002:a05:6a00:4107:b0:8e0:d480:816 with SMTP id
 d2e1a72fcca58-8f2460ecf93mr4014901b3a.37.1797844465403; 
 Mon, 21 Dec 2026 01:14:25 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:14:25 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 3/9] drm/msm/a6xx: don't leak the SQE vmap in
 a6xx_ucode_check_version()
Date: Mon, 21 Dec 2026 17:11:31 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-3-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX/FheiJwhEUM9
 KSsUlbHr246C0XKobCk3zecBdE1ikIWQzDNLC1/v8FwUHDOXdJ4Kch59p6SgBLMR37wa9MeZUEp
 vukj+i59cHz6jfQj0gOZbloEmHtOsWA=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28edf3 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KQ00_ic-Em7Di-wmm10A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: GalEIzmwLeZRaaexkl-LlQ9JCyXI1Ajp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX5a/QywPpdyDO
 zpgeN1peKHctk+zSMJlz/HHcH5qL38VcKzs57miMk5Bqvp1kMgdhjkfNsNgPFN/kj9kb3bnronl
 +9l/yYE6U8iEXRf8qv+XXIL7QbuS59kjaODdXbmRFpbPo4EnCLiA4wpBFwJxJoWmMcQXkiDqpFg
 HfVCXqYNGNmOWrx3/ZIi6KmagEdYf8Q55846zA2Ey+UGB3SQDf2V+25JGTuWRaaSKnjHRCoGyuK
 JYPSK2D+NAqF0eTPvR9Kqx+XkrucenQ+0ZiSzRW2V2F2BoeXFFsBT+GAXc70e4t2T+WittpHFVr
 B+hGg8KCTK5NoVY7gh/Tv5ip7tMsw2MhN3oNyOU2VtsopNzNufRfXyIU6O1FX1g+/GURriHsb0e
 ZGS06zBrl2t8TbePzr7xE4kMRXQIN8TdmXJh/uehqYsMrzaVRM9bfaRU6m45bb/BPGLOGO/5jeI
 rZ2ujxo8mLJmt3cPhbQ==
X-Proofpoint-GUID: GalEIzmwLeZRaaexkl-LlQ9JCyXI1Ajp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025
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

a6xx_ucode_check_version() maps the SQE firmware BO with
msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
still vmapped, and freeing it warns:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Go through the common exit path instead.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..f04bb03ed7d6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1001,8 +1001,11 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
 		return false;
 
 	/* A7xx is safe! */
-	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
-		return true;
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) ||
+	    adreno_is_a8xx(adreno_gpu)) {
+		ret = true;
+		goto out;
+	}
 
 	/*
 	 * Targets up to a640 (a618, a630 and a640) need to check for a

-- 
2.43.0
