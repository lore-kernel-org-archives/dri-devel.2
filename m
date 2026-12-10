Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D37606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZlD+I5a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jA5idTEy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF924112AA3;
	Thu, 10 Dec 2026 13:22:15 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEECC10E2A2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:22:04 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA8S4OE513405
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:22:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=xzFKnHc0sNb72MYY1M219+
 0+CgOLDX6xySu4koGmx0w=; b=GZlD+I5aI7LW/7COGICN29belnLxpqi7bGO5+B
 FHWYDima+CrlQIxIjF5RomchtKqgS2FAGov+zCSEX7TSgIltIecvi/XaeE6BjBgZ
 zfovonFF7VzdWqVk4MDFyIbFrAtWzhk2t/X8t0YK7FVQRzb1NwLDcEcPOYuL0ddJ
 95w+ReW2S2YplgbWcLBn+p791Bf1X3MEppTKtCQjBFZ8yw9EyMmEzFQgXBmvRCcn
 +OxlOolYXt94y0uMhXHLxAQ4QvUe561GdrkG3fSI0NbzGAuNRIcj/uxadz+bhsEt
 k0wI2NSVh5FhYeMy3g5taNH8zIeukXk1iZa7nyEl6MWtwD6Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3whr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:22:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55e8d663d7aso15809481cf.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 05:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796908923; x=1797513723;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xzFKnHc0sNb72MYY1M219+0+CgOLDX6xySu4koGmx0w=;
 b=jA5idTEy1q939LDnow2py4TmwuQufcga3MgfQEDmgqS+nWmlEUnjdORHb8NxCXNfee
 5znOh2uUXAE35Yl2BkdCqYcNpmaNwaAYuKDUTrcR8bzUXm9flcHsDRF9ylKqbJb6wV6Y
 EN9jubXQHMd/R6WvP9mLiMTfAgpOMjRbf4EHwn4bLXLuXfAtrFz/9jPRGWWrCPrXs59u
 OexbmFFfAyV694PY/yBK1iRSPiwmr3w4++3a/GpsFnIndYrZAXQKKmSok2txxqwIuab9
 XNpdrwe8GzDnjFzlBKFVeiNQBDLeAQZr0aUmkCxCcWSdmbZDcbJG6H9LmSMLFb2B7xCh
 Lkog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796908923; x=1797513723;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xzFKnHc0sNb72MYY1M219+0+CgOLDX6xySu4koGmx0w=;
 b=nqYxzWaklTM3fPe4caUdqNNUhLp521HwK2dPWVQWl9iKyoAig4YCdaJeqvI9nqid9a
 t+lYbJEobDoAY0IenShImSUQOraC6lTIDfSjXwFrQ9lXeg3FFsznU4gLSVn26FZAQUZc
 yoks7pu7E7ShCQKWpRp2WUkn0pXrFm3S+ypjm7g1H1r5CBY70C+/QVihu1zQJ+o3j7ST
 2IZsdO5U/J5UU2WwcyvuHzzxN/tR7pOaFbILzvFK8LuvOIjQR6WYvEcT6WxXOKiPRgin
 EQnaLimfmoSyutLVDuRvyRg4Q9Tp4VkjbwFM/GNlbxLqQWoN02A+5wCxmcLQrNFEH/5+
 XEcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFW/WyJrXWURAhJoIzj8vnZHY3TAnBJxPPOJeLOM6Ckst2af0Jq9JKbk0Zt5aaKLzMqZxzxV+l6S3s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8855eJcHMQpxxyVX5PDlvdk62sUuClt/Ec3391qRbrDEJ8IoV8
 3GHdagch7Fl1SRaE1twU/jV2vlfUTw7/ZvRuHmZsIcoZC/z1DX4Uxf282lRL8MXNhk+9quptl6d
 +RVz3yJyAkNZ4eqPgAYJayDZR5ezNVLOv4apI9F3Jsb3ktfJ1MNmVYeSZ0txbmfGMXUoerTs=
X-Gm-Gg: AZFdTZfWXSgHzF6rOZLgok0DuNEg6rA4YZr6aiu2V7Gvxs+u2LncnaU0vm+l/i5ql83
 ofWwaQ/uh+2k/j46Fabfhu367rFdnsH2o19/mkW3LnA148DO46d0aCY2/2ETGxWGYsxAVcTVMCq
 X0guSwHemXZN9i1UgVZQmels7lbP89PUViUOGR+2xdk2h6lQ8D+O1J5dKb30A/JDo30JOdIM+4I
 sZGi4W/72bH322oVaF+5zgtfdmuBFQmav7VwuotmymAeWl9Iiy6VzJnz75S6ndqFUV7IHsighGE
 T8LIeeXXmOLaODarcEF8kL1iCbFfskSnRaWbIbTELkFYKWaKAxn4SMoexKHUesc08Km/X0eSu/p
 9LNWgFXox4jIcThelw47kOz8TkJ1BQSq1Ah3MEKX0T83DEpYlPFoz3fEhWboIQmE0Peo0VNWjH7
 pOhE9f0ul0/SNAF1TI9wcJaljmf/zpyb6p7vYUYI8cTwLCK1o0Ua3F0L52NUSAxw==
