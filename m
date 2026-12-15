Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80091606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARD+tatY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d6VOwpzV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D78B10FC48;
	Tue, 15 Dec 2026 08:21:29 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2C1010E806
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:18 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF7U3DW2434000
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=m3FtZtRgh5X7fG9XE6Tj8L
 Lg9EYzlbDXppMVaTXRsXs=; b=ARD+tatYpaqroX0hteF+j/8zee6yAqu77+hDr8
 s1EcUw2Irwj2xgLHDQMs9t1ZplpRuemRKayWQSai4oBVf/2uaHmBP6WYMjvGJ1Gw
 GgNk8W3y59WysXyq67Ark7TsyE6E6SERxJDt+qYMVPwZ6t4u9fwCWB3ydL9f1HSs
 dK3GLvXfF356bQTyMlg8YVGmdu5yOxX87FWkA5U7IAMCz0G2dfzEKyknPgcgg/37
 6i8zx+q3t21MqjbVxP6KeDvuffTaWs4hZ8sSk3bBBKOJwRLOwRMZkoYh6dRDCvyV
 tGByl9BGbVoukRosDnBbK2YkEV9HDmd8FwZz32cZ8QtLoBag==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e06j2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:17 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5ffcf15feso349299c88.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797322877; x=1797927677;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=m3FtZtRgh5X7fG9XE6Tj8LLg9EYzlbDXppMVaTXRsXs=;
 b=d6VOwpzVJam8ydnxZKq4Kl8iR+SlTUnd/WqDJ0RxQBkw8tyBxpwyFHmmG6EVHp9UYG
 ppKzfcJLoAZ51FB8ADs+1ml/X1dF/sWkE4sFSkFsJKULCuNHNf9xr3BeIS0rAuGD7tyQ
 m2YpKixC6MlJwq2rteo4DJUu0Iw4wlNKKIT0RmMRUsRMlnA1wt3bIJXvNu/5dWEQRQ/w
 +mv+JVMTkHv5CC/oD/JydpEDijjiC+PYmkK1JkHNDL5UlCeB+LHIcYubE2tfjWlvj+IS
 yydyi0a7wSvYP0QqtGxbhwXJh6+op+BZH5ZmXStCc2h/SgPk69BkBeEvWMDpWLqd/DKO
 QP7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797322877; x=1797927677;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=m3FtZtRgh5X7fG9XE6Tj8LLg9EYzlbDXppMVaTXRsXs=;
 b=RLrdhj8yk8Nj7aBudhY6g+tKl+Cmi9WtcdzIvvcrsJoQDJPBQRzmW5rlWO2uUWbOvS
 Hndu3aXpAplAop3sHxN+Zg+r1XlqNbM/b4PA+X12nE4Sa64ZqB7OjKAeBa1nf6T2nERr
 nzAYGLJq6J8RUo0r1Drez4dbdaMZGCmBUNr6E7jtlOqb+8Vnc+M26fu8pHJIUbWZa+yJ
 BBhBHluYMn3F2n8ktMkzsZEqozsnYXnABwEFf8Tjnyhz2CfXPfrmrCPoZ4S1oyyhws5g
 WJXK6B5tm6YFnINhuWAegXdW8SXqIaHzwbMrSo7BXikXSR+EOEDzISzuoyw/Qv179Vce
 QYEw==
X-Forwarded-Encrypted: i=1;
 AL+hErEYxyEmX5W9e7ZEWFqQWuHN++JzUj4+DDX1Qz0pWlAdZxjOGYqoagBQPvDLLU0TbmGVvcVXeNoRcR4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8nV04qOUBpY2ZjWFwYU5d0sILEQTZ9DctB+kN7DQ8gX4tcfzL7
 s6Sq4oSyAavyp+1LaATOfo+2yHZjxA6eokImkp7xHKKma7+v9JsTV4vGYTJo7ruVZ1H4Ag0Hv0O
 LYJyirnDKmiux8YjDJYik7Tieo+DWqF+97+keEaR3U0yF9uQI9pVvCgwA1Bv09r+2h5q/rXs=
X-Gm-Gg: AZFdTZeyPno981QaN0x9zmdH3RrcJJVlfQxjyRiSeJVM6TAGulEuhHKjskKNEviRalk
 /SUWELIS+wUVV8HPcWIpVo/9vd4kZYVWPLkAq9belG/U4weynsVAo2wrSRl9IlhdmM/BMu+ZzXw
 63CcjAJDlYa5iprUu8M96XBDRyvLPv/gCWkc2RAfOQYBC1HTmxjb4i2ooqeG0hgYLhNarlHu3Qp
 LKoBjYvn/HsueMjJYgji3YiFJcDDrXETWhTDerv9IwJzJOzZORi1to1HsYWeI1DWEJv8w4es13I
 7Phrfh1QU5uKWXcBVkG/6fTey1f2EobQQDVQVoXqiQVgmIaRlaOWbDvltNfyCKEKWbYYWcNAfcY
 wvjRjKWQmwThkbHzCr5DSUz408/4oVqYhDti3k1Reuovaqb3t3ZvQYvedBOllq/xcyYRnsl/lNv
 cTFCdkd0WyxDVfTQiXzmtTAU0UG69L+ZlVuSDW
