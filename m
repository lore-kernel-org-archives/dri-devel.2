Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0636606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WxnceleD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gt1S2aii
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EEC010FC5F;
	Tue, 15 Dec 2026 08:22:04 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E67710FC59
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:53 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3G9JD4125761
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=; b=WxnceleDwX0twWHj
 ltiBdwss7e3r6J8lMiCg5IWrv1KQ7gjLV8ibyvdm2E3XcansHI5HTV/w3ftvt9fc
 /qcMjxnmuc4ZHrtvsjL1mGHOuh+HP84TyONNjkjNMkI5r+ro33NmJr9LIdRFXpA7
 QP0L1YmAD+osgDN0xPj/d2yF0dscDmsqCQOQIer9na54oHJo2QJrKx4dfryXf1lz
 Y/l7L4iqGxHNvza/AAczs3Ka1OKL73wvgsz4kjuyLYAFUgXE1NJoRCH1yB7NFdjG
 u6iWPUBZqPk3vQNKIN/NP/FUySqcqDBA3YgrPXqvO4pbbWGh0FCdfsa0jAEymD//
 KBmolw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1ksy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:52 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3425098ae4bso1056376eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797322912; x=1797927712;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=;
 b=gt1S2aiixMqndDB/wBMKlkeL0WXHICijgL78MJPm5G+9GXVuWICpiVW9CJMinLVN08
 NL+uaZo+76hLthrExgTPx5JZ15zodGcA4P2N2Q3t85XR5eruYLdCW80xVFXyVLEF92fv
 fvUMUMWGNahBL6Fc7PknG0BWj0VgN5sikEXJg5kuVCrDrR6NkyytfXXxAE1MWq2DDIJY
 eulGuR3sxow2BepqqqBaDR9Iv8keT46FcythQt3WmynGg7Nbl78uljFt1mshQttjIiXT
 MC7c66bnlyx40uyqkY5HuFjhbAE+glQ05pkkke7BV5Qyb9pfmgMZ/XOBQKk0vNJmYTiE
 QtjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797322912; x=1797927712;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=;
 b=qeBCnSHZ5Us5BkssG13bYPd8XmOW2WfGinZoUVAAK8b+tKppJLyaw6P9Gen07onxG/
 p9K0eRQvEnrh6TzoPeVycvFkRopQ9pJqE7MsKh+1oj1BQXb9BBT5JsklN1OgijzkAdYh
 vTM/degMabtpCGe3LYnyxaz8JbvXZH4Pz2romogt9ZNIKQ40is3BU4QWcGlFii53zrfL
 zIhlW6A6irqtNsjpTFaq4TfVSAh+whHh+d0gc8DtuQ89n6xHh3vat3t9Hr/wSN9Pqpr5
 YZEejezgTTswffJynix6Xi9fmDbNRTzKYfHLjNWkRmBIYwtO+ApaD9wImlNzL8f6rxYM
 FJFw==
X-Forwarded-Encrypted: i=1;
 AL+hErF3zLqb6BzJXQ/Wp3GkQkRirH0TlDLtRyWedDAhWzqtLel1Q34l0S5NDITyxXvECFxv4jBsKHXhJ+Y=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+gG1xixyuuSMR/C1doEgKZR9fCfNqQupD5tyTLwKnRnRDV6DFz
 7c73LbZ9aYW1G5ECLaNd9wwB35IGlHq7slmUcQbMAU9NLF5kLJx13TMwxlhHnSIOMt+09gTjHYf
 8VXmWk63nd2E+CxZkRUFl2NdjDtlx5xID+nmXXpbo5DXRvgX0K7a98fc1AFJNquPFO/u2aXI=
X-Gm-Gg: AZFdTZehf3WaK74VcfV75KWCkuLUB0/q7zXgqrC9BFdDS5DHJuPK3tjoB8P4eWrRe9Y
 U/nU4ziGKyGSCGfWVfteHv+Wj6WhkS5l7j6MpQfwcMe6WI9X2hTeYld1fS9qO3JnuGH+BvsHLIm
 xn+fGC6A6sOQ1xAz0vZwHca+otzq4NpyNGDmVxTezLD9mcORxH1rZfm1/+CHrg3+CU5p0yB4sHi
 1Pft9eHxHUE5CRlFnjVDYVJWQTDsOFamqPkuBJAaZARLZ57r/JneBMtad+GRto44OQHbeSFtxkI
 OG9XlkgTDa8v/qgWQwMoXB8xc5sWKgq6od7nyUA06AQZuRdHzrDxtCMm/hT1NMCGHxGv2bF/ajY
 JlxKLSJjxj1L71l/afSco9H46sVBrcokMyBruaw00e3P1VTeutQCZIp6b9UUjzYiPBJnnIojRja
 jkQz+plQS5omrG3Ku76rdaB9+5xIxqhLzDIKZr
X-Received: by 2002:a05:7022:981:b0:1b5:d170:6393 with SMTP id
 a92af1059eb24-1b785fe2497mr1292061c88.6.1797322912003; 
 Tue, 15 Dec 2026 00:21:52 -0800 (PST)
