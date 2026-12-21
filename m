Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30505606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmrWR3ad;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ttd3VHpV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9926510E842;
	Mon, 21 Dec 2026 11:51:08 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89A6C10E145
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:50:47 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBV7T93294994
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=; b=lmrWR3adB2JCL2g9
 zBanT5ieOpHd3kI8Rff3PaHJL5NSRFTg4iQw9p8LKFpYgIxk+/d3q2PWkWIYLo3y
 5Zg2eOl9Ha3vcYOgeB2NJ2UXJTQiJC5NJOeztThlwtGvfSkjxK+hBuKSK/Fo2i2a
 mQAWJEKmH+omi9DFeCh9o6HPwS7sDBI2pG8vCptGJ6sSzsb/UalsnPOipq4/1l8g
 pTGZmVzPcUGISKVmmY/SfTZECSLUtRTlbQpO/97DjDXLYAKdGSlZYcZ7WPSD3xoS
 nr2NGslPQtba+9BwmM6gZSyQc5ewHAuEUfHkE6zS74kFDmxvISvEdEBk54DfcXVj
 AVOdxQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qs2yn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:50:46 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-92492f10849so1199566d6.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797853846; x=1798458646;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=;
 b=Ttd3VHpVjccZvXcfZb3tY6+INk/7LPPwej2G2GFUEcugE8tU8cZEZk8SBEwAiAfZEm
 uoMpnbEJ2JbF46mXGZxm7daKVIu9uAi5qmdZl3lZa/GflVQtWEDX47WX3wfb7gwhVvAQ
 a/RHQlOkuklraQUrk+OUtocOiTdbcm3rOvln1wxmlQQVJ96R0XqCMs4g7NFaONKnkIy9
 r/27wWIrKyrybPXGV+U3iulOXEvKW04p8cHsdoyyrAp3bhJ3v0VSl5TewX9PXh60/hAK
 dZkETNZlmnUt36Xy2d1fwsxwyDaCRqJwIVGjuQB6S+Jzd0F/l7YXDZCtNFCePoI5OfEz
 2fPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797853846; x=1798458646;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=;
 b=A1TPeIOYysMhtlwsjvRPEYUqD/G0vCWSCB/0OvKcnhy39yJfZ+9cKXnJ4QI60SuV82
 Jh5hkws5P3Y+o8pe7UvHrkTZ++7m5bp31A9RXe5kz5M/8832ExqsJhEnKMUO9ZTL8J/V
 zO19LiPwJbbihn2xd3P9+fYvF2zR42Ttk9JHEyy4S4fiIKU0zNw0SSrRxDh+Q5ag2nNU
 jobrQ3p73PRqYhzsls6zG6tMmM3bhzO5690K+KlvrfePmhuvT5GFNGM2g1TvzlrDHmMW
 y3ZnbkEXZvLm2aS1i4t2tAC/PTqLWUUa5RW46iBeW7lkETUxfQAidEwvXZeVZQFCLwJa
 bpPw==
X-Forwarded-Encrypted: i=1;
 AL+hErGtZjsaCPHZEnlAzV/mf8dP8Obhxsx5rLDquX0VZ5P8IahfbMIpvoLpPu9ubD9x9tdKkgZL4TDhDF4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG7H+HRwen1elGZK2+2Ab5HRXQdaqpkjg/vJpCugbE7SB4T5wbG
 HWaSiZdkRfWqVSIXNKWgr/EVggh0OuRFgkDgF/R7He/CBdsXpsroYJOY8LVkwONW4NWFiNGXsHI
 2oD41tq2ezvv51ZKcLP80b2rOPruTTs7qmm/UYQhRO/zrQdhTjyb1+J9cMmjhp6SfE1iMbjE=
