Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9B1606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AnvDhBhJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YzskgYQi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E34F10EC6A;
	Fri,  4 Dec 2026 19:13:48 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7041D10E648
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 19:13:36 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4I6hO8382008
 for <dri-devel@lists.freedesktop.org>; Fri, 4 Dec 2026 19:13:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQ
 PX/GWIyU=; b=AnvDhBhJCzzgQL8HTja0/QQDjzRHkCd6A+klvmvTrzDNpFLHHsK
 vzOY6ZtEuKjjFwI1WiokI2YxyJlpqEVTRThF07XQgwrQugGHk05wf1q/9qalnmBI
 EOIpRBitL22nMqZ9x92ME7/tRhMo/Jh5fiFQ4SF2I1Y9K3wD5xND8vgsTJWQqCfu
 NP6QtcATd8zZjDY9XGskssYLfZJFejWHMk6rJLOxpE6Q4QpnEqEzsPNeaEE35RyQ
 8YJFZ8Z07ITP6csNYSBEyjnYjqXfdsW8XWpud3FfAfC9Nt0EN06By71Ok0hlYqOy
 esagoLKT9SqjjORc3+CaXJHasL2abfeURdg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qtng4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 19:13:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b5dd3ea77eso1082332a91.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 11:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796411615; x=1797016415;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQPX/GWIyU=;
 b=YzskgYQi2fvh2f/VK2qvWEG1YnVKvNN5YXQVlVSCQrqabGdRRAM64owzymQPfwxLBH
 2uAmwKiNJj7txFyeGSpiary5UQvF6LiRZXgyx4AvPbMpT5EWh8YCcz4nmNZwrfAeKtup
 kkfOBN3gm98alSiAL93oXwLMEXcuLsqIEwoCuVX6/JOxeaxAUk5GfddvxxYO/MXW8ZaG
 Bh3eqqgamis3LCr+UxByL+wdrau74abat/moaGbAJtdxVhjwzcfEVVp8zWqK9gZdzdLE
 cRIqaDxeG6Y2/GoXEVa1VUULkYZwt3I3K8ZTSjEAHDQqKWycFUKIKAwVIDyayDMPVDU9
 1f7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796411615; x=1797016415;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQPX/GWIyU=;
 b=eSaZA2NXbGfEcNFQDtBYtluHLaWlBYiGUkGR/Wtw3lYzaN67D41WMy84waxeRPWSSY
 txuan65i3IABqHn6dQ3g9fXS9DC62Otx1KCppbYxodQWcdsOqay45JCluHJVRHGcXY5y
 KV/0uIilPkznZZQ3kaveD9Sj+Bm5BfnczFyK8jyv6qcCJ3c2P0vx6beLqGGI9o0Cvdyt
 nTDx/9Futbee7BCSdOmU9W9XcFmGJBx33PSq3AmA6izjV0x6HNlp8tatfudmbkixRjkC
 oUhvucEdfbYrPXy+UMY1IhuR/DAjCCdxU8uUUt5PV9BSt7eByxBVKfmKXIgm8oBfWkru
 S+fg==
X-Gm-Message-State: AB4q+uFmLg72SeVJHHqxEv2Gs5mxpXRyzF01rCSEoiUrPUgmJ62Su/V0
 jm7807WmLb5h2TB5zxwiw6WPQD5eKQCQGx3hghSmZYfm4ZRtYiv2DyGkvjgckjid4zCjtS3H9nV
 2e6kKtB0qjy9lyO8YVvMmoOFbOaAg7LO5C62zYeFomLf9ii8CAkbwT9f57bu5k1k7zpCK8hBy5X
 ODZ0Y=
X-Gm-Gg: AZFdTZeujQRKuvsSUsLxJJ7E+4f/BLYZYprh4r8Uak7VUm9wIbDpfpjqGa6Su3FuXG0
 EgOtayfDVFwBjsN5CuSIAaVo/j/0myaLWjIVepp+1bcwShQMEMLtN1fuLWdzj+PahSx292vnjX/
 RK2NTkWvySRqis1pXw2fXBKMnZNXNEWoaAid6k/zS8KSZNRh/m8mv0XDoitHAApq1pvcYJEN1gk
 SjimuoFsLdj23vTYgftjWfocXRJU2dzg+3ElWNpT12DtKjwH+Ii5k8p8W8xxsbqoXIQXuN8zdxA
 X7SrB8A5QnHtBb1K3W6GOW9xX21S2t79c4uGp9e9JFhUZS9myyw7hM/s4a7Z9Zi85YvGZVh5O1z
 SxwpVqWzG8dP70wWrUqKf2ej2kyuCd/u9NCb97BjKWUJfyBVY0OoxITh69/xRrFiAjcAP5Wr74i
 AEOzsdnPQ3BiRRcMVlpZP5PWeTn9qG+7RRGzeOWoIxXmvnPsZlgXijIXo4mSCaJQ==
