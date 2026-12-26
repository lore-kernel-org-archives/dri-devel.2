Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C21606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 13:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cr/xo/UT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYTLLbHX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A28BA10E031;
	Sat, 26 Dec 2026 13:49:38 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 993C610E1E6
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 13:49:27 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BQD6DQO370209
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 13:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=YXup39edkCZI4ymHuNMvC/6B
 8KSf3caiaOiEpXWV6T4=; b=Cr/xo/UTL+kXvvFldscwWPcYv4Co4rdBmHBcm5Ui
 zDuNWqkl2LUnh58yiKF1CO02uU4KDR8sPSBn2mfXHIRLib4t0Y83RfzNgXF5IhqW
 Kj7xJf4uI3gb1gNlife63O30JOhtkfh6McxAnE0s+NJnSLEKE/UHhajQvXmo9AZi
 z3NW2dQwA3MPdP5q17/TElsaXQ/RoIRHPc6LkxwW9R3yjYH0vuzPBcgw9f+Ti/qX
 wzFYpPCHY2njfI2NZgd/8p17+8P4sJjJ9b2E56QPiZ1hSaCjTukfMJXiD0pUeswJ
 rSNuRnUHi7zgbBFA86wMCs63agWinYvUPfCM8oo17JDPNg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9rnqq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 13:49:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949b0d322fbso654038585a.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 05:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798292966; x=1798897766;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YXup39edkCZI4ymHuNMvC/6B8KSf3caiaOiEpXWV6T4=;
 b=eYTLLbHXHbrYL+rzgOO1SjbcIU+x5P/nzBfB1b0yOj3oAg5MrPZycAbDPhjKuVPFa9
 IZMqsf1rQv/O6rFA0QqYF3IP7v4/WyCwpX+loePXXQtd3s/IcMRbTvmb0tQ5n7Tw7jJY
 BUGsdmc7RgfmNNOzUxhGpMmN14sX7QFhjD4IOqM75x/W5Q5yu0gY/3KiM1CKWGpiuTbp
 P8GoXCJY6REi5mSvzInTGcBzEFTOwWcs96dJDx3GjODJaqznYrsINB0x5JSWmDDUw3IQ
 LorQngwfgrMm0PpbUhRmi8jSzFJZmzGH39ysX5eXi6jYCkwjOfsnoFY9Vsljv8gs9tCu
 RsPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798292966; x=1798897766;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YXup39edkCZI4ymHuNMvC/6B8KSf3caiaOiEpXWV6T4=;
 b=G0jRtO2ljuRL2vQwcbIDQ1xKZdHkngrG51hVdJHQ1EPqszu/kDxWMJKry/a90Kk435
 11ufybQSitPJedm9EErbmaIxpULweKqDmKPDsj8/058Kn21NV57sCpYiNbv1ffi82aUb
 42SH7UDYZOwVUXr3E4ziNZy3oyLNVmn/7MQb5/PKM5hXGLgL1Qx12X8A1Sh5p2MJkE/v
 9na3JgDSy9pq9/65X4ZnuiTghM8XCaRQR+Okq3wa00fgVXC6EdelIGYA4PFa3P73QxeG
 5pm1s0sQziGeH4VIBT8+e1ZWSxunHTzaNu62vDYJcRhs9j+8sNBn4WhfhsJMqBXCB5wY
 tEyQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFdTnlsjzL7uITRhngFutsOAZMECsHDnqS871rxPW8UZIgzo/b9g8hbr1uIi6lbxQz28ZBPYBwTzS8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFb6uXTr7yqEC1xm4XkSjabSg8tSBNxWgdLAXZo9cxoArEfp1eU
 0z1+eJakQsP5J+amuh+pc0WJjDkDHcMZFeoiozh+CC/wGECg8wjOSbxWrKcv/34y7iR3Pq8r/3v
 TpAonxDkAXc1WRfJPcT5UFHONMalcc9/mX03NAa3L8CKbEjlKlP1uhXAuLy6ffhDzHPhMWk8=
X-Gm-Gg: AZFdTZfSxbD2V1pJUUzUuw6wdCyqMjAFuDkkPhi2HBWXQrIbwWyzyVth7wCJsukKEAP
 26d1sRwg+RWg6Dlm+mfC1nnrPGV2UCq5fe3F7uBCIWG1tg+V5RCmSYEy/GWzvyJ5WmwUAfUGBZH
 lAvY0u8tBPw/PrDv+d+zJfi4aRzayDYo+7bSPK+v8ItuHFnQAQnYK3K1L3QPk3mKWZKKr1/85nU
 9KAq3GGyCd6fq2Des9KcVRytHtzzkxSVblszmjadtOWvR6fgjgsfYb0kHBMo4hfBZuRroWTxb/0
 Me5sFEW2Psyo/VwoQlH2YNXZgxJM4+S/iE2/sEvE1n9p/w9Of+Kvp8gMq/BHdU6F/8ouu0QmXIe
 YrmRWL/rYmTVbzbnBtHkPsr8PO3DSgCPkLfbdst0yZ+eO10zYORrjETimJRSsCc8G+6QCwUiQeh
 uCpYbpKv1DXIDl6chZDam93AZpdbDUkkf/zpN95I6S0//DxKH8uAcp3OBlszs15HBn1akDgRBc
X-Received: by 2002:a05:620a:3183:b0:94b:880:1cb3 with SMTP id
 af79cd13be357-9562bd1d74dmr2641397985a.46.1798292965912; 
 Sat, 26 Dec 2026 05:49:25 -0800 (PST)
X-Received: by 2002:a05:620a:3183:b0:94b:880:1cb3 with SMTP id
 af79cd13be357-9562bd1d74dmr2641393285a.46.1798292965382; 
 Sat, 26 Dec 2026 05:49:25 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5dd1325e0sm899120e87.53.2026.12.26.05.49.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:49:24 -0800 (PST)
Date: Sat, 26 Dec 2026 15:49:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: 26rote@gmail.com, Laurent.pinchart@ideasonboard.com, airlied@gmail.com,
 andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
 jernej.skrabec@gmail.com, jonas@kwiboo.se,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 luca.ceresoli@bootlin.com, lumag@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 neil.armstrong@linaro.org, rfoss@kernel.org, simona@ffwll.ch,
 tzimmermann@suse.de, yongxing.mou@oss.qualcomm.com
Subject: Re: [PATCH] drm/bridge: aux-hpd-bridge: replay last HPD status on
 hpd_enable
Message-ID: <q6bmhl3hk6ipvshtwpahu26v3x6elpetcmxim3h47w5ruxzmcl@j7yrorftwwq6>
References: <20261129232930.353-1-26rote@gmail.com>
 <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b2fc5e6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fYkAxYkqnh1IWBWJHFkA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: PFThi4a1dhBoYH-LSR7VgBYXIZcx1orf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfXwBfolK6T8W+w
 ARUSiJ2pQ+GLR6qflaaS5KDm3VpznDEvazRAszyV8WWQD8Cg01pSFRkYQXPekoKRBOWq/wrAgD5
 66YmuQ5PxflrfsZs+3SpjNfFTpQtdH2cUpjGEtCad3bH34+X6EKH06RNxMjx1rK8UvL2y8aDelm
 4CUVqiLSjBaHvgI0BNLcOgFSE4CmgG5ulk+vDsm0yRs5sXaE6FvfB7BhLcFPLPgzbr7foR5tkRl
 Z7JQxPXqxm41YCjvnkOl3JwW4kCA+YfcY2iZYOgNUQqJ2nLAZ6b8Nv3LrRkH5HU0C3H2/Dccyk0
 /82jCzyhqgvtvbBsCXiSWCU1CLZ5ZNIppM15dKdrKQUcK/DJD2kbMu5Pht4Ih2vLigBVw+cO5XX
 pu3Z1sLt2vA/YZCbMKX7YxHB5vVy2xJS1xZ4B4uIybmeNoLPyoSonssra97edpC1BpVpWYEttXv
 m1ss+ZmKyi1HOoSNM4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfX55lmCjADhjJN
 8dJkCsXzTAx+ONoZbReYrQtG7O6kJUdua+ziqc99TWgbbI+bVWPxpil8SxqczZjT1xXpveJQhwm
 CzIR2HfRUyEPPSHMnN9nsbCJqdAdCkc=
X-Proofpoint-GUID: PFThi4a1dhBoYH-LSR7VgBYXIZcx1orf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260054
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 12:59:53AM +0100, Gianfranco Mariotti wrote:
> Hi Yongxing, Joonhoe,
> 
> We ran into the same issue on a QCS6490 board when cold-booting with a
> USB-C DisplayPort monitor already plugged in.
> 
> One thing we noticed while testing a fix locally is that caching
> last_status in struct drm_aux_hpd_bridge_data still leaves a window
> where the initial event can be lost. Because drm_aux_hpd_bridge_data is
> only allocated in drm_aux_hpd_bridge_probe(), if pmic_glink_altmode
> fires drm_aux_hpd_bridge_notify() before the aux_hpd_bridge driver
> probes, auxiliary_get_drvdata(adev) is still NULL and the notification
> is dropped on the early return.

This is a better solution and it might work, however I suppose that [1]
should be a long-term better solution. With it in place the HPD is
signalled when all the subsystems agree upon the USB-C link state and
the negotiated AltMode. Would you be able to check if that series fixes
the issue or if this patch is still necessary?

[1] https://lore.kernel.org/all/20261215-sc8180-pmic-glink-v1-0-09b35217f99d@oss.qualcomm.com/

> Putting the cached status and lock in a small wrapper around struct
> auxiliary_device (allocated in devm_drm_dp_hpd_bridge_alloc()) avoids
> that and also gives a single mutex to serialize notify against the
> replay work and hpd_disable.
> 
> Yongxing, are you still planning to send a v2? If you don't have time at
> the moment, I'd be happy to send a v2 with your Co-developed-by.

-- 
With best wishes
Dmitry