X-Gm-Gg: AZFdTZd2Fssl0TSNi6h0oL40pwawx0+3NjQme6J83pz1ZnwOhe4I56UG3LVXJrgfbh4
 Fhg27g8kBFMGw9XfyLEi2V8WVyM5qrIdCW+FFKuOFpqbyurdG1Rh4OPBOxX8ofA6IVA180rOQZW
 Xl61cBn84uXRGQ4F9nSb22O+VV+bOCZv3PJfP9+zHfhCb6amVlHraYtc/3AouLYkj2rXN/MQzCB
 y2Mng5qX8CLywMa+bl+u6pd7Aab4lssiTsm+kxK+36l0vqjIuOd6SVWTZOLQmh68zEi9sOw29uI
 mTMrBjONHDfji5GvbMJkc2YXBa1ZwYtXeOcECLrZ18yO8/tRVILU8eRwWWktc0E2XNh78kTvegb
 oG/MkuPYTWJMzg8CwIeP0DZPW3dCHarueSXOu3nvRaY82vKydqWv0fpmJd0G2bsCehsdUjKwson
 mwr4sXkA==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id
 d75a77b69052e-5607c8b252fmr57304771cf.5.1797853845894; 
 Mon, 21 Dec 2026 03:50:45 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id
 d75a77b69052e-5607c8b252fmr57304471cf.5.1797853845431; 
 Mon, 21 Dec 2026 03:50:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a660d0asm164675766b.83.2026.12.21.03.50.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 03:50:44 -0800 (PST)
Message-ID: <fae6c7a3-c438-45a5-a941-e7bdf3155be9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:50:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/a6xx: clear initial bandwidth vote on GMU resume
 failure
To: Nicola Nicodemo <nicola084@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Jie Zhang <jie.zhang@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261221111526.12324-1-nicola084@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221111526.12324-1-nicola084@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ipadDZYps-7bwxvkxc_ZGE6A9MalH4Bs
X-Proofpoint-ORIG-GUID: ipadDZYps-7bwxvkxc_ZGE6A9MalH4Bs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX18h724v8t1SN
 4cpfc3TZU3ItwgRYC6BnOKw2gdvDpBFtb/6qUACRdOgnHeeMn3pyyuyRZ5ekC8WBw1MM/o9B/29
 ArZBdjhLQuD5H9ew+SgGiqFUqv6gSKg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXwflzXeHu4R79
 NE4JWoYJtTcBC3vNtG2/sPd+hDqoa8Q1YGrG3JJYfSW77UB8qcx2RD6ZDh6ZD4O7xjkdq6AME84
 8EKl5N4Mh69RKwfhRZq0ozfq0uiufaT1WabcQDt66qfI8AIovJ68dJ3m4JLadWRJNeps2xi1jiv
 XKcfKj90e8XLJaFyWaGwb3jqzSk168WRPWIl9Yy+cmIsxc3Ha7q1bl+yr1aqgjth4sNRudR6Me3
 YePXv2PCENA7+mX3oCsxrgD8pThtQ+BmNIvZTPm34Rjxq2ZjWSHjro6YsoEPvsdgLWFSojsur8a
 fPseuj10qJKyntdC80NgRhQNKa3Sh7dEOt45wI6E2I3VBkubYbz2pEtNWrpjC3zKDv9LSklVWLv
 i6eC5P/ISYxaZ6ibkhGKlAK/bUa+kdR77oFTPEBrbrtBrhMn5OzH7U80JCK3fr9tu2p1YrgZYIV
 cL0ah7MonDvxN+3s9iw==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b291296 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=KWrv1P_FxH310fcWyUIA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 12:15 PM, Nicola Nicodemo wrote:
> a6xx_gmu_resume() calls a6xx_gmu_set_initial_bw() to place an APSS
> interconnect vote via dev_pm_opp_set_opp() before booting the GMU
> firmware. If a6xx_gmu_fw_start() or a6xx_hfi_start() subsequently
> fails and jumps to disable_irq, a6xx_gmu_pm_resume() returns the error
> directly without calling a6xx_gmu_stop(), leaving the boot bandwidth
> vote pinned.
> 
> Clear the vote with dev_pm_opp_set_opp(&gpu->pdev->dev, NULL) in the
> disable_irq error path of a6xx_gmu_resume(), matching a6xx_gmu_stop().
> 
> Fixes: fcf9d0b7d2f5 ("drm/msm/a6xx: Add support for an interconnect path")
> Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
