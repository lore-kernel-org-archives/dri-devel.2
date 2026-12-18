Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFFC606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkpFCdIE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WARzYDnK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D92B113813;
	Fri, 18 Dec 2026 23:08:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2B3B10F2E3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:08:00 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQH9E3499854
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=; b=mkpFCdIE3GaqvYcb
 4jPXzTvLAjU3cyhJmY/9eekVtcYF9+XCIPdQ6Hcu/+UNg8gvPVTK7kxN9P5rgZld
 DcxSBxiz+LjSxmOmWS8TM6ft4hc7zGN9dGXV5wWicyyI9Mad7xJeBPhYn/9ZrZvc
 cqYpsx4ge2/5A2nRcBBH6EQbhbd5qXUy40DAI3Ew2Q0oWOBfKYB90VYbEy68TQj6
 Rao88KVkkEwBGI2EUuWLXqkMV/s2wLXPa8dkz0Yney+7cGxKE/sXy2RxRVwfPb9P
 Isu9gAm/Nv36LU1OaJMdsPnYE4KW8qVPS3e6WKDlrRl86Q0urnNlcD0bSLfaDkZh
 P2YG8w==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jna2yrw1b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:08:00 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7dd82e1a896so137222137.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635279; x=1798240079;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
 b=WARzYDnKrO4lhMMGKfYFDfzkitAZocghp433GwEgpJU/pCDPWtwCfuLT0cd1FSTvFE
 Fj4dE3K6DyHWptpVLux/Jk4/WckMI+TCHvie0JGnl5k4CHJC69oZLzYxDyWO/Lr/C7SJ
 +RTOMrwi2NNDA6gYIS0zYXsgIA+XdFHoCzswYzqZqtKu8uMyNw8auAgiPHdw9qmrOd6A
 pz5py6GPJ9Q3LiHEBhU33HnQ/FqpjaDK4+u+6xayzxY/OrqH8jiAgaiyHHMN7LrT+nmP
 yJIomSwO6XtNrg+zD6wBlRCQs9+znPMrtJuQbbfO5fMvFuGOjhAxJKhS62C+e4CZO8eM
 Rc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635279; x=1798240079;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
 b=XSUzUkxOPnCBrwPvx4RVphHAaom+3pV/S1Z6rrx+qNpI5t5M3bEvRJkhj7DgmXPe5C
 8eJsEGMBOBhfH08JyLrGvn1vJgJ65T6ctXK3kGz7kk/mrAt1fvRD+zp1gExuhug6D1cl
 a+17OIfBxyX/wAHW+6DSh01lNxIRzXiiT+qu30qruQNnEaaSyPDdvHgzUFOcJUgqdjoE
 E1Is7YUM9wL9GuMh4BOObrFqwBMtt7ktv2Ny9IMxKR3saz6Ilr2hqfOMQILEa+ANoYZ/
 h03CARZEU4p8+IRomXmDfdDAdVKJ92sOYXESficWqjylz8rfGipE5vVzuJ9RZNwT3Sgn
 5+Rw==
X-Forwarded-Encrypted: i=1;
 AL+hErFonmq1/IcrtjpdjsSpdyFqfJByWXrRM3guhbihMbPha3VLbSPpvwtLTEYyrl6/iLEhQALwW6sZ6Do=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkjKvZ9hQQidYN/+NystHA4vt51Qxbg/fp5ZZ33njZmZy5GFdw
 u+2zjOHpZBLvd2ccB1GnMCdseqTHXniYwDF/unwqtZaxuhuOoo8DFF9Xk9ms4O8P6KMBr0cJTZP
 jRFiQz7QQgCq6TYDxnZxCUlYoAd3Xpy4PrqbFBS92BVhvX2ZdrX5D+XMU4zd9+NKfQk59wxY=
X-Gm-Gg: AZFdTZeZnrZ8KRe9YXNQfF8sCTB/FhK+8fvs8VDqJDcaco7tlqHdHXzVDzC8fcePrKL
 P09WSoEwcTZcBbFdW3TZiDk8ciFWg622nVzPT1eBVoJCmugh+lfegVnRqU/3MbfjgrROcGCFJhq
 gIXJMgu5/QATsmd85Qqak8IH/PkYlajwgIUCHVxQL89HtDxkuiJ4Y2bxskJucmCerzYwIC7SRKZ
 wM4H3MIAtXy1pl4X3xSVec7yJxnpVpi/0LxcIWwOpGWVIcd1X1rB3f+krgbjuZKKw5EuvzGi+Wh
 kfPyzzMaWYByfsX8QVVSnVwWSNrXHM3JeqIa6FdFm7NOjr+yexgcefdkaHP2szotmLw0xlW8wqF
 1xDX00cI/jvBGPBCRM85Ud+ok/HIYjDgmwSwBPNaMsJvaSaILJxqRgflSlthwLyqxLpUWITer+o
 0GqKryASjY6AGuNcaFA79tJz1d0zpw1Dan1P74eI3IdvbxhRoJLM8EZkRGruDR8MoHOEKAsZ4m