X-Received: by 2002:a17:90b:3a4d:b0:3b3:b36e:8c3d with SMTP id
 98e67ed59e1d1-3b5e0670b0amr2323018a91.62.1796411615288; 
 Fri, 04 Dec 2026 11:13:35 -0800 (PST)
X-Received: by 2002:a17:90b:3a4d:b0:3b3:b36e:8c3d with SMTP id
 98e67ed59e1d1-3b5e0670b0amr2322999a91.62.1796411614824; 
 Fri, 04 Dec 2026 11:13:34 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d9893asm10579195a91.16.2026.12.04.11.13.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 11:13:34 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MAINTAINERS: Tweak Adreno GPU file paths
Date: Fri,  4 Dec 2026 11:13:22 -0800
Message-ID: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b1310e0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=vp4DtHCb_Zr8ewMeamQA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX5POi1TmMyStw
 S9UWKR94s5rf6ZeIliKLHfhgdMsDPGPzzzKEAji223h+V2UR+z0FTaA1DOEAEuTStv7IoP6aBXA
 vpUuMLmQ7fLQyMogXAxCWqqS8HWWhjzW513SK3v0vJgG5cxM8gs8KbMis6f0BGE7NGf/6juHYS9
 +wxoVdlqyjgEkRJYNKtjiNTxktAl9oGUWuIrL3IFXftxJ24UNh57TiJtuax98l5gh2Dc0igL4/X
 H6IuHSdqzc6JfuFMlCnKjckEb0gPzf+b6B1nT0SmMnzDnP4SzJv3Dh2iPXBRPEW8JRpnlvqwplL
 1oKmYffzG1BsKb+iLiUnwPcD7/J5LGgLVTdODbusYn+3F3j+NZlqChBKdVy8v6bW8FmcW69NBQF
 OHLkKmruW1zBxto1BCQPBk8HrDd7xoSW7Ft5EQ732ULobrBMlr4R7+73kWX8SDPAosYdDIKKqCQ
 LEXD8OXmFwgvNmeJiVg==
X-Proofpoint-ORIG-GUID: HsNf9xY7Q25ZMsfydSmti5WkW_LFsHak
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX+UGweWKd6NfO
 FoxTyzmthK5g0KAXYaLnBHi+UXCHsMC7ossqh15fCPZw1HAtd3UethX4x29/HQJRUHTUs86LNYU
 ZLHfupZPy2Axj5nNzLrvO2ncMEtiWEA=
X-Proofpoint-GUID: HsNf9xY7Q25ZMsfydSmti5WkW_LFsHak
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040076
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

In particular, include msm_gem*, msm_fence*, and a couple others that
are GPU related.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 MAINTAINERS | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3091a3e37f47..ef2bdda8f44e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8289,9 +8289,14 @@ F:	Documentation/devicetree/bindings/display/msm/gpu.yaml
 F:	Documentation/devicetree/bindings/display/msm/qcom,adreno-rgmu.yaml
 F:	Documentation/devicetree/bindings/opp/opp-v2-qcom-adreno.yaml
 F:	drivers/gpu/drm/msm/adreno/
-F:	drivers/gpu/drm/msm/msm_gpu.*
-F:	drivers/gpu/drm/msm/msm_gpu_devfreq.*
+F:	drivers/gpu/drm/msm/msm_fence.*
+F:	drivers/gpu/drm/msm/msm_gem*
+F:	drivers/gpu/drm/msm/msm_gpu*
+F:	drivers/gpu/drm/msm/msm_perfcntr.*
 F:	drivers/gpu/drm/msm/msm_ringbuffer.*
+F:	drivers/gpu/drm/msm/msm_ringbuffer.*
+F:	drivers/gpu/drm/msm/msm_submitqueue.*
+F:	drivers/gpu/drm/msm/msm_syncobj.*
 F:	drivers/gpu/drm/msm/registers/adreno/
 F:	include/uapi/drm/msm_drm.h
 
-- 
2.56.1

