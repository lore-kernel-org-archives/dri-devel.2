Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C21606A684
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWkulUup;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPndVAcI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BFED10E780;
	Wed, 30 Dec 2026 06:45:51 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABD8B10E750
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:45:39 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU6aOGn2294971
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:45:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=b9/WBOsVGJEPEFAWSC5hhd
 B+0y3TeO2zqUYU4M3KC40=; b=iWkulUupsJkB/R2aF14M3ylyGHUsJQx5kz7Xft
 DDGSN/3Q+YeB216GCRb4pkDJeul6iyV5iDUGNcEMqvmq6y6FbsTHde44O+MkLTtk
 SBOgiQvtmpmjp3mYQ8rfQi7OtIa3XQCLbawtZrc6ZKMYnA3tFLfppERV7Sd5De2p
 oZaqOawG870VZSXW4qgPy1Xvv3vSPq7J9grYyA7qXt5OP5wF3ZW9IcCROA5BiCMB
 YwFhwl2bYNSj8vlNzGN6Bym1IfZaFlpIk4xhZHktUIp5AAGPcFt1VZc4yIs7N45E
 Kk7/4u+8af6kM+GOo1MINNCWqIJtrE8AxuR3oa7S2HXRU6hg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89jcs1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:45:38 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f716ab12f6so84630045ad.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798613138; x=1799217938;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=b9/WBOsVGJEPEFAWSC5hhdB+0y3TeO2zqUYU4M3KC40=;
 b=fPndVAcIND++FPNrQcAAUgM+D1s/lLYRqdJt2Kkrr8Xpa89FT2fytje9hOjwkRBqom
 JUnNTFyE4Og22N7mHxzcpHglNIENItySoyBMl2nfwbZ70f0v4AzWlBLpwMOCb98Mjxr8
 Y12bqTx+5mBMlDqFC3zoSIymX59q7qtrUp4uQAHcKM5FUB+7eu771EDAcEUaesuj0W8F
 alrCckFSER6nZRr+w6xdsduhaI29IDl0la3Qwz60nOClNFdlIIVZ2PBQjOkNdseA81Aj
 4BCakTtwK+MM9BGwUCxbgJZk1RMO8+76gkjdDaphcwgofRuWVsrxD1T+rhaBTMzdo+LP
 00Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613138; x=1799217938;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=b9/WBOsVGJEPEFAWSC5hhdB+0y3TeO2zqUYU4M3KC40=;
 b=yNqMnCAB/W0/XroL/gCmEH9J37+P1QaAfBMER9/ItZZc/O3JyHGpZfSb7pcawGoAiu
 0LliWfRJx+mSOqv0jckY3Q0jc7USrD0Kx5eExol/Z+etfclXltC8IghoHkmxfwASgNt2
 dCAPKlR0x++c3SrV81mkbXzia0iDzYNocryH/el1UK1Bt2y+G6RgRKWWmhSikZQNMKNN
 mRlzuKxfocrrIU2bGnzanHlmi7wOWkzjWiUYa8Kv149HUDfpr4BY7ccWe3uVQuHucNoh
 IpImNiMfI+5a6Ki3s6QB5PksdyIEizudkDnvhstj0ciDZM6l80WpasTGcbOpWoLyai3M
 zRqA==
X-Gm-Message-State: AB4q+uFGZrjjKi2fRDMjMTJoh+QbJ1upP1KfxHMRw45iCjP82ytJ/Y3D
 MqGlTnu/vZhM86T+nSyQUsMPAtgAPZGR5hRbYivzSXgnvAKO9fI5tJcDTu16Ds9pBE96nHr95Ow
 3iH9zehYVn61ogkZYk6MzwWU8Xs7apVM/Jx7MmLf5nYP7fcrf4ia8F0IX1cSgnWg8P6KRFdY=
X-Gm-Gg: AZFdTZdvTjZuXkN91SPsbg1wfVFdnq5sKfEJYlQPcOCr2SjRi7xKSde8ujYY5EfLece
 ZEJoAeF/kRuP9Zgfw3siTbW2G1zYhZhtAH93spcMmEM7N323+78SRYTci8i4WCt9XSPk/vyCRKF
 eBOV3V3ry5WvS8u5UhEWdC8wamLndBe5nyZI5GGFV91OB9f66O+0wjbfvReznKtyHt9UDWM1BWD
 H6qgYmS8S9KKvyKD6FHVEEw8r+mVl/AbeDE+50OBIWmFgFZsScwrTXUSRAA4KQO0lIk3zemjZCF
 oA9Wct6I17fAkU6a3e+UGdRw3v0dEAPWy1wRrc8ieH0wueLiERIgPwPBAKeBSjf8bmFSGLqzgFO
 aZNOMHc502nEh93ODdJPd8KjbIBmoR5SkcWgD4W1cZsDN0+eXIVpd+dwG2mfdXNHFBsWI/gEjBd
 welNIrXBe9B5IkjZWoJec=
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id
 d9443c01a7336-2f7721473a7mr209391455ad.36.1798613137780; 
 Tue, 29 Dec 2026 22:45:37 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id
 d9443c01a7336-2f7721473a7mr209391215ad.36.1798613137293; 
 Tue, 29 Dec 2026 22:45:37 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f776db4c6bsm168282515ad.44.2026.12.29.22.45.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:45:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] drm/panel: Add support for Novatek NT37802
