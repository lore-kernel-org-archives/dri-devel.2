Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C7F606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oMW2XkRF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X46hBoGw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0448610E243;
	Mon, 30 Nov 2026 06:56:59 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9069E10E243
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:56:47 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5HMYX3367656
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:56:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=fkJ1Z9iDCJKJIM1zT5sIdx
 CKPFwldmabWl7DYFXb2k4=; b=oMW2XkRF343ZCik7itdcS1L2RsMGOI3UCt8myo
 Yd0HZ291JovCWLLT8yCZ73tvmxbl1uIIviOUdSYqFOv+WZkujfMADNbwXCb26Qya
 MfWsF63Sfiv4DzXRmvxI+JnPalXTmmhdgXkYoUOh+JuOa8fNfdUC4/Lg8tdB0ch4
 iHA1PQQk1zyqeVh+lemCSsa4tyY6oBwq05cREP2GcK4hikb+siYkt9S2XLsdCIzQ
 cd6P4RUASUp/BB0Fh5F+a8ha9VYddsef59w4yxKga12U9yM8m7q0GaajrvdSkoEp
 e6LWmgm5jVU85DMv5NbXTpbmTvQBQgNo5XbntR0V3D2GWLDQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhg0n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:56:46 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b456fee3b2so7702768a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021805; x=1796626605;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fkJ1Z9iDCJKJIM1zT5sIdxCKPFwldmabWl7DYFXb2k4=;
 b=X46hBoGwRYFAjEl2R9Wd915yuBlAlA0Z8S8PIpSGfKHLTqk/VVVB8YBHD3Nr/bkdgD
 W+ivNKCvQkMuuD7sqSl9zDjjLSRgBhB+LQzcVLjBZ/34ksgV9jNwN1cB9NQX1KW50Ikq
 UtrC63z1/aG2KQTktYm5SyRjeUQ3TmufXS7HScC0dqQsTiT8n1fUUMEb3oszJxOYAeqD
 uPQM0wR55zrV3+jHKDmpONqLghWo0uGze1d+u8tqZdwmeGXhpKnQxHrBHBxVUmpkoTEj
 JaezxZP5Dp5RPyb1GQVF6yqCdpV6KVPM0G57FK738Kn9CSxW6/HPfAYDKdxAwCcCRg95
 Mz4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021805; x=1796626605;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fkJ1Z9iDCJKJIM1zT5sIdxCKPFwldmabWl7DYFXb2k4=;
 b=1VuqYGc0Pg0axp9K3g8R4wye8441ihlRttGiyGFZYO3lOIzLea0F10HnjxmjxYOLLD
 P/5pCuHWldTR/Ni1IivasqNC5EytSAM+JVJxWzLs1ZNvzLXhmal6FkZaRqh7M+msVavs
 4qHD/mDLOHbHkbNLzy87JaKyZ2fwOl84sfv1z75rBfdBCbRU3l80MuCYtcHmk/c3twG0
 1qJs4gPsPVxxDreJ1qCUNcCPkk84R2kzm3GO5YF10JEcCyrCsHGU72Y8s2HgFzqvtuiB
 QFz8l5qxQsiQEAt9EcK40Qq/8f85EQKd2wrQoxiUt48/0b7WAXceGAFe/G7LHhlMFTe/
 9boQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE+QYR/qPXoJbRhFqhTrmDVPH6O/GyxxlPDNeyGn8DWzWTmeMvjZ6hcZS2fkJon1zpsKezaoE+ng+s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9GtQOQkAH2wG17vDT34Jbr9H2R9K3HVDbmoUkQ/Pj1VhydXK6y
 KydGvRS1P1MrjaqQIVDicKYcIMTpYaY2A6yx5JC+aER9IknCf+ib2D+rRT1bSSVYGpJ8oi9yR6r
 q5bQRpCwnBnNRopDuewg/yiRZFlGACxoBW6s7x4Mt3zjvu/GhEkDZtAQ5A+9pGIQhxTvI2tQ=
X-Gm-Gg: AZFdTZeqQiz37l4NooMKXfSimYdJmKWOpfuq99EJKR3/v2rzdIhgnvxppBq9yWkmSVu
 /Y0/3Ds0Edau0FKJM4o3YLQbyQayh/MjirkOtzFH37C+2JFwHmWpBv/CL7w5RAZRFYnr5iwQGP/
 y/gzDDbXTKpafgBfSckGKUj98STjcyfnDvBUwWpvLCm7DjcClBhAxy+jgyW53xnsfUxbXrSJFwv
 5nZcPz0X3fdll6CRrIVFV6dEMDs/fE3C6Q4dZelPLIFKROhiiMyPlnIfT0htJ/ic1sRqiiw57Cz
 WpnOhjBNN166QVO70Xh5x9Dq/rEi1exs1U+udY3Pc3L/40s5b7s+9H1+H0lY1IXlaT+eCKNI+5C
 bAbugvRD7b/gspt8AWsMLaHDAmh20l84J7Tvg98zr+xR42iiP5deg5h/a1xewXfzIYqsVVY2r5/
 gUBgvo9A7HpUG9zUdr+Xr0Uobd
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id
 98e67ed59e1d1-3b41cb3e4b9mr25888719a91.58.1796021805136; 
 Sun, 29 Nov 2026 22:56:45 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id
 98e67ed59e1d1-3b41cb3e4b9mr25888682a91.58.1796021804554; 
 Sun, 29 Nov 2026 22:56:44 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:56:44 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
 quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
 jordan@cosmicpenguin.net, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 0/9] drm/msm: fix unbind/rebind of the msm_dpu
