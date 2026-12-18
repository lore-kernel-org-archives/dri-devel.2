Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555D6606A33F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MgW4nx1+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1wHJ2Cp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BBCC10E68A;
	Fri, 18 Dec 2026 12:36:04 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A3E410F0E4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:35:53 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBg48d173456
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=xrAHom4qyRSahQ6QnoqgHn
 sNbb8o20H2bT3zSu8J7N4=; b=MgW4nx1+enGphmsb4dP+4uOBMm+4gdSKjCelJb
 I2Hg7y3PUqVYe4LsLMzj4ab37ZH6OC/EKbYB+Kk/T5d2n1gmvaiumiyo5j8izYum
 tClfCJt3PGBHA4yOafTeFxqO40mNZroR+KoNAWeNhVzD+uOCy0pLGaF2FH5GDbjL
 2rliou/v/jorYaTE+mr/EMhddYr4B4jwjFxcVRp0SbchxUq9b2TU21ZtiIW1ZJBr
 64CoWFPr63vVnQTUUDRsFuk6nuWtJQCApQz7kk2GSdgWIdtK+lBGGwFfaLFpydcT
 qestsbl+XrgyVcVrFouB+rFjXrc03PaHfZ7pE+6l52yXUH9Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vssx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:35:52 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b966ac19f5so546592a91.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797597352; x=1798202152;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xrAHom4qyRSahQ6QnoqgHnsNbb8o20H2bT3zSu8J7N4=;
 b=N1wHJ2CpzN+2sTpEPAYSP5VIE+omT+3LOp5w316Frj3u7894t7oaMrlBcuLq4yc9MX
 QQ/2tBNjU8wYeLPL3XYhQLjNdCFL1YYS7g61hP/LkpHVZd5wn/wwKh/YplXG9SaOgkgY
 YcEX13O4obZaDm0g15wvO+VXAGPQ+NPcXsJpuCYcw3Byexg1rPkoTtW3+z+dS6vpGNwr
 6r2tfK4NTIpRpjhfYTHUcICz0BwAjzO+gw394BlD+zuiqMx6iaw0BmAw4U3sPQ4t1IdL
 5k4ZGoJLKIJSgJ5/BsEq/D8hjgjxXfO/6sPhx8PMYwnwxA92dv7blKpH82RGsEGPl1PT
 NC/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597352; x=1798202152;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xrAHom4qyRSahQ6QnoqgHnsNbb8o20H2bT3zSu8J7N4=;
 b=2IdnQ8a2nadm1dD/+aZkKlVHxk1VkPOJ8vH3oqbzUeQEgxLNMJDeG0Y4PhK0117/f0
 QfjtNmZ7WQSU658jfWlF1NtmqFPlwyK/zTgLG3TrdPlE8NHBRvaWIPEZU5FUz6w/TvHO
 o3griRhSPNrf8r/RY8tGOEMxinUkouxK7+qfmnMyfnD3L8BY8icvj+QMKzzKYnXSRrwO
 Pp5prrF5F47r2a+8laKo1o/NmY5+dtK+DmDNSrlqhSWHrlN0VOP7zpqkqtrAJKU3rL9Y
 gycpDRe9j7rflBAtA6JT6hTXrdAr4VsWbG4zLOcMrR52QijvjeahI1gmHeO9as2WOKLK
 ccpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHpXDKkOo96B7IFBDAmAOjTiseEH/iNZCMd4bbRnwNJQUbFScC2rXSI/qS0Jk3Xgt+tigKNkI6dVlI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHBuWeZd0Mq+3J7hzQZyjgS8YMG5D4kd/HSxMsaYG1PaXYgaftG
 tPwc83/wpAvA76LJ+9BsgUGzyBpTt7krFC8e4fqwh6axVjk2iL2KnnjH+GRv2IocVdEXRSMuSVb
 cgFV6nQ0/vmSIpE2evBuA77WfL26CojMoQyD8akWUA8yMsXCIEc4b0xM08h8ib+yUY9WujyI=