X-Received: by 2002:a05:7022:b150:20b0:1b7:7637:2543 with SMTP id
 a92af1059eb24-1b783b09faamr1189658c88.4.1797322876835; 
 Tue, 15 Dec 2026 00:21:16 -0800 (PST)
X-Received: by 2002:a05:7022:b150:20b0:1b7:7637:2543 with SMTP id
 a92af1059eb24-1b783b09faamr1189612c88.4.1797322875426; 
 Tue, 15 Dec 2026 00:21:15 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:21:15 -0800 (PST)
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
 tingwei.zhang@oss.qualcomm.com
Subject: [PATCH v2 0/6] drm/msm: fix unbind/rebind of the msm_dpu
Date: Tue, 15 Dec 2026 16:19:10 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261126-dpu_unbind_rebind_display-db9931c173dc
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX7aLSARe9PGtr
 2elhdE3nyoI/BUlh/zz0C86lgvmdyEXzd6nXPheftYBNYzCdljAaEGDXFK+Zeb3t7y85P7Xgw/n
 liDIFsqe5fARHUXbPIRdhMbKKwcrBHI=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20f87d cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GvyuMhU3AqOSV7zgq-4A:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: jrCLF-MV_dkUMkKSSE87Js4i9NOthej4
X-Proofpoint-GUID: jrCLF-MV_dkUMkKSSE87Js4i9NOthej4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX//7eD2VhFw2P
 iJCeOzDIsq86eegBNBzXn6E5rLJcRnj+jHaNOybsZvXG+1lQu85lu7LzSfu95hO9B8XgEJL8awB
 D4SfZN+OzpN654cq4cl1A5bSevIrXROLQHB2vmCyI7xs/JeG9e2Xgr/Inl/txnpYKlHF7SPCZl8
 vNHQc9W1SQOBSdHC7UmlKdowtMnUGg1Pt+RlvxddHzOcVv5cLp25J/R4r9KdShorJWNCuEjQZcD
 PVLfNS2z4jDDh6/0oTwOnbpBCCBmXMCKYAE0u3WbnV2m57jJzuHPa7HSUeYIG2M4Hjws6N9Ajxg
 ixggSbTVMIgdpHm4IjiRp/P/N6jyKIlAWjpKJ3diTSPCGP8hZA2RatURdJLr/zWSuNsnBOP23Zj
 +S9rli7icWVAqTULj9FFWlkCv5l9BdORP8wmSUXVH4STSCFnU2sBUBKshUH/m64NZM/dwTjL57f
 rz6ime2urBOPyyDwXHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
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

Unbinding the msm_dpu component master and binding it again fails in
several places on X1E80100. With the GPU firmware installed:

  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/unbind
  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/bind

By where the failure shows up:

 - unbind: the SQE and shadow BOs are freed while still vmapped
   (patches 2-3)
 - bind: the eDP panel was freed on unbind (patch 1), and the GPU fails
   to bind because leaked BOs keep its VM and SMMU context bank alive
   (patch 4)
 - first GPU power-up after bind: the GMU is warm booted without its
   firmware (patch 5), and the PDC left asleep by the previous GPU
   instance is never woken up (patch 6)

Each patch can be applied on its own.

Not covered here: removing the DP controller device (rmmod msm) still
crashes, as the devm AUX bus teardown from commit e2969ee30252 runs
after msm_dp_display_remove() has freed the AUX channel and cleared the
drvdata. With patch 1 this happens whenever an eDP panel is present.
This is independent of unbind/bind and will be fixed separately.

Changes in v2:
- Rebased on next-20261214.
- Dropped v1 patches 1 and 3, fixed upstream by 5d873089cc96 and
  c08e61684c8f/8b928c37949a.
- Dropped v1 patch 7, not needed after 0d5461dd40f0 ("drm/msm: Attach a
  driver to the GMU"), as suggested by Konrad.
- Patch 4: allocate pwrup_reglist_bo only once and stop the preemption
  timer on destroy (sashiko).
- Patch 5: clear CX_MISC_TCM_RET_CNTL on GMU destroy instead of tracking
  the firmware load.
- Patch 6: check GMU_STATUS_PDC_SLEEP instead of the firmware-loaded flag,
  so it no longer depends on patch 5.
- Picked up Konrad's Reviewed-by on patches 2 and 3.
- Link to v1: https://lore.kernel.org/r/20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com

Tested on hamoa-iot-evk and hamoa-advantech-som-5830

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
Yuanjie Yang (6):
      drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
      drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
      drm/msm/a6xx: drop the shadow BO vmap on destroy
      drm/msm/a6xx: free the preemption and pwrup_reglist buffers on destroy
      drm/msm/a6xx: clear the GMU TCM retention on destroy
      drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance

 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     | 38 +++++++++++++++++++++++++++----
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 33 ++++++++++++++++-----------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 12 +++++++++-
 drivers/gpu/drm/msm/dp/dp_display.c       |  2 --
 4 files changed, 64 insertions(+), 21 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261126-dpu_unbind_rebind_display-db9931c173dc

Best regards,
--  
Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
