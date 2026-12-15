Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3935606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm76UIba;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuPi0H9o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DA5910FC4E;
	Tue, 15 Dec 2026 08:21:46 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E6FD10FC4F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:35 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF4tlJ21465253
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=; b=Tm76UIba74jpw2bx
 tQ2WQHPNW0q/RykIZVmKYs4Osp8PxdOb0k7YASdPQo1ejwmNF8cz0h0mU8NjnE8x
 hmK9srj6gLcw8oM5T0B/3BVVwDYm937F59zCTMUgZE0bAs4r4bKa/QhOtVmtLJFx
 tDMXBgxZrfrZ81q2w5Eq9BvU8aMj2bu3dIg7/EajeQgXVhVcDLss6pX0rLhifQt+
 NOjErDaY1U895nxLJ561d0mfWKzobZa0985dM8wka6Z9hstH25EWffaTq9EzsGWQ
 MGdbeZ1u1FmP/0lhqJg/A+wxpItNC9YIqy/M9ypP1BQZ14154IBCXPr2ClRAzRIL
 GeNeBQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40r29-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:34 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso577020c88.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797322894; x=1797927694;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
 b=VuPi0H9ok9fT9NAEIVRJPCbzvDR0IMfuH8kdue3UdVOYZjk2Mxjft9QMvyjb+hNjFu
 +LjLudLUQ8GjVL79WxwkRZ/1EfC8Z5ax2ptaWhIQ1bYAK+ApXJwYSmzP/VHf6glWbcLK
 BmAElrP5WfZQccFOYNdQz8eQr7xJnvknYR1CzqjhUCpjFMFFFK1rchs0ex9QZgmBG6y6
 F2AOTWOcWjerQolYiVIr1ffJqHDLiTsUxL3stpaAloYgS7K/9Fcpf75beneu23F9XGEI
 ytQGtrPLBiVLN6rbQh4jb5YjaUD6hg9CUZUAWQxHUv718yYXfyMWMruZClKMM27LgMdJ
 +buw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797322894; x=1797927694;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
 b=Gf9Y/yNZBxn+JXhmWUID+bj/EMzTBU7dkNwBqyGl44KbW6iC01k+qcqfBk89t8kfnS
 AeYkfN97V7Ze8dyLBqbm7EDWFvkk0/l+THwZK3I2+cf68jME+oaObcHB8c37lisu/S6P
 iT+NZOi6am+b0QGft/bjLzt6bDGZ/BJ2zRAmN3fw0SshX8ruR53btX/iKkTCrZKODOOF
 G92kmI/RZ75KyHCRdCUPnWA1EuuqNLXoFnelCZW9DY7zuDV9vxxre+/hi/nbao6KtPYi
 Iqo0CZWAUx+VU8uELJIVbTwQesewlq4wpiPiZfylF25wlSIT3OPABUEUiSI233odUbzE
 J4oQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFNCgeLextbDaCuJ+C2LFt1I1UUY3S5ig9LwFx6wIqRjkq/d51L2oel9+FrrbeHu4SGWF7hVjXJACM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8bmIFo6VDwK3r7o+qo297WtznJsIVhq+yNLiOQAkqlNsvaoOBw
 9omwGIyO67yOM39Rl229SQAVOpy2aiLJOc8EeHZYP5oSS8jGYwk48jAgaSbz27H7+gwgccrB1kJ
 +xPfplwRL0LfYPUE+qvEY61jxsgZtc4MVV08wScWlVUa3C6sIHcUTHg5aOn0O4bng1yW6utE=