X-Gm-Gg: AZFdTZfn/gxXhJOfDEBYb1LDjfDcbZhrtPmMP5OILNyIlIy+6Fpxq72zwvkVJQVLquS
 Z2hbDTKuPie4KujxTq5cchGtYHe7jkFg9RwwVXQ+U7aOqQYqp/Dsme2TQJm+E1u78RCs1lyoH75
 2ANo46ZbZUL2H+fTm2r2kz7b3DhZroRhtKc/LLEX41Eg4UExAmXjhspB+QABAfrQgUnIWrzvLrc
 Ln7oq6SD1++f47B/AJeoQKxbAvkbZfLbVUFMjh/0OPaQuN1DqV3m87FQo/sJs2cXJm9+34zjTPF
 xE2u60hIam8/n5E4FspqtBst5TenQuA7+CM2prIRB6siKyhuHkvFaHzKJyzQ5lPaVRUEIMl/JID
 sapj73wgS3S9DlrMkCq0s5Wjzb4XzuEQ/LclB+VGBg6Yba+utT6Gype219Gkzof4t1XXQ7NZMuZ
 81yHkO9xSHXGE=
X-Received: by 2002:a17:90b:2f07:b0:3a0:e568:ed63 with SMTP id
 98e67ed59e1d1-3b9700071a7mr2659389a91.8.1797597351379; 
 Fri, 18 Dec 2026 04:35:51 -0800 (PST)
X-Received: by 2002:a17:90b:2f07:b0:3a0:e568:ed63 with SMTP id
 98e67ed59e1d1-3b9700071a7mr2659350a91.8.1797597350866; 
 Fri, 18 Dec 2026 04:35:50 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:35:50 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v6 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Fri, 18 Dec 2026 18:05:35 +0530
Message-Id: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJgoJWsC/3XQTW7DIBAF4KtErEsEg41DVr1H1cXw11A1pgUHt
 Yp894IrNXUVb5CeNHzzNFeSXQouk+PuSpIrIYc41iAfdsSccHxxNNiaCTCQTHFOx5gstalQO1H
 LlAbuxYBOkfrjPTkfPhft6fkn54t+dWZqRJs4hTzF9LWsK7zN3ZcLp4w66A0bhPFcy8eY8/7jg
 m8mns/7+pC2oMAvwRmHNQGVQECt0Ku+s7BBiBvBuVwTorUQVmjPHJhObRDdjQAm1kTXWhyUsiD
 QswE3iP4P8f8W/dJC4EEOghm8R8zz/A1zzSeRywEAAA==
X-Change-ID: 20260911-nord-drv-dt-d09b21f37ae9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=5738;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ZNFgfmNJtYNlvFD3L2pw60GGBpQ6CgwVAdT20XC6VHc=;
 b=/CzFIf6tHX51smw+8gL8cWDQFTOp04/uknIMpYr7G+noWmxJRmTOGY+331HxhcfsatB4f6t9I
 JKQIrwjh2ZhCRAicGNitgbifU+cDGUymOR41cNqoud+qDbcsx/mmjzn
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: 12FF1J9NM8TnlOUC_ZHeHquL7xkoXsdd
X-Proofpoint-GUID: 12FF1J9NM8TnlOUC_ZHeHquL7xkoXsdd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXz1uT4vmJtQ34
 XUUyPiUK/70SdOseT0KAsn8wA0EkmeZdLXP1/zuGxdpQKhj7Rhzd9JnFprel3X1uyaQ+ewh8otS
 mKtEy+wnciEtW4Bc9a0TuMqv1K3bkVieLoxZp9nkuWkntJrvplYGrJ98XzyZQBRY4wsZrMPDWNT
 IMV/3qovBNWypQ2cQCOPg2Gd37zKnnXTX1LWgphy5+lml8A73yiMIOvbg7KHcyvJoqn9ys+8Li7
 TeJLkAnQsaBHBrZDZs9ZeEp/eC9uU3p2yfzNGEdX34DYGgIBDBs+pjXBFztJiY9w+OsINE2taAE
 pHKzkfSerBPPqIen3Bl4SRh1Y96JjwMI0ipm0csrj+LXhZHDXrVsH7piVHu+8ufYt3ZrwoF2f8j
 v5TPQZz/DjapZvdPsSHj7PGg7a4tsRBoGwmepGatI3gWiEwv+C4c8iHRam+8cHnv4iQKrTTe6Oy
 SkdGf6q+y4nX9riP8Vw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX2gogcmjkbkd1
 diNvWVnWRM0lv0NeH/dGc29UI+C467OP0VgY90RqOsSLakDmv+g5er9JBFASGDthFTHc9OL/Rqo
 GvIw0F9nsKw4gdLjKIo4SqfT59ejYw0=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b2528a8 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=by-Nl0hLMZG5j3vKSU8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180049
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nord is a Qualcomm SoC with a DP-only display subsystem
(MDSS 12.1 / DPU 1499A) and two independent DP controllers
backed by eDP PHY.  The PHY uses a different register layout,
PLL/SSC coefficients and TX signal parameters compared to
all existing SoCs supported by the qcom-edp driver.

