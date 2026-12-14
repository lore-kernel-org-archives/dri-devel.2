Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105C2606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jxl5nE6V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZdcdfYId
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 795A410E2D1;
	Mon, 14 Dec 2026 06:09:39 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D45D10E2D1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:09:27 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3fSQ12326990
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:09:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=+hse/7vKdqazkpShL6P3Ib
 +yeIpFSlzkDlKBXXRYfDw=; b=Jxl5nE6V4Uvea8/DUxAbiJ9QZvNayUBWTSSvud
 pVz+gyrpd+UdC3KN4PRNyPatJaHngeqcHwuXVKHPYX+GGS1SN0Wu5Tv3Vft3WQec
 svZCfzPYLTGY4NWsGswKGP7l3rp8028W6Ud0zu118noUH5xSTYBRZ2xAhveDwlN0
 gabrsqG5mvA//GtGjMPJOadJTqLd1iOKIgb5wNe5G2ZjaQHDt7a7HyJ2w4gN39FQ
 TzczcICS3bNPuCZtZZWmpsBQSr1GbqtYHuAKscMGszp/wbjIRwsRlrqo+3xb2isE
 VCEkda302dWnuaI5T5Ni7mUlqwDWV8lsv7JcBQ4AcekpuDvA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrmkua-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:09:26 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b42c3dba96so4030053a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 22:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797228566; x=1797833366;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+hse/7vKdqazkpShL6P3Ib+yeIpFSlzkDlKBXXRYfDw=;
 b=ZdcdfYIdWhfjSHFS/yPNiRY2g8o4IOP5vp3AW1AeH1aL9BNIp6W1jbb9tqq996Q3Pz
 Ik7onrRnM+mTMdvnImf8HL3iFOLnzsnlSo2H2Ycj4lh/DUZt0dS2/t+ye/5uUj4SNOB2
 0iJU4hVYwR+G5VD4J3tGLTdur1E3CqlAFJ0Ave2L6+Svmg7w0slqjRMFrX4kCk7stHsh
 21nkpw1T4Gkd5/n8Pcm7LM7h0MN+2NFaEzB8jwIwyKEDp8+V3DLQnCguMSUSbvTBK/dQ
 C5ZoD1zfouqm5pRuk4dGmlYJLiMxl0Dt9HKHztz6pSg+npZolDHKg0dvs9a7U5oXxn7b
 FPUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797228566; x=1797833366;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+hse/7vKdqazkpShL6P3Ib+yeIpFSlzkDlKBXXRYfDw=;
 b=oeVol9jZa3l3Q0c5zO7K/69+1fz9G9gsdBIfXkJfW0dkRnIQGz2PyN1GTkd07fCzOI
 3Ug6fpqb3lYum3btFCeq2cbWGh+CmQ8tsKprw6pJXsVpjR7jMyRbCHzNg7VYxjcHFKbE
 K4f3YF86/5Uslmsqa//xWd1lp8vQIwH1HRN24+rOJ4vuXRvJL/Kb+U4dfOZtYG23nR95
 DZN6H1k2FqnKlGmAPWM442NHr5SCoevekPvOIxWUgdFiHoPXoJXU4a4oZ8HzcQ9Azlm7
 xrVj273Qi52ky82y6zdOVtbg56xVpfsln3OAVNi6aV4gTwgffvVLJUn+BoJCD/wotIJQ
 qPRw==
X-Forwarded-Encrypted: i=1;
 AL+hErEBBsOnpliONHCc/hy2TasBMU5jHiDS9jkhW0LtVMjGKNiErj4NjDzz56Decrvx4cH7R1r03W4+FQ0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGNzhqkZYRCjJ9H9v9hOhHpWawlvwqjqkzFkI14+OmEHQop0LSS
 HcoxxEaCOePjK0EDTPG3d2d2jBvuYsMz4YsameE/yIyf5pnAn6Zn4aDyDlublcF0t/KM9I2l8oo
 p2Tszw4kITDkrpmL0S8pPvJ+9Ghk3oCtoQ1QAv5DO0jggn+TGHaXCrnJwq0HESAf4NOK/whA=
X-Gm-Gg: AZFdTZfFTJmkkBGasz792e/vOEGGESdFO4m/Hnx2YX3BgbHafwwBh2UUTng5FLA5Nef
 YWeNrhioLj1fVw43sbL/dxRh1ARuMlu8beQe3zG7WjaePKgeZz231viSFY/oR/oi21skBl/IVZZ
 sxUI+wgpY4mmMHNwCDendxd6a1vSaWUnBMQFm1afrTwUZdA3nX2lZZXJB6vkLgYw4CW31Kjke1P
 KMUisgkfZX7IBjLED1X817pK4vokbOqewzttj6vZJDHfY/lqScGdK3E/PXlM0IZtxugU17ZsadX
 JF/I6XW6zzPHxaVF4T6kTgPavG3bwmhSTAblIKtSPwQC1v+jM5XGi/CCHH9cyqlZjNiBrYzUEbG
 g/VM+MARRK5lrxxiVf7XXFiqrHBrLembYxKbQas1cFcyhy4siyujZJDCayX3Lw8jA9vcUuxmMj5
 POoOXajgXS
X-Received: by 2002:a17:90a:c2c7:b0:3ac:9c37:9426 with SMTP id
 98e67ed59e1d1-3b8e9ff4703mr3915757a91.31.1797228565947; 
 Sun, 13 Dec 2026 22:09:25 -0800 (PST)
X-Received: by 2002:a17:90a:c2c7:b0:3ac:9c37:9426 with SMTP id
 98e67ed59e1d1-3b8e9ff4703mr3915742a91.31.1797228565494; 
 Sun, 13 Dec 2026 22:09:25 -0800 (PST)
Received: from hu-parihar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm31829445ad.15.2026.12.13.22.09.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:09:24 -0800 (PST)
From: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
Subject: [PATCH 0/3] misc: fastrpc: enable SMMU context bank pooling on the
 CDSP
Date: Mon, 14 Dec 2026 11:39:07 +0530
Message-Id: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAASIH2sC/0WNTQ6DIBgFr0JYl0R+iparNC4QPyyNgAU0TYx3r
 9UmXU7y3syKMyQHGSu04gSLyy6GHegFYfPQYQDi+p0xq5ikjHKSXU+mGEcXBtLDAmOcPIRCblz
 ym9BUM8nw/p4SWPc+zPf25Dx3TzDlq/stErzmPVnO2b+o0NGjrCZe5wKJcCvEVfCmkdSq5Sh0O
 gMx0XtXFKqMtnXDraXc4nbbPjgIxZnZAAAA
X-Change-ID: 20261213-sid-pooling-development-936394a1a262
To: linux-arm-msm@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bharath Kumar <quic_bkumar@quicinc.com>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 linux-kernel@vger.kernel.org, quic_chennak@quicinc.com,
 dri-devel@lists.freedesktop.org, Arnd Bergmann <arnd@arndb.de>,
 Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXzqDbj5CL6tn4
 wqMJnDG0dUkCAmp+lgRgjiDet0aaIVVZk/XiZ/JBeLWgy2Hi9Wx9PaF0f9yjDvsuMLXfgCqw72C
 mf6NX69IMpdt2T8UFNRCHGrWKMEVAK27nj9HNl3I41Gna996s6r/PTlU0RyBb8ksUOA/vZsJ0hj
 WwVKf8LLNdttBMn7PnN79okCcu4OPhvMkaEJGq/w5EWNALs+079DhhqehAuU0luLGbWMb3gu8QT
 LTR2WgTeLarLRVPgetcEIcNLRfixHxoDPnHI4gGG4plIgbKsV4jEgL+wtpTNce9BGVcQJ0grS7o
 lw46XVNDroTYU5VspRpdEthaX12v4WcqHaFls7q//sHXKcWJupUfPd6s/+2hhT/tJlaHZ7lZh33
 uxtPyZmXSM87Oi7JYqGudCX5BoAg/V1O1zDC2ySi+d/emEep95wVQCjvclqIhDd+jju9UNxKYbL
 nlraKyiCA9PBmbWZWgw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f8816 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=t0n6yPDzU1ZafJl3NcgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: XlAVAtHBLhGmxHSi1w3mR4J3dkA18cAB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXx44GcKL+HJAC
 HhMbNyghWFW+p8fBqfX0Q4DiqbwHN0Mb1DlqyigVBTLtYU3M20+MUp4xpCHy3JhunR/TktqG/t1
 rjfeFoxdmzQin5KrnlDnw/Xb+5FsvNI=
X-Proofpoint-ORIG-GUID: XlAVAtHBLhGmxHSi1w3mR4J3dkA18cAB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140024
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

Today every FastRPC process on a channel gets one dedicated SMMU context
bank (CB) for its whole life, and a single process cannot map more than
one CB's address space. On the CDSP, the number of CBs is small enough
that a handful of unsigned-PD clients can exhaust them: open() then
fails with -EBUSY for anyone else, even though most of those clients
never need a CB of their own.

This series lets a channel share a pool of CBs across unsigned PDs
instead of giving each one a dedicated CB, when the firmware supports
it. Nothing changes unless the CDSP reports the security attribute the
pooled path depends on, so channels without that firmware keep today's
one-CB-per-process behaviour.

 1. allocate the session at attach and create, not at open:
    moves session (and client_id) allocation from open() to the INIT
    ioctls (attach/create), where the type of PD is actually known.
    This alone changes no observable behaviour; it just prepares for a
    session that depends on the PD type.

 2. add the pooled session:
    introduces the pooled session itself and the per-CB role (dedicated
    vs. pooled), and routes unsigned-PD attach/create through it when
    active. No CB is marked pooled yet, so this is also a no-op by
    itself.

 3. enable SID pooling on the CDSP:
    turns pooling on for the CDSP, once per channel at probe time, when
    the DSP reports ROOTPD_RPC_HEAP_SUPPORT and enough CBs are free
    after the reserved ones. Three CBs stay reserved for the root PD and
    signed PDs; the rest are pooled for unsigned PDs.

All three patches depend on the probe-time DSP capability query introduced 
by Anandu's "query the dsp capabilities during probe time" /
"expose unsigned PD node for compute-capable ADSP" series:
Link: https://lore.kernel.org/all/20261212-master-v2-0-b839181438ec@oss.qualcomm.com/

Signed-off-by: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
---
Abhinav Parihar (3):
      misc: fastrpc: allocate the session at attach and create, not at open
      misc: fastrpc: add the pooled session
      misc: fastrpc: enable SID pooling on the CDSP

 drivers/misc/fastrpc.c | 791 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 686 insertions(+), 105 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261213-sid-pooling-development-936394a1a262
prerequisite-change-id: 20261127-master-3f445438861f:v2
prerequisite-patch-id: cc1d24d7b319b14e497ecaab1578873409dc3e4a
prerequisite-patch-id: 863a410e72e11194f3f3fb0d739d686fd90a0466

Best regards,
--  
Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>

