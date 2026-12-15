Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C483606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UZZFx2DF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NMz3VkRK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B957910FC45;
	Tue, 15 Dec 2026 08:21:34 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CFB210FC3D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:23 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GXHS3215851
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=; b=UZZFx2DFEYjlYBCt
 onEeWcpdXCN1ojqSxKuwcq/ynhfLaycBX9SYLp9wHoyHClcgI11rG5gybf5b/Q52
 fKYw6xgufBxN03mjnQ2XlfFx/jnoEnyQC4FpGKb77OFtwbSbI+dQa9fj/QyPrszx
 dzSqBklH2OURB41u5URZRRoeg0APRt7IverYEpUmM3vLZ9BgIXahasiFaPnuiKJu
 m1Nzs0axlLtEQm7qwt2YRbgyuxs+I8Nugri0+pTLg5rA7J4poZlFv3NfYVd58fJI
 JsPs+N+qSbibFbgP1oz+wr2KbL+BAF23dT+8CEYj2wM3z2/11igsScxDgikSdkX1
 LgeCuQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gt523-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:22 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5d5f27b91so445768c88.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797322882; x=1797927682;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=;
 b=NMz3VkRKO6FRkhIY+lRY0d0V+SIoN4F4e/dSzR9tddNkO8P/2znbS04+tMwFF7OEj8
 Fux1l81ShGus+/z10pct3i4da676Y0OpQyuHKL0J+oMoSAiTGeHQNIMXL5S3qWQTCAMh
 XoG2vE2Cx+2KAsPd4kAQsocxUMj0W7ydnYVK4RDIveygj01MPPv7c6zHJFSlZKdyALcD
 5wShI5McWOtceGsJk965EhoMmpZiHoPLGEE3/r8Z6uSYe5wgwU24OJJ6OXy4Gj+rafAQ
 s3nrgwTT4KC4+IwbBahGBWZVIeyPVL+Febhakcs0ZTYeEhGMtM3ZWercPdftSQccGFAe
 GCvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797322882; x=1797927682;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=;
 b=dJBu5n1buWOgtq6LrEOiAgQ2EZBeoBihDvdkkBhj2FI0RI0qjldjQmTg11t/hn1Kc4
 KYjYTkAfbO5eKTmNW5xx3i7bYBkoXCaR63WGapi/wboQLyH3gxzaz3ZMdBWFXbgSy4eb
 hqq1VqJLpTKcEDCAoj5sIxYrXW/QHYwgfsOzp3mv78EpbDEyOuBccnjITEAk54C6Z0Cp
 8yefu3EfP0TR2BWCpD2XcclpeHKbHo16avBdyVpuCHhYyreLM+9qQs6hIyyEnMuSjD2T
 aR7QOz6fkQvG4umdP9NfiJQZ5rF4JyW58kPok72YwHWFyO3WdXivVpS5xEQWUlX1P+iN
 I+FA==
X-Forwarded-Encrypted: i=1;
 AL+hErEX+3yLrPfsEGkYvKZFNsLqFPhZKNof5mpVbAgtGAg8wueXvI5jld4ibOQtjEloRQkp4uCANUvOUu8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Z918TaldNbiT9bV8Wcz7434EatVyuU3MGvLkrBkMr0wzixAt6
 7O0Jj1zH3XWsfr0NV0ayJE5+yt5LMDmAAUvuom+230ydK5CG6njVuHclRY5bfvQVHivCr68kakD
 /aRCmTTFfrQtit+ujAYoGwfp0iquvCvEp/Thy0KmtWePMOJoR9EM2NTviHOKZB7oZXuOjrd4=