X-Received: by 2002:a05:6102:688e:b0:7db:2005:4c14 with SMTP id
 ada2fe7eead31-7dd90909887mr62628137.33.1797635279310; 
 Fri, 18 Dec 2026 15:07:59 -0800 (PST)
X-Received: by 2002:a05:6102:688e:b0:7db:2005:4c14 with SMTP id
 ada2fe7eead31-7dd90909887mr62586137.33.1797635278815; 
 Fri, 18 Dec 2026 15:07:58 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:30 +0200
Subject: [PATCH v16 46/70] MAINTAINERS: Include new Qualcomm CPR drivers in
 the file list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-46-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1268;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2Dr1j3PoD14ai6BVn1IbGo6xj2IvutukedjdfoHOKgk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw39n81t2XhNaaLr0ccQcyQHS4COrDBKkWg4
 Evi9pFSKIKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NwAKCRCLPIo+Aiko
 1UkuB/9PZNDyVtlHx8XUdBll3RMNY/2syVqu6dvlusDdZSk5AFJzd+5EI+4lNvswrA1ewsvRu8s
 0CtI50Q/VgYcE1Of/ZZqAldSDiVZvAQXv7WNJqxIl92MAljhyoyEVUVGaimO+buluPBhYJpUssZ
 zE2B98OZWo1tQH5nfHVTKRa+MXs8BQwtpTzVRewMjrV2mn1ThE8Yf5c2GVoxRwHEJy8hTYJfp2L
 sBybEDjhGEv4TcUItcK+Z1cTSHdYQwvfHGJ9qYsR7vezcHmKVd23XByDZwglQAc11regNW24GKS
 bmBFKZEePVohVLW6oQ2AqmR6YDepGWhIw2wFQ2MRI6Tg2Nu5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+AKCiwoXhtbG
 hhAFkBfJwuRIehtJTtg9xujMW+APLB3kCavDIWZWvpTiFJ0ObzmFsHd8C6Oh0ZymuyGAIy/H6HV
 Pc693y2wsld/ZhNPPxggMlI0/XlXOGE=
X-Proofpoint-GUID: kDBftyl4AdOUSrGvBSEZ_VlWUYcA80VO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9rM21g9Pm2Q2
 a4eFFXFIpnSwpFNRhDNjptsmV5wPBFyj+6mormD7u04ehvEVYn0a+UVSY+F7ED7cAYsXJXPFgT1
 0DRrSN1lXzE4rWl2SsIJKYrK91wBCyPyCy8ijcNS1p1SJldm1oytnJIgmlg+4H7DXe8Wdcd0Z17
 aSVLZM/+iYN9RPqyOnw9ZenQWm35GNJxuVslxPlZTk5h8Ug9cYImVi2rH4Mu7113nv/JNItjE6H
 XUA/qhy2eFytoaIW5wlek2KiHJrp45d4EnBC5Tw8v2dXgR822umre6Pu27lq/WQa4efjZFRjk01
 yRmKwYj0eMav3RHhMygFVbLHDVfmQ6M94IE1VW/s0oWg977O9GlZ6hEwOSt/vv3mf3V9EuF6xYI
 AF+GzJeFFK5Xm9sJc7abFDhXOmU8iqflS3zDCqfJYmmgdBTJ5MgXVVRFPzb8B5rDxXjXDXuTRa8
 wuak1tsB1rOJndm8n0Q==
X-Authority-Analysis: v=2.4 cv=H7dOUOYi c=1 sm=1 tr=0 ts=6b25bcd0 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=9JzLZ8vFzxP9H69fwZ8A:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: kDBftyl4AdOUSrGvBSEZ_VlWUYcA80VO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 spamscore=0
 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0 phishscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092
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

From: Konrad Dybcio <konrad.dybcio@linaro.org>

Expand the Qualcomm Core Power Reduction section to include the files
concerning CPR3+ support.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index fa56305fd424..42255b0ee9c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23444,7 +23444,7 @@ F:	Documentation/accel/qaic/
 F:	drivers/accel/qaic/
 F:	include/uapi/drm/qaic_accel.h
 
-QUALCOMM CORE POWER REDUCTION (CPR) AVS DRIVER
+QUALCOMM CORE POWER REDUCTION (CPR) AVS DRIVERS
 M:	Bjorn Andersson <andersson@kernel.org>
 M:	Konrad Dybcio <konradybcio@kernel.org>
 L:	linux-pm@vger.kernel.org
@@ -23452,8 +23452,10 @@ L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/power/avs/qcom,cpr.yaml
 F:	Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
-F:	drivers/pmdomain/qcom/cpr.c
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+F:	drivers/pmdomain/qcom/cpr*
 F:	drivers/regulator/qcom-kryo-ldo.c
+F:	include/soc/qcom/cpr.h
 
 QUALCOMM CPUCP MAILBOX DRIVER
 M:	Sibi Sankar <sibi.sankar@oss.qualcomm.com>

-- 
2.47.3