X-Gm-Gg: AZFdTZeRjuMMTu5tn7qfb+e4iht25qHUkgoYcflCTuPRGy7mzCwIYQg8bY6679MkTP1
 ePp4PnCFUtZfvBg4eVtPJcVgL8yXF3qPxVmui+EhrCRff4//nU3U6p007qNocEVf7FcbcItMuAR
 i9Ny6wg7RMdRbVflet13vrtqBNUM56XN3CKZeFM/zkFg+rc2HFZH7Cfpih1nltqkDMf08m02iVX
 Q5Y1LmRH3udJgBj+iwzypnz+MEvLL9ApLC41wLgr366F8F96Qsqj/adYROEORxAzSnGHZ2uyRHT
 opqO57FS1M64FRr5dHbPhRkUDwbJlTjqawggxMNOBoOBgbHSWDN3AErDxXKjpF9FI0UH5UizB7l
 ct+GElMnQuF4v0rJiAUXJVDW9oLFE4Zq3beDAyJ3ni+DXdgaktsOW+oF0z2ZTFpis8Y2iFZQUoI
 hdqA5nWye3yooGwz6zSVm5wPY0Eda9fR8yw0f7
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id
 a92af1059eb24-1b62518d2damr7354496c88.6.1797322894152; 
 Tue, 15 Dec 2026 00:21:34 -0800 (PST)
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id
 a92af1059eb24-1b62518d2damr7354473c88.6.1797322893605; 
 Tue, 15 Dec 2026 00:21:33 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:21:33 -0800 (PST)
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
Subject: [PATCH v2 3/6] drm/msm/a6xx: drop the shadow BO vmap on destroy
Date: Tue, 15 Dec 2026 16:19:13 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-3-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20f88e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hFL02E7ToaoBrDivq9gA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: ClZhFk8DgDSRc78gxUEHQgzUztZm64Uc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX0VI5F/8bruVj
 AARo3fRYZYasdWPrL3XAceWjCLoc+9YGxJo4qD/BrE4oXT0+JFO6UDbL7TxdS7kgF17PB1tqzXR
 9urBuLTe2dmuvLRCsY1HNcuc0v2hGiI4SMXhYDAErfe9StHefe3IOFjJWuH/7GWGR6vzjjLGKoC
 cmmLMudpQiWGZ3GHlCtcVlPcItokZekuZ2i7nBaAu4tsFTAnxJ3KK5NhoH1yNNeHxyp1EmVrtj6
 5Zquob3r3UwUaN9rZ+TJiB4WFupjSfSOoS3FszDhT1NuShcfiBPe3m6jqyAmgwCMs2ThC4p9ctL
 ludLjgY2onFbIyRLAmvzNr4UadFv4aYH1my7c3HE9L25KV53lbCsPo4wCNZcKo/woGKStG6Ww88
 9Hq51Q5W99zaHBlsJSBjvf3n1W2dwm4cJEDR359pv5Ol4HL6QaKrzNfwvVcgAKIeVDInAONAjBw
 yGYtjYzRhNNC3fydTcA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXz4T59fKuF3Kw
 t609D/YLTVImFVFo7VMmoqtGY4wU1gLOBknPFn6H7pVKo37H4mGGvr64sQ3qxAZWFyZWOVxBR4C
 6h0Rl0ugx4DPDLS9IXBUJkLQRqXgKRA=
X-Proofpoint-GUID: ClZhFk8DgDSRc78gxUEHQgzUztZm64Uc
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

The RPTR shadow BO is allocated with msm_gem_kernel_new(), which keeps
it vmapped, but a6xx_destroy() only unpins its iova before dropping the
last reference. Unlike sqe_bo and aqe_bo, whose vmap is dropped right
after the firmware is copied in, it is freed still vmapped:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Release it with msm_gem_kernel_put(), the counterpart of
msm_gem_kernel_new().

Fixes: d3a569fccfa0 ("drm/msm: a6xx: Use WHERE_AM_I for eligible targets")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index f04bb03ed7d6..32d09626d379 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2374,10 +2374,7 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 		drm_gem_object_put(a6xx_gpu->aqe_bo);
 	}
 
-	if (a6xx_gpu->shadow_bo) {
-		msm_gem_unpin_iova(a6xx_gpu->shadow_bo, gpu->vm);
-		drm_gem_object_put(a6xx_gpu->shadow_bo);
-	}
+	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
 	a6xx_llc_slices_destroy(a6xx_gpu);
 

-- 
2.43.0
