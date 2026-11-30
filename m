Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9D9606A336
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z/s9yYG5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBmf2uDx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8037910E806;
	Mon, 30 Nov 2026 06:57:56 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25C7710E64E
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:43 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GMXY1808466
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 C/y+HZA2panyUXNOAsZ52w3QRF50h2cnw6Y1eUOKIM8=; b=Z/s9yYG5nPqZyVuf
 JvPvNi/TzaGLx8YNCUSW+t0YWgZfFwemyxkdFYdhRU736CbusDxNM3tYmY8tsspZ
 mXBYojhsS2ZWo4054MZH8hmRnyQAN03o+ToxIjVNYCpyaKmbXN/OJvgZ8+aMh5vh
 GZpuFuIo5czAQ7OEfwxi5h9haooVgMgouhi86P/QbRIZJsBuzf/adEhfgCZ5MfcX
 PCjyq7hfpEjKV/DmbtxGAUoir2bJJbAZLhZ7sCj0oMLAZ7OIAsQKS8KC56WEvrI2
 QBC073PfOZNFZX9pyuCt+aaYOs8AN7M6nrKXyQmPIViMGFWrtS8y2vLj2RB6aWQV
 WcME1w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u52sy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3ae19907a31so9736340a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021861; x=1796626661;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=C/y+HZA2panyUXNOAsZ52w3QRF50h2cnw6Y1eUOKIM8=;
 b=fBmf2uDxvlUYV5cilv0anx/DgOsIXSA1zO1ojWVrdMAUtXFYjhFTi0b2sGT7fxbDzj
 CHIrkNK13LjBVKaLVNleXArT6uNIP8QjI+YtNIpNBnwItvUD0l98ukKR27CvvMTa70SZ
 XzXuMGPTdXGJw08pDuuSdyf90Uv7gcKZKDCYa6IkJPscEaNX0iMrjwIh45nSS3dKP0sH
 JjkZDCe1EAxkeIKQfRM+lvbqkllkxW0oD4HNyoh8lco0tq3taIDTwOJElc4q7sC/krcq
 tI9v5/rHzSTilo3IOKzIVBKNTwnnj+Q+ON7KJylLvHgvVn05l3QdBk81/2mLLhSbqH41
 0H5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021861; x=1796626661;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C/y+HZA2panyUXNOAsZ52w3QRF50h2cnw6Y1eUOKIM8=;
 b=ltP/achuBGQT0ttzIlp0nnFh6pjvkiw4xz7mvkaO9Cjqf2eDJj+WFp05QK2ZcKqWKM
 fYEsxCiWxciEjmPEDujQlAxwSw/bl9uYqOjkCRAPtFtZoKZRaHKwqp1MZj5WsHM4Uo6N
 HeMceV3mJftd+j54hDMZaSIWFwL70W1FmhkWNrcLjd7Evj4Ao0s200ew0ljDhwF/9b3t
 DwOf5Ahx82rItPsks3baj8gQcNpahzmZRYYuJY5VXumnKIwR0Fql2UBjI2n2YvJIajHU
 AcMzuNf//Wp84FMGzPIGS3av5JqlBD51456upuWLEia1afpmIBa70pA5eDkz6HrdU3dN
 c+gg==
X-Forwarded-Encrypted: i=1;
 AL+hErGnHDtsRE4O9QV8PcmoK1zBDYPQpjV/ktG5YLEiHe/wqLmM2rpTih18Ticpvj2BKapsP5w1gFI66LY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9fTJhTJHURMbP4B9y9axmksrP2+zhbO922bby74a5Ki+Bz5uFf
 4vhhXVk6+HhGYR0BWkUDbmubiIy79hATmykoFpBADnpPJbjGgjFasXQBwv6DPvuqoyQYEdLkOAV
 hmGlUfxulW9zqmFsTjNRT7uSvYfAIUyii0BVvLyhiAVEl30ZVZLGwPDiqtrXbMrq4pWhtZvU=