Date: Mon, 30 Nov 2026 14:55:03 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261126-dpu_unbind_rebind_display-db9931c173dc
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXyh7VhJbQMQiB
 o68BhQ7pfolyAfKMYMa1LnctdmxAq21KJjqCaaY0we9PJ0xIzg9mKvJK4cf2B4SzLjhZ8V55C7I
 i8GI0jSp8IRyhPuuVB7g0tlQ2YglTy4+Cep8oU2nf/9hiIrjeUesW25gBWPn9X0WZgwVNSl6wIM
 bkE7TzTINiCTpIaTRiHhEF2l/BxSUwEku5PDOIxskMoTwOk0YATsqTGQ3Piv2Icm9Ct0+k0nkJI
 Y+LtWcnWnbM+cI+s2HAjDrQs99jvDG+McFhTrr97RsCOqm0vA2hqJaVHrZoM2h9B75u9N1t7pQe
 6Xj6kDs2IzbQ+M/UeTS32DQ5u+gF58P/3PmAJojYzRrnfFkgEXl8D5yUJ8z0XhKeXLRK4U8nx0Y
 ff6UNi7pdjRjxb24MycQR4W/ARPLmquf8/AfVSFMDb5yvMnYP0oYXU6UVDmnmizJN1JtRAy1gWz
 UBOHPJ0kH0T/t9EM+7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX1o91cJQOiEM3
 2BZH69ihpmwDvl8NBRdDN00AUs2dKgMta50xJlYAkMjsRcOIX8gzrd+BfcF0xkLhiHMyofE+gPn
 GK/EVfdcBnLAKhh9O9OLfhrYdKi9k04=
X-Proofpoint-ORIG-GUID: GTgJ_uAOfXU4OoHjcAv7r-KJRNnqTYT8
X-Proofpoint-GUID: GTgJ_uAOfXU4OoHjcAv7r-KJRNnqTYT8
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d1e2e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=A1CnQOiN6h4nmgTS6QAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1011 impostorscore=0 phishscore=0 spamscore=0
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

Unbinding the msm_dpu component master and binding it again fails in
several places on X1E80100. With the GPU firmware installed:

  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/unbind
  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/bind

By where the failure shows up:

 - unbind: the self-refresh entry work runs on the freed DRM device
   (patch 1), and buffers are freed while still pinned or vmapped: the
   fbdev buffer (patch 3), the SQE and shadow BOs (patches 4-5)
 - bind: the eDP panel was freed on unbind (patch 2), and the GPU fails
   to bind because leaked BOs keep its VM and SMMU context bank alive
   (patch 6) and the GMU rscc/PDC regions are never released (patch 7)
 - first GPU power-up after bind: the GMU is warm booted without its
   firmware (patch 8), and the PDC left asleep by the previous GPU
   instance is never woken up (patch 9)

Each patch can be applied on its own, except patch 9 which needs
patch 8.

Not covered here: removing the DP controller device (rmmod msm) still
crashes, as the devm AUX bus teardown from commit e2969ee30252 runs
after msm_dp_display_remove() has freed the AUX channel and cleared the
drvdata. With patch 2 this happens whenever an eDP panel is present.
This is independent of unbind/bind and will be fixed separately.

Tested on hamoa-iot-evk and hamoa-advantech-som-5830 (with [1])
[1] https://lore.kernel.org/r/20261112-hamoa_come_dp-v1-1-a77597e29e04@oss.qualcomm.com

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
Yuanjie Yang (9):
      drm/msm/dpu: clean up the self-refresh helper on KMS teardown
      drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
      drm/msm: unpin the fbdev buffer when the fbdev is destroyed
      drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
      drm/msm/a6xx: drop the shadow BO vmap on destroy
      drm/msm/a6xx: free the preemption and pwrup_reglist buffers on destroy
      drm/msm/a6xx: map the GMU rscc and PDC regions against the GPU device
      drm/msm/a6xx: cold boot the GMU on the first resume after bind
      drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance

 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     | 41 +++++++++++++++++++++++++------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h     |  1 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 16 +++++++-----
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c |  9 ++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c   |  6 +++++
 drivers/gpu/drm/msm/dp/dp_display.c       |  2 --
 drivers/gpu/drm/msm/msm_fbdev.c           |  3 +++
 7 files changed, 61 insertions(+), 17 deletions(-)
---
base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
change-id: 20261126-dpu_unbind_rebind_display-db9931c173dc

Best regards,
--  
Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