X-Received: by 2002:a05:622a:4204:b0:55c:840:1303 with SMTP id
 d75a77b69052e-55e7da3b97emr87681681cf.14.1796908922914; 
 Thu, 10 Dec 2026 05:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:4204:b0:55c:840:1303 with SMTP id
 d75a77b69052e-55e7da3b97emr87681021cf.14.1796908922341; 
 Thu, 10 Dec 2026 05:22:02 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b045865132sm12370581fa.27.2026.12.10.05.22.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:22:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] misc: fastrpc: use the SLPI SMMU streams on SDM845
Date: Thu, 10 Dec 2026 15:21:55 +0200
Message-Id: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHOnGmsC/yXMyw5AMBBA0V+RWWuiE6/4FbEopox4pYNIxL8rl
 mdx7wVCjkmgCC5wdLDwMnvoMICmN3NHiltvwAhTjTpS0k55nCgZV1baxCnapM4sIfhidWT5/G5
 l9Vv2eqBmexdw3w/NgKjxbwAAAA==
X-Change-ID: 20261210-sdm845-slpi-1a462f5b7fe2
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1597;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=txUhGAdBEPswJ0R1Yl1MQfVgU/Hgme4C7OPwyfmpP7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqd110E/8RyhKse/5ual0Ebi62e3m0MjftWR/
 lPTyCWA8PKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqndQAKCRCLPIo+Aiko
 1emjCACLaMX1EYNeq+o6HwhM2Q5P8lQFBYt+DQYf2oI/JJShOvOCnWQXucWOBje18Z2TsjzzKm0
 4vam7MzKmCRGIO4Hcr9zc8iSnpzJZKYrf1GInzuZ1tyTKZ71yKRD89E7QubvZl5ur7I3H7ket0e
 upyhSl/ffsJSzalNY41gjHVH0kKkB+SfA+bUnc62hFtnHBkGLh2Z3VVUUK2gQWmtU6E+nDwpcqh
 PIDFpsKLRNMemXccthmjF593jDp8dhMvCqyKeUjghaaaNyna7uLLos6bFG6HIfrHO3c1J4N93Ng
 g1mRYuOSA9Y48JUsuXUA/6uWQ62GGGIpYesaY2aLr6IGgJHs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 5v_65fdm1v6-hqkXhD29O-w6-d6WNxel
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfXxKQHU1gozSJb
 ym3ONLPzoTvtHcHdfK+VE9Rki9bLSv/S90EhdCxNVD1gkyU43JSHru7EkJLjNQ16eF2Yr5xTDfs
 XRr/H0RLkbgIlUXlNCwGg/tvTh/to94=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfXxDGAOQA+5pLs
 IcXfDxhKr9X5/29Suys5sGct6HOcVKFIOvNiOYXqxHzdNiIr6wg8wZKFV3zcymH8ANLuUUiODB7
 IC/kjCX45FVlE6RQQshLkpw+BLbAgvd71ydXIh/PspmJsNFjIiDWilQ6dTU4/mjB0U7489gWZZT
 WV1C16PQrOIdQAHakIK+YKWzXnhXd5PYwQ3GIH82ZhVSi1FT0JXNTKnqlpL+jpDvLmq2S7zXu3R
 paP2tlfw4tsphmbIWGC7hWb6AiBjz9FuLHBbZTkwBakO1T8BcQgmwl8lWZ0tfGTOhP3PEBma+kr
 X0xjk861dVZ3u6PDSO9JrZb94yWEygWakIKtwKOGKqm697bYV9udn3s/CDb9u4+ZzbFvhNMIJgH
 PLPJplhqvOeiUGsT/3CxW86CoCZn+OQFHMs28r0uzlkBVvy7DWTdEBg3BFbiG0tc1NK6kFktGy/
 u0kn3oIW1EUdY9In8ZQ==
X-Proofpoint-ORIG-GUID: 5v_65fdm1v6-hqkXhD29O-w6-d6WNxel
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1aa77b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5Eg5IiF1gLcA0WnqlsA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SDM845 the SLPI fastrpc node describes a single session with ID 0
and no iommus, so the SLPI reaches memory on its default stream 0x7a0.
That stream belongs to the hypervisor and only maps memory assigned to
SSC_Q6. Any buffer outside the fastrpc reserved pool is a fatal SMMU
fault, and the SoC resets as soon as the sensors stack passes it an
ordinary buffer (e.g. on RB3).

The SLPI does have per-session streams 0x7a1-0x7a3, selected by the
session ID in address bits 32 and up, like on later SoCs. Unlike the
other DSPs it does not strip those bits, so the SMMU sees them as part
of the IOVA. Patch 1 places each SLPI session's buffers inside its
session ID window on SDM845, patch 2 describes the compute banks.

The DT patch depends on the driver patch: with the new DT and an
unpatched driver, buffers are mapped below 4G while the SLPI accesses
them with the session bits set, so every translated session faults.
Please don't merge patch 2 before patch 1 has landed.

Tested on RB3 (DB845c), with each of the sessions 1-3 used separately.

---
Dmitry Baryshkov (2):
      misc: fastrpc: Place SDM845 SLPI session buffers in their SID window
      arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks

 arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++--
 drivers/misc/fastrpc.c               | 49 ++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+), 2 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry

