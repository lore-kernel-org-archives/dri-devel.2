Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1187606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lR7iFJml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AGzt7HUd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 425F21120F3;
	Tue, 15 Dec 2026 17:05:45 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B2DC1120F3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:05:33 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFGwxAa3110068
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:05:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=MW3DqSGNXltKozLwlFWNNRFQEfwxS5ZVYs5
 OrZPAlvw=; b=lR7iFJmlnb0I82EhkdMUUBD0+jynfCHjtfnaBnL80u8oGOOU81F
 SYrcvm+u7Hj7Bym9AOdHb3ntMoJlDpYvtOnL5lzQ4bM388Anm04ctkS1dkKf6iwD
 /igYLp+GLmiDEbIaNPI4Z5EK0km+8ml7ZeFyM/S1YJV1tsSVBaGsQ7nglkcUiOhi
 qc24itftzbg9f/OAnh+dG6E9nsGW/xnK3U6J1td5MTyRjl4NM3iWs5zlcvoqUHLS
 7bvG/sEDthD7vLwnW3Ua4Qb0V9FImz3yT/j1bNCSMuMJYrBMuaDmVGvh7wgBwxiG
 jTooxGJt5Lc1PBE1xfu/j4+jL5w+jj1yaLg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy433bb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:05:32 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b37869f851so15714427b3.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797354332; x=1797959132;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MW3DqSGNXltKozLwlFWNNRFQEfwxS5ZVYs5OrZPAlvw=;
 b=AGzt7HUdtP9eYYJtQypxlbeqgn6Rvf7TUT8LfQN/4/7EzwV+qqJVmDPuyejKqIWhBi
 JpYR19JpkC3shd2kO5HkUP74xOXHWEd8H8FkOilqQiG1hLkhSN9+L1huwRssY23+Vgyj
 sb/Uc+xc+t0ivt/ZoshYhWHJLpOb8aMt3l6IH5luYHN0Hd+SbHxpzbieVs2ojsPUNk+W
 nVpMwyYicXDVDCTCUhXmG87gRfhXjggBZwL87T2Zj376lTMXFDDFzffIUNSvGLiFz9tb
 luC/I4ybZ68SCen0fdu2ody8NyLUtEqbqRsD3s9gPBrrLcLtXnAyRjZYMFZXHfO+DBvP
 POCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797354332; x=1797959132;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MW3DqSGNXltKozLwlFWNNRFQEfwxS5ZVYs5OrZPAlvw=;
 b=RmrUOMh0G+P0ULwCpD0aHeXdyDrH7lFD/RuGXCevOEOZrXeQy/V4lxKUFc3vaX/R1u
 KBIZvahYi6x0qdC/NYxEYkX7qMPHNHC5Cl8MTNAiTiIaeuhIqDhdtl29Uiwb7rcsXvd1
 kvSbzktArbj6cDrnJrS3ZYvq9TLJK02LJJAwgjgwKJSFPYCr7Pdv6gZI7FYYI5N7K1rS
 +o4YNlF7MctoCuRMstc3kvGV6HYKBmRhVgM+0gXMwGMU+igHtwq8k14tqPqepM31QNJv
 i7s+S6XHjiZANOfkq+hJS4rmxf0aIuZ8e9mfUGwIDM/bOwX9b/I1bbo7bLn0/lXh2sVr
 iisg==
X-Forwarded-Encrypted: i=1;
 AL+hErHl9cKLMrLD167x+pysTvwcECHU0deDwpT5zCjJv3c2imApyHB4+x6RAagGjqzhsa5AtcOiU/emCqA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHg2lxuX5NapfcLMRiGcC1BgCFVp4dsHPtdvCvi5FfgLzqP4/ZP
 9NdzSEECjRaEVCcfe9icthRhYZXBwOR+/g6hY1d/POyfwSI0MvguOzpoPsct4QsyLAzRaExWWRa
 9aqpf1tXhg2EMNOnvgy8StGGawnJO98Gf61akfa1IxDJ6KQl/zPB8BLCxQCSswSDGHLpTaj8=
X-Gm-Gg: AZFdTZcObSnH5ngkJHSZlLSlLtNII0KOr/VqihdbRbS99pguoQCu/Ff8hKqxYUXE3Ax
 husmzVSRv4xqZWCnXYeNXnjeJY/kCVCSa6my6i7i4GyLpytrHFRLq1MKhmKgzqX4LVem5Mcvdwz
 JK40xLz9lZgcxtQpmaPGU6FJPxEggxfECci+nymtoVGHmWw+TMn4tnqnn1247Id3Saaih0/UuGR
 xhpmt4rEg17fvYXsOx5pBa6i6o8xES8gfeUBITASC/CUXQcFCc8hnhesxD+Y6ewEfNH4N+R/d8S
 qPgVxY0c9iUYs5fPmgXIX1oOe5RXbzLumii88x80RXJuzeIj/9eI6amsOfy+qeISxt9ANsPWkIY
 svYHNfe6N6bWnxwMaPA53x+OTZpdTUOQdgsPefe0L+UPj+NlACMQWHH57WlUZ/CzJLrw15b3zWm
 nAc/wooGMxavT+uuEX4AJn1aRMHDWOJ2yd+45BbLAOfLt2
X-Received: by 2002:a05:690c:a407:10b0:8b4:d882:4a14 with SMTP id
 00721157ae682-8b7a534c7fcmr8429787b3.5.1797354331160; 
 Tue, 15 Dec 2026 09:05:31 -0800 (PST)
X-Received: by 2002:a05:690c:a407:10b0:8b4:d882:4a14 with SMTP id
 00721157ae682-8b7a534c7fcmr8429477b3.5.1797354330421; 
 Tue, 15 Dec 2026 09:05:30 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net.
 [108.208.224.205]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a846316esm11783577b3.30.2026.12.15.09.05.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 09:05:29 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: [PATCH] drm/msm/a8xx: drop the Hawi GMU CX regs that abort on read
Date: Tue, 15 Dec 2026 12:05:28 -0500
Message-ID: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21735c cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=9sfSWUXH4CrrBqCxEskA:9 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-ORIG-GUID: IMLjrg7NzCI74lSlNpVE9ZjmvebtL5xF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfX0i4dZ2QBTPr8
 poRL7tsTkKif4m559MmkRsIyv27K1inyuf79fDGmk8bJP2c2ApsPD1lniqSQ+g35xe11W8Kyvee
 BzO+ez5jD2y8IDXFXr1ytRSWVSbNvk7k0OYGOodAWsVNUfq4K9a6H8qSymEGBKChDGg5D+T+Wpu
 Hxceak6teM2u6+q+oBOirfkrIQqsEDKJK8pIblOkbxIB10UDqS6p3jC/RQvIrdsn4ZgJ0v68d2X
 YuQlq5Tuw0/ZJOQfqcwpHHP380JyQ/HQqXy2wB/ayVNh05TFEDPYA7CwlTOK8Jo3NqsHgeST8Ol
 gJgY0Pjw35zDzZW7ykd5lqxcxj6kpP7kWJeij1iGWIu2FjZwEmQhH0TnRALHI5iXiLJyCGgqBlp
 8C1ddoIe5u1927F8mWObpLMsbOwC/64+g+hecnoeH76OR2CgoUCYDcDocsAfCeAxF0tfY8jOHvg
 h91yPAWjABWIdHpP/wA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfX7fdGeWfBnbwY
 vjl/fAhzLbJLjiFyD4X3fg6l3Rg4sJaZhcHdhfHMW1U8AKTrBlrpe9w6M5gSsojiH7oiw2kOaxR
 hjRFeK/HgNMI0egVmm7sQRZlecwFLQ8=
X-Proofpoint-GUID: IMLjrg7NzCI74lSlNpVE9ZjmvebtL5xF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150067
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

The Hawi GMU CX snapshot list ends with 0x20415-0x20416, which the
downstream firmware access-protects. Reading them during a GPU state
capture takes a synchronous external abort, so both the debugfs gpu
file and the crash capture in recover_worker oops and the GPU never
recovers from a hang.

Neither the KGSL gen8_11_0 list nor the Kaanapali list reads this
pair, so drop it to match them.

Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
index c701b74173ba5..b17b3ba2f4ecb 100644
--- a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
+++ b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
@@ -537,7 +537,7 @@ static const u32 hawi_gmucx_registers[] = {
 	 0x20304, 0x20305, 0x20308, 0x2030c, 0x20310, 0x20314, 0x20318, 0x2031a,
 	 0x20320, 0x20322, 0x20324, 0x20326, 0x20328, 0x2032a, 0x2032c, 0x2032e,
 	 0x20330, 0x20333, 0x20338, 0x20338, 0x20340, 0x2034f, 0x20378, 0x2037d,
-	 0x20380, 0x20385, 0x20415, 0x20416,
+	 0x20380, 0x20385,
 	 UINT_MAX, UINT_MAX,
 };
 static_assert(IS_ALIGNED(sizeof(hawi_gmucx_registers), 8));
-- 
2.47.3