X-Gm-Gg: AZFdTZfxsuMD40DHozR1Q/9k8zDrbNa7lJRi1hoH7u/PRwW1ECJUu0pHCCZU5ZJAWH6
 z/AnXgvu4rcg/mojhD+MpwlTBIafXAjBghtXraw1i+2LrxAOB55h0OpzpqZFnKFfo6zAyuSF4Oz
 4rYYS20R7Woh3vSmU3UUuEK4+yGLpyED4xofKmSS11h5I6bV4Ons/lqeNM+MUL++W5s/7KXqJLx
 GwihovVOvbHWJY6rT81QxVvo7TkkaZ3CqSDQsNOXugfZvBze79C4cWkNA7Msr4KeVeKCr+zOHm0
 XbxI0Nws9yH/YMVhEK1kUqazJ2SrpbagLklEOXmBehdQY6ZyN9MEYT+nN4f+HVXOF80ecrhQO/W
 9Mlb7CMQPU7dvhzleC8CjWBOdzObra1rm7/6v4+OApqTQnGL/1j4MFF9ZQviV3sfpa/GEchfL39
 K4oN5wsrhIZJ9eiLKEsR2U9VS0ZNbF6Gm0JyPu
X-Received: by 2002:a05:7022:281:10b0:1b7:78c9:68c5 with SMTP id
 a92af1059eb24-1b778c97087mr3457187c88.0.1797322881865; 
 Tue, 15 Dec 2026 00:21:21 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1b7:78c9:68c5 with SMTP id
 a92af1059eb24-1b778c97087mr3457150c88.0.1797322881284; 
 Tue, 15 Dec 2026 00:21:21 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:21:21 -0800 (PST)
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
Subject: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
Date: Tue, 15 Dec 2026 16:19:11 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX4WvwiCmNL/fM
 wymI65y2sLCjeAPfwJcL0EeVyXNO32/ISUjR8g4fylNU1lGpa6ymH+NHxczkPVZdbONPJiQvMAI
 2CZMWNFRSGq3l2tLYxYu9FDe8EnEdZc=
X-Proofpoint-ORIG-GUID: 4v5ICDCgb5Vt9AKcdBhGDLrk0w-rgySo
X-Proofpoint-GUID: 4v5ICDCgb5Vt9AKcdBhGDLrk0w-rgySo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX0LxIwfiTgqro
 0uDbEzhj0HU1W+7ElPyuVYAVRSYuqUj2lLjNy3lcqqPAECEvlKbhecC1A3j5dUXLcDBYoeIByJc
 aqvTf83ia3oGUMVjTkcwoVPXN1lAIorBIjKw9Q/Z0PIMW4osl/svmNyn/swPT4q1mB0WFOw5/jw
 +JZMwjIvVpI45mhF9iSGHq8D2s0NfMrY98IW+egQSPEhPcOawBjA6fag8GOHfKq54fi9NupkGvn
 y1UDGUQ3vHUadEMHgIMI1gdwLSeAKkLaPclvfaMrbECQbPmfGtbbiCLagzBknMsbp2ibm9oZmWw
 8lTWB3jgi0F6v26+5EI5yPoPOfpJoWrVjo+kP4T6WY9T4dWGkTtv+Zvad6S7dJTlyB4xVkk9uaA
 KGU66ZNXEB3RDkF4IMo8yfH3+ud4s9Sps+YU8FB8Kh4HFj46dZQTH9aA3KjSzeVrJYweT2dhPiv
 woHP5H5eCsJHWDrB9Yg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20f882 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qF_439s5jCgYxsSbRsYA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
eDP probe()") the eDP AUX bus is populated at probe time with
devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
depopulates it. This frees the panel while dp->next_bridge keeps
pointing at it, and the first connector probe after a rebind crashes:

  Unable to handle kernel paging request at virtual address
  0000000800000000
  Workqueue: events output_poll_execute
   panel_edp_get_modes+0x1b8/0x480 [panel_edp]

Drop the depopulate and leave it to the devm action registered at probe
time.

Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..bcbcb1aa013f 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
 	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
 
-	of_dp_aux_depopulate_bus(dp->aux);
-
 	msm_dp_aux_unregister(dp->aux);
 	dp->drm_dev = NULL;
 	dp->aux->drm_dev = NULL;

-- 
2.43.0