This series enables the display pipeline on Nord by adding
DT bindings for the MDSS, DP controller and eDP PHY, DPU
catalog and driver entries for MDSS and DP, and full eDP
PHY support.

Tested on Nord Ride SX board with one DPU. Both MDSS and
DP controllers probe cleanly and panels render correctly.

---
Changes in v6:
- Corrected the WB_1 base address 0x64800 => 0x64000. 
- Corrected the interrupt mapping for intf_9 and intf_10 from MDP_SSPP_TOP0_INTR2 to MDP_SSPP_TOP0_INTR
- Unify TX_BAND setup before resets while preserving legacy sequencing.
- Link to v5: https://patch.msgid.link/20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com

Changes in v5:
- Addressed and fixed all the sashiko comments.
- Sort the msm_dp_desc_sa8775p table as per IO address.
- Fix Nord DPU IRQ mapping by correcting WB_1 done bit and remapping INTF_6-10 underrun/vsync
interrupts to their hardware-accurate indices.
- Update Nord DCC calibration to correctly handle 1-lane mode.
- Use the existing function definition instead of adding new one for Nord.
  - qcom_edp_phy_com_resetsm_cntrl_nord => qcom_edp_phy_com_resetsm_cntrl_v6
  - edp_phy_vco_div_cfg_nord => edp_phy_vco_div_cfg_v8
- Link to v4: https://patch.msgid.link/20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com

Changes in v4:
- Add Nord DCC calibration.
- Program AUX_CFG2 and TX band based on link rate.
- Drop the Nord specific header file and used QSERDES_V6_COM_* existing header.
- Drop the R-by from patch "phy: qcom: edp: Generalize power-on path for per-SoC overrides" as
  the patch has been updated to add the voltage and dcc hooks.
- Link to v3: https://patch.msgid.link/20261116-nord-drv-dt-v3-0-e3d3bf0e2c49@oss.qualcomm.com

Changes in v3:
- Used the SA8775p desc table instead of adding new for Nord (Krzysztof)
- Add the bindings for Nord DPU (Krzysztof)
- Split the patch "Add support for DPU 12.1 on Nord" (Dmitry)
- Squash the edp patches into 3 patches. (Dmitry)
- Link to v2: https://patch.msgid.link/20261012-nord-drv-dt-v2-0-a2ab9af954d2@oss.qualcomm.com

Changes in v2:
- Reduced the PHY patches from 11 to 7. (Dmitry)
- Removed redundent comments. (Dmitry)
- Addressed review feedback from v1.
- Link to v1: https://patch.msgid.link/20260911-nord-drv-dt-v1-0-e25c073cf1b6@oss.qualcomm.com

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org

---
Mahadevan P (6):
      dt-bindings: phy: qcom,edp-phy: Add DP PHY compatible for Nord
      dt-bindings: display: msm: dp-controller: Document Nord DisplayPort Controller
      dt-bindings: display/msm: Document Nord MDSS
      drm/msm/dpu: Add support for DPU 12.1 on Nord
      drm/msm: mdss: Add support for MDSS on Nord
      drm/msm/dp: Add support for DP controllers on Nord

Nabige Aala (2):
      dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
      drm/msm/dpu: Add INTF_9 and INTF_10 interrupts

Ritesh Kumar (2):
      phy: qcom: edp: Generalize power-on path for per-SoC overrides
      phy: qcom: edp: Add Nord DP PHY support

 .../bindings/display/msm/dp-controller.yaml        |   1 +
 .../bindings/display/msm/qcom,nord-mdss.yaml       | 409 ++++++++++++++++
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |   1 +
 .../devicetree/bindings/phy/qcom,edp-phy.yaml      |   2 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  20 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
 drivers/gpu/drm/msm/dp/dp_display.c                |   2 +
 drivers/gpu/drm/msm/msm_mdss.c                     |   1 +
 drivers/phy/qualcomm/phy-qcom-edp.c                | 410 +++++++++++++++-
 14 files changed, 1376 insertions(+), 21 deletions(-)
---
base-commit: 3d66c899971f47afb76e64507a9db656c00dc012
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

