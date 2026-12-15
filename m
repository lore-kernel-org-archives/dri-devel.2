Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B5B606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHHSa/xH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IVdsG3k0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C9E010FC5C;
	Tue, 15 Dec 2026 08:21:59 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5243310FC4F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:48 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GetW726349
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=; b=ZHHSa/xHu4oCzSeY
 rMb49K2//fuAjpqn40SwQBFlrXX3vOldf0v/HOj5k9uUeyCiU4G4wPwI5RgH+iiW
 g987gGvKfCXcLtisH47oPvEZWtMvXHqK48+GUMzW88oxy06uc0wE3W0kh9Pix9N1
 H8dqySiqNjuOdMpIyMjcnTX1lLZZc7K2sCAbpZclmhJiVewwbBb8NEVhgRrP2pPV
 xpjZPeinz3YunhCJUohpfHl/krOkm5NPPG3at2wqZ9JnGgg2TTS7xY9R6H812aMv
 tz/EDNQJIZuZBtH6/dgDN1SUbs6lg9TBN0pdQQ8eOrIKBk3U413YJsgZOVCkpL7I
 GSt0fQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsj85-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:47 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5fdc87a66so1261289c88.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797322906; x=1797927706;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=;
 b=IVdsG3k0K7Yj9rmxsbTIB4vHq+vcyccwFH1wXCFGayDl2C9Unsb9ubHxd7CAO8Uxt+
 bTYyFgB7964UccGPo7mLAXUoZ/gmjAIQhwsqEIXgVqb7iWbEj0kplMJlj/BKl12F3DPS
 GGyzmgyRqTAhIDdYg0ZR9co3NQeRTiSXpT3G1l+PolZWizsNPBnQEQdQWspijIvo8+vp
 4Vivplzuv3sdAIqzdKUKv+BMU96Bc8I3aOeQkLddsRH0qhX+vLVtO+WHHZHZ8Ym91Le7
 Py5S5Rszt4D/fTcghHW4uhHD3DFBlzbp+D5b88m/8RGlZcXxNp3OtQ3CGXK16RQR4je6
 K5xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797322906; x=1797927706;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=;
 b=SfIp3G6/V3JtIe3YAjK/JWjMDu273OY+ea/Pd1r0uSpQ11uLtiEXF2VEUkHcAWfpTu
 UMn38E5pAWV9+bIyVRnXxl52kJUjv6qw9HRcuIc9mJd2PcVtrEMzCx4Qo3t4+BAwTeL8
 hBavVRj+ZSdbXvi5J/1Bx5BpJQxafTgQYK0Osr3t/Ii5OkeBlnwkCPpGYtzbWgCe96Pn
 SODv1r2qKdHjmpMdbkaxGT7VkLfohHrxmmSPuz0qsdxTyRp9Pk3O74Qgwux6B65/qLMf
 j+YH9OA5csmzbCT2mN6iHNC7VVrs9cmVSxhAXpTtjV1hynbsm7M6EmNoDDs2P1NYetbx
 gl5g==
X-Forwarded-Encrypted: i=1;
 AL+hErHifYrp8Nhz3ZpCGomp1Qq+Q67BYgJFK6mX3UHY+6SSrXIkV3/wnzmukV48yPskPq59jrbatB2dPDU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+9wRfJ277cxnmsAb61qPaG6/JZWJgTNCCP08kyrOssxaJhxHZS
 oRtRv801YCemwDhRCGmz0AslaYtkIZBv2Xs0FST0474/wcHtF1Akst6r2H+6y5QYSh48S3cn9AF
 cArIQiiBCX/rXn2Qv6ma2mp8v71oN7oqb6xtxvuiILQirRuq4EfApf3LFnRooFxmntF4lf7E=