Date: Wed, 30 Dec 2026 12:15:29 +0530
Message-Id: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIqoNGsC/33NTQ6CMBAF4KuQri0phfLjynsYF6UMUhSqHWg0h
 Lvb4sYFcTPJS958byEIVgOSY7QQC06jNqMP6SEiqpPjFahufCac8TxJWEZ77ODWSUvHKS1Kxqk
 UkhWVylSjgPi3h4VWvzbyfPlmnOse1BSc0Og0Tsa+t02XhN4f3iWUUVGCgKKtuRD5ySDGz1nel
 RmG2B8SVhz/daodh3tHllBB2yhZN8WOs67rB4jKANwRAQAA
X-Change-ID: 20261104-jshekhar-nt37802-a5a079c4cdce
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Jayant Shekhar <jshekhar@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613132; l=1806;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=L9PVY0MLwegL3uiaZP45HTBFbbgqvo5KqJVqb1hF9JI=;
 b=wP8k0VAhrI/MppQEeWom5nVIqjGzVzX1JHVfrBIqVszowPg8pa2ATd0ImigbNCbHkIjxcCu74
 vPplYYy+6CqAAzfoo1Dt4ykKiMTXA3Rhcg24HFirJYGTEF3tySWShjt
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX0HiYJ9HyN4KB
 IyPXGzuAuBgBpdwLt23QkVQeMuedrApOQlmHUhM7fpvM8kexCgR8T/rA7YTHjq/vwijPxouoG63
 MhC8wcskFmZ+4t3JLjdNJI2PRZciHb/MHErXYBC+T2N8pJNXuwUVviJ5F2Orvhl09SF8svoCgrV
 TN5XjNZwyfvBKL2GkclIgwdPumZxVg4ab3zCAgKQO+aPjiB/BywZMg3zRgN8kN5B8rRECi4BqsU
 5vZFJovzcP8QudTihl1J1Wf2eDdn88i+8y030yq6b9XMKCUdb9dz/2Rm+P1Ht2yZBF8fNo61vxy
 0FZiYztalZajw+0B+xhZYMHwuQ8wosz2bVUblG+LHVyFAiRus7akFB8Rh1/Orf07njzO1FOuzyU
 l7SHoDHLrLPiTIRMZFA6NEaHQGoHfmVMQqLPr6d51RP9CyjSQeC8E7GTHJgP9+AnFgRVc1Qe9Lh
 YmMLjRyurAIe7/oD86A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfXyqBFGWbL0cHd
 wEVUUW5oZ96zn9HHJRSh5jpBhEkr5z8LOCZ0Z2XoIpstgKfK5Wtl8sSnwYaRWntHej7c956yzpU
 Zwp2hOCI/UGPA81DuVBPbeBq1EysYIg=
X-Proofpoint-GUID: eMI8Ddnq_vNVr36jNNOReAUNY3NCn47I
X-Proofpoint-ORIG-GUID: eMI8Ddnq_vNVr36jNNOReAUNY3NCn47I
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34a892 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8 a=e5mUnYsNAAAA:8 a=s5QlRKdHGtd43VHWYBMA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=cvBusfyB2V15izCimMoJ:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300026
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the Novatek NT37802 AMOLED DSI command-mode panel.

This series first documents the panel's Devicetree binding, then adds a
DRM panel driver. The driver provides
the 1440x3200@120Hz mode with DSC 1.2 over four DSI lanes, sequences
the panel supplies and reset GPIO, and exposes DCS brightness control.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
Changes in v3:
- Rebased on tip.

- Link to v2: https://patch.msgid.link/20261109-jshekhar-nt37802-v2-0-a8e9efdcabd7@oss.qualcomm.com
- Link to v1: https://patch.msgid.link/20261104-jshekhar-nt37802-v1-0-58e5e7fb2556@oss.qualcomm.com

To: Krzysztof Kozlowski <krzk@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Rob Herring <robh@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Jayant Shekhar (2):
      dt-bindings: display: panel: Add Novatek NT37802
      drm/panel: Add driver for Novatek NT37802

 .../bindings/display/panel/novatek,nt37801.yaml    |  49 +-
 drivers/gpu/drm/panel/Kconfig                      |  15 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-novatek-nt37802.c      | 544 +++++++++++++++++++++
 4 files changed, 605 insertions(+), 4 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261104-jshekhar-nt37802-a5a079c4cdce

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

