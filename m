Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A223606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNjVIkkT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DK72v9x+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C19A410FC57;
	Tue, 15 Dec 2026 08:21:40 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5799810E244
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:29 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF4ts7u1465320
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=; b=ZNjVIkkT4E22Ly1+
 NcoofW6w0aEF6SvyLKA5YCwOlXa8BkLKTqJXZFcwGf68tCxXRkVoYnTz5fmQv2+x
 tABSGMvLrmlxCAnqUNMxmrpVm+j/QpdnOR36KMkPsTTN8N93L+ycfsE/nvD3mIMV
 Ym+ZNa7dnG7ov04oLhEPCoeLoj7z6IFtMiY504oBdSn8bJ8PpCeaHeES28Rprp09
 Rx2k9IemkLqAb8L76UTaAJdKnPdz/IdUZymbwDhp0BXPtMvub0hixfGT/z+wuidE
 9BMh6fVizAPwNk7JYaKZI5eLKYdM+A8QXNfyiyI5q9yXFhV0hOlGs+sqrast/6F2
 kqW6UQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40r1f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:28 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38a3b2cd6aaso1311105eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797322888; x=1797927688;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
 b=DK72v9x+9w5UkLFEFkU3J2/s1JpfRkgp2n/ouiPKwh4ZCdITcLB9nOvLwDti868zwH
 amU5uP9TIlpZn52bkI5ykFVVEnz/W9S4m4ska0KilghUi1Z5XFH49My/lmzClLISrDmx
 94RA/PaSL1lvrJG8j7f0XDXDTzdMHqdpi73xHxLSULJTrINJ21yvyq9/os/PJOa4Qz8B
 vpL3GwBAQqQRyPJHe+arLjL1PRQ90yWmeBTfVxpMQi0ta8XZFLA2KclKgusrk09IKW3t
 q3P6SSFIC/23uu1Mx0PplFoaUQUZaIdKUgYdD7V/Rpvo7ANXS5tofGQoWmUrmX0JKdy5
 zdAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797322888; x=1797927688;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
 b=Ny0iFIqgc9r078iNdnLtQM7m8sGMj62XXK8Mv/JzCbEa4cSMLFs3Iv1A6Ij5BW0xvr
 mH4TxsvjDMDCAmlCWgLXCN9WpVzg1Yg8UUxKrm+QaQDQUHyOltMdhDe0zomUFTVhZe4D
 e1N4VqULy/dqaYJfQrfCACIzlk5Le+bYIVlEx29IFAyfSJpMsfXsa+gd4MaNJRLD9C8O
 /vWXAX312TOzN5sI6JjOYdXC9RFslrAHny3rn7WaC1wG+tW7zT3dA170lNBZaHyhRGqR
 oYWyU5M2W9uUut6dC2LV2yfPpPKf8STFVPFe66jkQ2vNilMxfd9w7veCVTD/rDZEPpNr
 I3Ww==
X-Forwarded-Encrypted: i=1;
 AL+hErHepZ1RXS80Ww00U8gx7HfJzXUuHghFArVIubiOJAWG7QA37c23tV3RP9EIGiXlkwr/0HszRsGdOb0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEvm+0IedDaroq+evHAUNLUjY+qAW+eZjhG9Qu/EXCwcj/UCi+V
 DCPAM3P+5nUevfTTXRrl6jR2tHAlQyiqnvPU4ISFD32c1tSmluFTnbL6YeddxnmI2sAfJwkV7KV
 Ek5UQzqMgyFqVjlNixLW8j1F15xL9ln/XGzQTxQ1ks/CVq0qv79klcZ20taYgkTO9PDzhvC8=
X-Gm-Gg: AZFdTZcDQS3WsJgWGHk/39uZzRJ0+vs5UV8/4D0HzpwM7sqLS2YTgObDeGWiWBQvbZR
 k1bUoENvLpqm8RxWpttS2YQ7luNNqfNwgXfhpPScWsOr0RXu9+fTlV27t1v2Hn1PUzKvgwv05Xr
 B2/fSZnuDGtojRn+QrGrTlg8XZUV8N6D0/XW44byF/VlGZ4ZyutSSMnZfA6dj1mVSWJ0PZVehuz
 owqPDvJPHQXoEwFKOor0n/7oFRlKJ/yUjAHpu1yhi3h3iAMSWAP4cRPlLCTRADVW6im/xf+nxK1
 vfDwivzQ/YUsQz2nmjf0XFReBtO8BFnU0LJi4iUTHadXri5wxVsXMli1/ZAGZCGcRH6tj6R4JbR
 N/SSozYx6oGyG+2caLxmk0elIppn45pTreEcKJO9CHmqLBVw1QG41cNPudieFp6/6RMQ/I/D/8J
 h6bpt0YGPb6q7DMp67cG665YBmT56g5DEj0U8k
X-Received: by 2002:a05:7300:72c2:b0:386:688:7f25 with SMTP id
 5a478bee46e88-38a40ac19c0mr1979526eec.18.1797322888060; 
 Tue, 15 Dec 2026 00:21:28 -0800 (PST)
X-Received: by 2002:a05:7300:72c2:b0:386:688:7f25 with SMTP id
 5a478bee46e88-38a40ac19c0mr1979482eec.18.1797322887472; 
 Tue, 15 Dec 2026 00:21:27 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:21:27 -0800 (PST)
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
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v2 2/6] drm/msm/a6xx: don't leak the SQE vmap in
 a6xx_ucode_check_version()
Date: Tue, 15 Dec 2026 16:19:12 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-2-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20f888 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KQ00_ic-Em7Di-wmm10A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: TT5BFo4VTiYfboMGZauF_O6Lyi9DgMra
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX3ZQvmnCPDX2b
 kwMuWIC+rQSaRSRFEps0hE/57Pr6O+9qGEAeELFy/nta3yUGsNoYDMZotaunHMd8y4eYwhSV95Y
 7QJL0xS9VysPF6CMUPeXLmRZ71QkK4c7hJdD7Vy6xWbSrefwvw2wu5H1Frmqryhawk/4s2Vyssu
 M1kBlNmlS1hUeNHQVR4Wv6snVntNhuA0uLsW5A4hMCZ7Y9E5cZIPMsDDFvK6X0w+VsLBeXKpI4d
 PWwkw+A0Mtmna6snak+uB6iF7Hftm6FKSAfaL5PjaMPnzWULOg7RINaNQWi6eVtAPwbhcNXjlPM
 YVHWn8OKPv7kiV8Tym0/ceyyu4G1yPMeVeapBJnnSd/YVsbw2M7JWThMDzL7VdMGPoj4TszdQq4
 otk9flvDZXjTZGjM7m2Zf2F6NsISo63qWZNTYiFXJpsqM9cV5aKJNgIiK8tRNR0wpLMm/G21txv
 tWkd/1OW/5+ujBQ2s8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXyREu524Vpsyb
 aiyAT+0aIwLefjxh0pltR4mL+2T4q2a72h5HPUyO9SCYkKITA5VQ2zMqpgLnGB2DiVfbaAQdYL3
 OvGUMOGgVGvkWIHDd02TaOEky0dD8o8=
X-Proofpoint-GUID: TT5BFo4VTiYfboMGZauF_O6Lyi9DgMra
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033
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
