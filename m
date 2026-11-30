Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003CD606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+xswRhu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X+SxPasO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A17C10E7D2;
	Mon, 30 Nov 2026 06:57:33 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BC8410E575
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:14 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GUCb1298872
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=; b=d+xswRhu1HQzrPMW
 NgW5/V3Afbf7cvv6Xpgryt/39RjiGzvwZuwhCNY4QIi4m+p+CC/qM5SO/B23Zt1D
 4NF1pU57WqAPBMk87fEgyGhahHIruV3M6lLkH3SYx6Q/+Y7MNHK9vYBFeQvbXclS
 4ENWOhkp+m+sTa3INszbUWznrh4CDjDwJuAC0DgF8lb/YcgA5Jk9JqhnWpwyN0nK
 uICtDl/IcWHqMo9oM6R9kcnPtNfuu04sUzaDIH202w9KSRP6Kf4hYBlmRqciN91A
 8g1hTj7VVtQX1lYel4wNYUTVxF5yXqDkriNWGO8WvWix2uqKE1VPW7H8Aiz/Kco1
 fsN6Vg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7d175-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:14 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-cdb8e8bccdeso5473472a12.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021833; x=1796626633;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=;
 b=X+SxPasO7NGcfnJWckrlttLMieHidXhQYA/tS0qOAXDIRUKRV2bciC4X9EKX9595Af
 mIH1lPxkibiNu3fYvVT4tQ6WLDDteqfa8KWXcqRBxFp2UdHPN5cY41tsvuS4Mrd0AzJ9
 B2IDX8pUrLjm8BgL2ywvGQUeg9I4PQL/jBj8d0xc/yS66hyzm9/woYTLTX1arJMzRVrf
 YUgrXr1YkajGqv7dIUTdks1ONEiAC5tRIUpDSc1PpNAjRFS3OpXsSnAHcaePouZpd4p1
 CJuj0Ex12vlqFV4JaIVBrO+qGICPkUCk/RKBca+ZsdHXNlp8AN1suSzbZuz9YJwxsCbB
 Jf6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021833; x=1796626633;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=;
 b=C/Hiicy4RrPtZPfAk+ZEL1KtSWk01JjtfRYjqGBCYsikzqS0rl5qUZAMfpSGVJdE/w
 XCKAQT1Xf1XibCeI1B1e8ZMHZE7j/lWZCZshTal1uaodGanCd6F1+aYZG4ajahTW8m3W
 EO7fgNAJjcePweoYmocMkKxln3GSNNzjU/LSDZlnw78v4XH4YrDJNheOQUl9JDntp+71
 t+rpUMcxMTJQ16JWVd0zrRjXVI0qCsdGCD1CJ5D3F0qotDSUFSJzWdhrjuv+Lv4KmHz0
 5UWH0sWFLcZ++qI/H5eervjBSfov1unj2NWUDpWNYnORqCgj8fegcPsbFg+nqZ4JuNxF
 Vdqg==
X-Forwarded-Encrypted: i=1;
 AL+hErFmAAFOcnhWwaxDJH5C41/+kOO/M25qPmobq8sFfXMXS3+TXeSur5CsC3JD2hFV20ud/tgg+405S2o=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9QLt2PsKkkNjmekm0c70d9eoxuL78tPI8yEd9Yba947LFgYxTQ
 /u5R8XTplx88otdmXM5p7AMBIbwX8r3+7Ur+7oXzsjmkqhuFSIf0pcDh30715eFob0t9RlIHLOS
 BYgGS7GPPkawRB8hYHfsh/W6OOR3b3IQNYEplgT220Zy2EhE/fGl7iKWUuyPgJknczBT7fUs=
X-Gm-Gg: AZFdTZcnTTI2emEIgv6S/VWws2wgul1h/8nxPx6HMul5txOFyFiUlOaomabijHPU8JL
 QNQ2TmpXdS/L0Veik9o1e+igdRXeQZB8YbxQc4ylUTgvmPlZn554RvuIORrEeLeZxxLahA41ukC
 eRtBc+C7lVwVx2s4zua+gWLu3Dcmedls//my3P6k5toN68gr0cwjiSpbGJCx31Vw4Ke39+G/tiG
 raH/h9UAyOpLXFpuDpqy+3INmJur0KgfZ0NTiD19PoV55bDZ4CSplvAqhIMVg6XdpJY/EhAWWJC
 HFe5pwfBMCaJ7kseoZg0VTYq39WJUr2S7/+SkkL97sPDAGP/CM8fQYW2sKQqI4VcoewWmwW4Yt0
 RK5BFtXESozLvDHNqCu13RnJlTQLt5I1QUN1RXVYduYOYFFltBguB0eZXSDC+dUAdA4a926VGF2
 KGKIJrStJZMxqY9UOC5OA4Axfw
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id
 98e67ed59e1d1-3b41c906b61mr30125493a91.24.1796021833053; 
 Sun, 29 Nov 2026 22:57:13 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id
 98e67ed59e1d1-3b41c906b61mr30125447a91.24.1796021832364; 
 Sun, 29 Nov 2026 22:57:12 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:57:12 -0800 (PST)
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
Subject: [PATCH 4/9] drm/msm/a6xx: don't leak the SQE vmap in
 a6xx_ucode_check_version()
Date: Mon, 30 Nov 2026 14:55:07 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-4-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: dn8-Bt-6BmvwIb69xKkIhtFerRH7wkao
X-Proofpoint-GUID: dn8-Bt-6BmvwIb69xKkIhtFerRH7wkao
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d1e4a cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KQ00_ic-Em7Di-wmm10A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXx6bYZo1TjmQ3
 XLSJFRU6EoM3vt3m4Nv4l/sKvQWrT+vJTXR4Hq8VCoI35TR26XiCLEYkKGXUL9HtQA4jlVYeMxA
 JHmrpeAPJr1MWd3lVuxyMFyHIS/CQw4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX2DdjFfpfYwhv
 kFCbSOZ2m0daeWUWChwB0I+zgSQ0Hj2Gg50m5TziMz+V/G+Ja2jfhgyEPnDBlW9sRPV5DoJ5p2b
 c0sQgHYA6Po1c+hU5ejTPv3l/vp+AO3F40hQ6GnWvFmlME0txv3Q9RIw4A0WrAMvGF79PikyWzr
 SSMjzTReD4hLZtbejb0NlW2dHr/+Fqy3UsUIFHmBMciYOGuvqC8mlsAgsvkeTqojdnTfNYAq6MG
 QbEzwhGIU1ERVn0wGHN/zhWA/eR8U0KApwtLUwdNHuycG76FARN0wHNEuzbXj/J+fRVw6z5PN0Q
 9l1vEP4tho8igMjtVpuxhCVRD7jkkmGRHVdEX+hrewG1783ZWm3cVpkKz1teBT09qm8qWecjVQw
 WCF9tFwp43tzi4ZZ6yDpEUQQANuHXPH6essJlmLVpMKGHTbatFfzYZhbaY25N9o1dGEcdL9La04
 j8YV7hfXmDIbTChrIDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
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

a6xx_ucode_check_version() maps the SQE firmware BO with
msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
still vmapped, and freeing it warns:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Go through the common exit path instead.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 3e4afaa5345f..57fede45e044 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -995,8 +995,11 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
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