X-Gm-Gg: AZFdTZe5AelR6k4ZPuO0wOsXmGD3XSfhU58JTwx/MknBKbOvm/X53xpjPhkZzKSf95W
 yjjLO6ICdpaNV5qZjazNNE7Yb6RQX0lxwz4KmYWgXZh9zJH4wc6ajR0eBPgVWrCnAXKLRescGZ3
 SvqoNxk6GJIRuabxOBoruogWhW4pgqgjhFi1XtvNsEj9j98RLjo1xabRwfAuxc9EdR3DQCZHhDV
 XNp135ZbOnmTFaAF+IvIYT3aiDRT3UfTs74HjFMiO+/ysPLmRZF0zn8y/AP855XgmF9a9bB1tJB
 a/kI4eKRDU0Tm0KYQzsAa6/31Cicllf8m9qUmNL/K7tZ6UdFKwq7GPLc+vo3yhQwatZePy9G3dF
 J0ASmvkUc7fHgk02sxxJLP4GcsWkBFeyva3PJX235qAfZssMOt1JFkPy2MBO/sR/YMnG3oxCfkD
 uTYkppUnDTbKztv1M640rDK90r
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id
 98e67ed59e1d1-3b41c7bc5a5mr23544436a91.3.1796021860745; 
 Sun, 29 Nov 2026 22:57:40 -0800 (PST)
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id
 98e67ed59e1d1-3b41c7bc5a5mr23544402a91.3.1796021860234; 
 Sun, 29 Nov 2026 22:57:40 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:57:40 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
 quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
 jordan@cosmicpenguin.net, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 8/9] drm/msm/a6xx: cold boot the GMU on the first resume after
 bind
Date: Mon, 30 Nov 2026 14:55:11 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-8-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXzRCslIqablWL
 9ILAkH9PWJf3S/TgakYrYN4eBJUUi21LVqu79i2Yz7PG+gWi5wUMMaanF6u4dwZ+fZ/tUQhVpiV
 s2xjnydw6uX2eE6w1p/owxxcCWjYR5g0aZnXe4RLhsKX1htce82TGZ7cpY3U7lR6olKa8X8SpTD
 P3fQiVpaetgoeODoWaQxdITN8N1UwXqEb6/2N2OPro/CvDaazPzM+9zDswkax9C6pQ1LdOl5LiO
 sUf3nJZq0ut7HsZkLpOdirCkjVWn1Bj+uyR8YrmvlVNiHPsIagF09vA/DWssy3mRsJm0uQKoPjL
 q/fykkXDWZAotdia7BhGXo0a2Q4S7+YrGdHoW8d3/gk6kp1ZqkiutmdeOAe+JTKUMQMxns1QwyV
 kgQjkCpNtHfLKeBSdPESz/cICbRr25DZcacFnbMDSOt38Jumn6jEA+y0jYEQni0GnU2O1CbT0rE
 Fv/9kAaasZHH6q6WVXQ==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d1e65 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=xhAfR-RM26zwZ2_qBpYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX3tm4CmXIuHBf
 aH1TmTFAx3w6VTo4m/8tClIBmX6LCOBYPVruXv2Xq31QxYRzetpl5kwvsqiA3bGgwZakqxzWZHP
 9xXUvQFKKu8654DnAgQSv2Qro9SrBgU=
X-Proofpoint-GUID: _5oq9mNunuOJwZyDARVz0gMpwuGMTGsQ
X-Proofpoint-ORIG-GUID: _5oq9mNunuOJwZyDARVz0gMpwuGMTGsQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1011 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Only allow a warm boot on a7xx/a8xx once this instance has loaded the
firmware.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 4 ++++
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h | 1 +
 2 files changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index e1178053953a..e6b8985c473b 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -992,6 +992,8 @@ static int a6xx_gmu_fw_start(struct a6xx_gmu *gmu, unsigned int state)
 		ret = a6xx_gmu_fw_load(gmu);
 		if (ret)
 			return ret;
+
+		gmu->fw_loaded = true;
 	}
 
 	/* Clear init result to make sure we are getting a fresh value */
@@ -1382,6 +1384,8 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
 		status = a6xx_cx_misc_read(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL) == 1 ?
 			GMU_WARM_BOOT : GMU_COLD_BOOT;
+		if (!gmu->fw_loaded)
+			status = GMU_COLD_BOOT;
 	} else if (gmu->legacy) {
 		status = gmu_read(gmu, REG_A6XX_GMU_GENERAL_7) == 1 ?
 			GMU_WARM_BOOT : GMU_COLD_BOOT;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
index b9e966e602e2..f3b8f22bd189 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -117,6 +117,7 @@ struct a6xx_gmu {
 	bool initialized;
 	bool hung;
 	bool legacy; /* a618 or a630 */
+	bool fw_loaded;
 
 	/* For power domain callback */
 	struct notifier_block pd_nb;

-- 
2.43.0