X-Received: by 2002:a05:7022:981:b0:1b5:d170:6393 with SMTP id
 a92af1059eb24-1b785fe2497mr1292016c88.6.1797322911386; 
 Tue, 15 Dec 2026 00:21:51 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:21:51 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Antonino Maniscalco <antomani103@gmail.com>,
 Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v2 6/6] drm/msm/a6xx: wake up a PDC left asleep by a previous
 GPU instance
Date: Tue, 15 Dec 2026 16:19:16 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-6-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20f8a0 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OV5pg2Og8C__QMJfv0sA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: AkxDAQyVHwIJyJwhF9n6go5fL9R9UvSs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX7lGX7ML04yPU
 x8zlWPs+we6jgJD5TBFQQg+kqGfPtd23j83vXaqsZOYShIEXt3ULB34hn6cczfIRKmSjWvWNH/5
 IoEWpAwKd3AgZUikiFYxSuT5LepWSqtisgdRXzWNW6VoyNhgF0y/oJ3k/1dOT+5YBJU9KYFqkV6
 Nafa98XO9UHf2DwqEoJec3ud6/aeDBhp8qINqbPJetMYbeCDA3muRhVtaW2bOA8ynMHFD6bVv+g
 IYcaUrtyF0T3Z9vs5ZzzKJMaFsfWILk4+QkPDO4nL+93P6jPHphDO6LQNBZ9CQcT+Lp16HS9ZWb
 CfSJSICe2EhppIOuJYaMDSlpid6iOO64/wyVPNXuTC7XSYVPxTU8PnL5OBWgGM8chi7OVuPmzz3
 tjU3FO86xX/eg42qp5kCS439uS6wEIpBGR791Ynv4dehu+72p7uxaIu8X5FvJnoL4++EtK/4oR0
 wPKdIyP10D91a050vtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX4nePzcy3UWp0
 6anTCB6COw9VqsXaHLIxa6keZAYVvh8fTiSZz2iuD6vrbS8ebTlt6kJYyPnmBGQw6d4h+nQmToG
 PcwcqX7kPQPBPm+TxmgDUB9giZqKSxE=
X-Proofpoint-ORIG-GUID: AkxDAQyVHwIJyJwhF9n6go5fL9R9UvSs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150033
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

Since commit f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence") the
PDC is only woken up when GMU_STATUS_PDC_SLEEP is set, i.e. after this
instance put it to sleep. The PDC lives outside the GPU and stays
asleep across a GPU unbind/bind, while gmu->status of the new instance
starts out clear. The wake sequence is then skipped, the GMU cannot
reach RPMh and the first GPU open after a rebind fails:

  *ERROR* Message HFI_H2F_MSG_GX_BW_PERF_VOTE id 8 timed out waiting for
  response
  *ERROR* Timeout waiting for GMU OOB set GPU_SET: 0x0
  *ERROR* gpu hw init failed: -110

Set GMU_STATUS_PDC_SLEEP before the wake sequence if the RSC status
reports the PDC asleep, using the same bit a6xx_rpmh_stop() waits for.
a6xx_rpmh_stop() always sets the flag when it puts the PDC to sleep, so
within one instance this only happens on the first GMU boot after a
rebind, and the wake sequence still only follows a sleep. Move
the bit selection into a helper shared with a6xx_rpmh_stop().

Fixes: f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 90d4bd72f9ad..664a6c2ea29f 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -619,6 +619,15 @@ static int a6xx_gmu_notify_slumber(struct a6xx_gmu *gmu)
 	return ret;
 }
 
+static u32 a6xx_rsc_sleep_mask(struct adreno_gpu *adreno_gpu)
+{
+	if (adreno_is_a829(adreno_gpu) || adreno_is_a840(adreno_gpu) ||
+	    adreno_is_a850_family(adreno_gpu))
+		return BIT(30);
+
+	return BIT(16);
+}
+
 static int a6xx_rpmh_start(struct a6xx_gmu *gmu)
 {
 	int ret;
@@ -653,17 +662,13 @@ static void a6xx_rpmh_stop(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	u32 bitmask = BIT(16);
+	u32 bitmask = a6xx_rsc_sleep_mask(adreno_gpu);
 	int ret;
 	u32 val;
 
 	if (!test_and_clear_bit(GMU_STATUS_FW_START, &gmu->status))
 		return;
 
-	if (adreno_is_a829(adreno_gpu) || adreno_is_a840(adreno_gpu) ||
-	    adreno_is_a850_family(adreno_gpu))
-		bitmask = BIT(30);
-
 	gmu_write(gmu, REG_A6XX_GMU_RSCC_CONTROL_REQ, 1);
 
 	ret = gmu_poll_timeout_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0,
@@ -968,6 +973,13 @@ static int a6xx_gmu_fw_start(struct a6xx_gmu *gmu, unsigned int state)
 	else if (!adreno_is_a8xx(adreno_gpu))
 		gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);
 
+	if (!test_bit(GMU_STATUS_PDC_SLEEP, &gmu->status) &&
+	    (gmu_read_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0) &
+	     a6xx_rsc_sleep_mask(adreno_gpu))) {
+		DRM_DEV_DEBUG_DRIVER(gmu->dev, "GPU RSC left asleep, waking it up\n");
+		set_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
+	}
+
 	ret = a6xx_rpmh_start(gmu);
 	if (ret)
 		return ret;

-- 
2.43.0