X-Gm-Gg: AZFdTZcMZjZoT3UsvO5eN4wJc3hI87dIARaMUsc6Mdr9MDvWI5dggPEMZo3lFW1gpIx
 mOp+eVvyn+AJ9t48AuQsCJkKvB3dLLY/XuiSlKQ819lqxQoT8Nf26nXqvR7ntWx6y8IeETmx96W
 NzIJrMtvPBwJZJDRDN6p2m6Ckd1viv9QK1ttqtkK23E1dT37phyr6J8ywaqa1efOR0NolcFDDUm
 m4B2ORoSpY8KuVtx/X1x1y2nNc6cT7Uvc3/nlwnSK2ndIdYQy81UrN2oozq3OiKVMoIeXsNJPJU
 PajRg9gP92SPp9GEhSdS1vnc3hFTbjzUF80ONnXE3E4xbZ4i4D7zcd3r3BpJcRK5yoZs7yymbpl
 BWse1InJt7LPJ4Wr7DuhdpdsAJHNu89OdlL+iR7sL6P5+YXHMhUE6/DteXZP7U9n7bu9tNXtwMw
 x0fy829tmEHGwgfnCRqjw0LpPhOI4tj1kAJKm0
X-Received: by 2002:a05:7022:b15a:20b0:1b5:8a69:cc65 with SMTP id
 a92af1059eb24-1b6250e598amr6747744c88.4.1797322906039; 
 Tue, 15 Dec 2026 00:21:46 -0800 (PST)
X-Received: by 2002:a05:7022:b15a:20b0:1b5:8a69:cc65 with SMTP id
 a92af1059eb24-1b6250e598amr6747706c88.4.1797322905387; 
 Tue, 15 Dec 2026 00:21:45 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:21:45 -0800 (PST)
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
Subject: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on destroy
Date: Tue, 15 Dec 2026 16:19:15 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXwsohR2lwF9c0
 AyVacsTL0432xX6l7WB8fIPPJGuEjfL8yr4U9gYaDZaZiTr9gMH+4Uq9ylMbS+VZPplRK9PTer7
 z5GkpM4ZwrjG8fJNUyW+SP1Jn9N9PBUaVmkbnBMvWZtkiJbkPpxlZmP4uHb9Cmqc0OayZwmVzSj
 IgfjpoWO1mV2kigNYwVT4SQMWCzCMR7s2bP4BAdUGmjztNVs8+PCEDhpXEk4v/manFOyRvooVMZ
 +jq43mbxfR71C1xtdydqWHH0+WnMogQLN5cueOB4g7288Hhhyps9yTtKnG+Z2vFMgTxMIxyjNaX
 eNLULaOsWDnkcfbxbLGef/ml6Y81aIjTgLxYVx4M7mmcs2d5n7uhqDXvDJvrzHUtSbKl3MU8zd9
 W6KCfrAOYZSu36sF15S+D8JsDvm0b5sJ4kKrE65nZtpQ4pE/zC1GTZvX8OxlYm5jF05rzyN72My
 Y5wKlgXVRFg+pGGNk4g==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20f89b cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qeuA7zY_gEtwO72On4sA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: 5Xfv8lSUoMgIcu0UGu0ftfryAcB3rMo4
X-Proofpoint-GUID: 5Xfv8lSUoMgIcu0UGu0ftfryAcB3rMo4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX/08AMrdNypzv
 kQicvRrj9d2ZnOgMCrwTSl7RB5POirUGganxOY4zWl13JsOsPhYUF7gWG2e+NXrLnrvr4TqMW/C
 Nq3mzNGk61//Yni4nKLY3iBxJWy0kwE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
while the icache/dcache/dummy buffers of the new instance are empty, so
the first GPU open after a rebind fails:

  *ERROR* GMU firmware initialization timed out
  *ERROR* Couldn't power up the GPU: -110

Clear CX_MISC_TCM_RET_CNTL when the GMU is destroyed, so that the next
instance starts with a cold boot like after power-on.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..90d4bd72f9ad 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 
 	mutex_unlock(&gmu->lock);
 
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
+		int ret = pm_runtime_resume_and_get(gmu->dev);
+
+		if (!ret) {
+			ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
+			if (!ret) {
+				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
+				clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
+			}
+			pm_runtime_put_sync(gmu->dev);
+		}
+
+		if (ret)
+			dev_warn(gmu->dev, "failed to clear the TCM retention: %d\n", ret);
+	}
+
 	pm_runtime_force_suspend(gmu->dev);
 
 	/*

-- 
2.43.0
