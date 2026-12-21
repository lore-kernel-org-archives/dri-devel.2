Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7529E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CzNU0AWg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VEEKsk07
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE72310F2B0;
	Mon, 21 Dec 2026 09:15:28 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD1D310F369
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:03 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pD0M2742582
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=; b=CzNU0AWgScR1pATg
 UbGttKIcgzQmt+jTRFXLf+UXtOkbrh2sCLVVpHGXhh2cbO0eXSQSqiyzshBaM8Io
 uMwb0dtkKxbSB0VWlH4agKmOICSh4y+5sRk0gZb0t3YVzByelRVCoCCZkS4p4pG8
 pQS+AsnBGgY+YzcfHi8l0h3eJJDuWTWg4QygiZGo0QFgujAe2eDkUF4RAyHq7dnp
 pE2Bo8tb3m9ypqgK3P3dNiyf8g+9kjUzEHPmJiX9v9h6svRfENez5t2XKsLUDr43
 AzdS0rupqYIs5+4e5G1we9NjTqGcXRbn5DgKD14CwgDVspyA81S3rq7MRLB0B32L
 16S/Cw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188j87-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:03 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8f24493769eso757605b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844502; x=1798449302;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=;
 b=VEEKsk074WD24TeynTMMB7Fyv0uooLF65ttAzUZMqBRf9oBibeny+EV+MnI/UvgQ7X
 KqPt4RHBuEIeN+Rt/EzQoSJq65HJz6SPyulto7c/+ddrp4i9aaiJlqZbyqnr4lUo0MVy
 UThwl5yCgIn3N+Krnb4T/vle3+y26lODHMlbvJLeKXlPTHzZvew0ZgUhTFstQ5awxSUT
 5zy+9ZTzn/YFGalCH/pEsUstsJc8kWheEZeeo0fNyA3c+ecLHIcmqWcp5CBIIuQ9oFhC
 yh07HuN7h+xSuX/PpcfF+POVtI+hI+Orh9X66MfuoVe2tc7vqDtdYzYr9FRUcMWaSgOX
 5l4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844502; x=1798449302;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=;
 b=Pflg6nOpRKfhQpSM7APrfew50oYWvS9NSMNf+Uabc11Mg0X1E4pQRAGgM1Ofl4R7Dj
 fIpx61HIDJvEo6xDcaCrKi/gVpuA3gxwthZ3vBRgJdv4PSuhP8CcYowdQPB8Nf9wEomX
 TmN1L8JwVErNW1uEsM+Ox86vG6+neRPy9TCarImQTW5wWro6b13RWyOIzToGHcYuOiyN
 mNWOl4QVEzARnT5Xs7qo/XVgIUNWTEXUEseASvi7pGvPfwiY6VCVE5fICbPT2tnG8U1z
 uKmSAROCcqJriXDiRhWvrZKQOIjuaCt+tfNbmMBKf8QN5JygjEr2SV1q0s0dUCQJnADw
 nX7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHjKq4cxJV6DQol6dTtzdgnDsXAG6u3UJ+N3MW0jqX9j5SxWXFiR6QqkdtQOEIXipfUrNzZEGwvR+E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFTF7lcE2thiCbnF7QoLVYOO0fmTtu+wvqrGLcR4YVFdnRv+TrP
 /v3arxcUvT6iZeF480PA+GrxBalkiCo3MHaoqkv9BNifhEHbTuphBPIuzecDwVR86rDTJPmBXv7
 SKpv87tIOQgkOmBGadJIAc+0eSrUzVcTen1qf6UjM4ykaVFiJ2B4qHtfVVVcVieo2mGOXnNDmW4
 QecLM=
X-Gm-Gg: AZFdTZcPLEQsow1dXAkze6Itc/Fs5UKy7jHnXVjQmmDvzwC7KHUmXWdNKPOa2XlNjny
 44lt6isW7NBNzNPqwh4TGCWhfvOeJimk113BVKw41p29knBAvrHlYgH1miOEOPeLdnA9h+yQ4Kl
 pEK0wgDx343RZjSrHgXY75cByAEr8j7iRq2HQiESbL1JOCqXzeWN5ehzB6/7+CjW6rIWF5Or2xp
 aNXpR09xLBQ0OHtoFzAe+e4874TYc7ZJQ4H7oIOwYJqwTeaJIFOu47D3552Vr7tDtG7Lj+MKyQg
 YtDhURRzP2mm+O0YyA+fCyVpBSv0Ss0jasfwjzRSfaEev6q3HOrbV8jd+61CpaoBlORmQcTs7wD
 wBnEi56IJHazM10U1ecRpnY1RCzV/8kshqlg1LBnQfjfayeh+mz9EtmQ7nXSTSPoBF3OKrxi6dV
 UumzyhA3z6hsNymamE5dOsn4+Cxs2kIjeXHX8Y
X-Received: by 2002:a05:6a00:a0c:b0:8e3:671d:c37b with SMTP id
 d2e1a72fcca58-8f246d641f4mr4526330b3a.34.1797844502454; 
 Mon, 21 Dec 2026 01:15:02 -0800 (PST)
X-Received: by 2002:a05:6a00:a0c:b0:8e3:671d:c37b with SMTP id
 d2e1a72fcca58-8f246d641f4mr4526296b3a.34.1797844501981; 
 Mon, 21 Dec 2026 01:15:01 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:15:01 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 9/9] drm/msm/a6xx: wake up a PDC left asleep by a previous
 GPU instance
Date: Mon, 21 Dec 2026 17:11:37 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-9-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: NYMjeA83CjCrHsRJr-pTJ3oYmhieiryC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXzaBF5xDt9Ib9
 Q4NIY/tJKE5sU6mji9nYxjagv5aQS8+eI6IeSKR+uP1hg+ekYNtd4dPQz9NbDYIzWJF9drHLnas
 fenjPA4DZXtNyI3L3kCHb5UMRgKe6Mk=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28ee17 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OV5pg2Og8C__QMJfv0sA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: NYMjeA83CjCrHsRJr-pTJ3oYmhieiryC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX6PkpzsjOhQws
 vtjvT8PogUixekqqWwhULFSuZw6dgMNNtX1nvI05kjXnW3ISvnDTzYux3d5DonRzyBDbpsOh58u
 OUyFLE/kN5Zw23aWDweXfMXPzcYt9euIQqikzOx8/5K9eGBKjgTH3kQ1vOPdv3jknwzTLX2RkDt
 WTCgkSoHz5Ht+FVPD8yPDcCaqlEHsjpEnugorLrHcUTcoji9LOtSM/HGvLPsmw0vGbo2nUD67Lu
 JZ5IfixE2bu4LiFlHLDNigsipgjS637G7UZvL6vPy9kMSI1qXTmDxch6EIzykZPV4d3fehLI2Eg
 +wu/HgHUSQ9A3z+ZLjJMNzUZ41xkpBU4bQoNf+P/QnK08WHQe2hU1p+v9up8D0hcP/1M7n0Q9Jl
 Fuoma4y5Prth0L80BXHmDPhi84TCtBlltPneNXoHTbjD11Tohx9uOejnr5NYn0odDM81dAfj+LS
 agZTSm7jWtE3FdinH5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index ceadf6ada462..c40ddf265c44 100644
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
