Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C70D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqoOWZwp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UP5+B4Ai
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADCB61133B7;
	Fri, 11 Dec 2026 13:12:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAAF71133A5
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:12:06 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pG2I3882442
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:12:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=; b=fqoOWZwpDrlvs5n7
 W8wPBgGqLcFP7/+WCMk0uccoJEZFCudCkNsfHbxJkdhWPnFzbKpxqlzifybdKkYC
 Esk7i6tdNXYM38WLBnyNuNVJ8CYAZq4v+OsxIk9TYbO2ds5QqfNe/LHq0TLARyGk
 m3EO4qNpdcjcDpsLsB75g74xZCisNheXtxFonQTBN0ZXoxJRW1EMq0WZ1qDtcXcs
 v481S4ZdaCcHtDavWVKfNd9E3nELhbpt38Qj3l3c9paiCxKyQFV9kJmoswmcN79F
 sbhbU8vJNAcv7a+34Jmmt2+xBAqs8AAZ7CcJawWfvwos2dktf5+G58e1U6QE5sCy
 62WqRA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1dqr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:12:06 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7db02f5350aso21562137.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796994725; x=1797599525;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=;
 b=UP5+B4AiVyuBE18CM3QXIyIkbGL1NjypBBvOe3LArvqbp6Hh8FnKAYGvSfJ2tYBuPd
 3gshKwOco32lsxqxF4RymXRYWyhX8ar+EGvpKJnVnVKJKzaNRKoH9Xy+V0lI7+kYj+Nl
 jA221ZY8xlNMUge8CKt8EorWwFdnP95TnSTxzMSfYsMYvwMVWBypi2khr+7VwWT0Zeyj
 kY87F5SVRBJ13xg3/hoEa7cBGrk6QoEaoZGTF2L6dA6OuC3IaNQgKpHmXkqtuADJAn05
 qc8ZETdL6YnRYi/fU7+fPn+zEni/uwv4McYovJwCQ8QDt+mIDbUWhUEv0wSpZDMe6DBr
 lu/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796994725; x=1797599525;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=;
 b=dCLQo8/NxryIluepDlhtF1A4vY7D3YofhKcvQIkDEIuNPONtqnohpNG8gU+aghM6Xo
 Zk+n/Wfa4Ea8KcsECwXmVukjsvO0rdSm0x1Y4XRvXQ+etsIu/WVyjb+slKa72bCFNzLZ
 1UH//ZJJQMNmKox9PUF4HlH+bC+HXkZTqhY39sDkK7Sd3P56aEkJ+Z+DZKT848JD8x9F
 I049nortgfp5kB7Cdgp99viYgkHdSgUAMFDxw4nencx7TR5lynlhzqtjpppj4Zbi3K9y
 mLtYg+bW4vakrnR5IcgPIdV02qgz5AnPt6k0xP1OdUcJqnWW8gLx3QG36X7YimUrb/Rm
 V8sA==
X-Forwarded-Encrypted: i=1;
 AL+hErHoIZdVRGam9mhwd0vA/1RbWmqfx2HaQTfg9jTswGmt+KUKn80Da7rES1k7ayjiFFy7wyR3bPdDELU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFlhCkuGrZOqzk6LfUnoKaEmhltFpCiYL4NizMIHpItGW4Je2dQ
 tAWsiqA5wotNKVhNY3O/rkfxadm2rWG2BqXYwcyrS6aUzqI3qgaWR3d3lxFPJi+dttkCojUrnUf
 QTWLz3ripVhLwcj0pwlx8nvSgYNyMJNOz5aC8wfyiuHgNE1OQVoq8bsT5GOhOPcImH6imE4M=
X-Gm-Gg: AZFdTZeupiP0stLaEF9/9AmhaZJEJ8xct0PhDWip0tCk/Kgj91GdeharHW7u5rZ3aYl
 aa3TMJxxumc7GioiC3vpVMnOES2si4VI/kDNIuJa3bAx9nAEGlgIp4QyRA/fLQo/cLGHSRUYqsz
 uCALQgNRG2sOM1NLp24vLbFI51iBPLX/1Lb+JUlwXLO/936INvD3kkNbRgWaMqCp05pVGbe5yhs
 26tk88p7dSNAds8QxmYctKmTR8YQJu1f/j5kWjLCz5FeJoJrQlj2EpFphJ/ZNkRSPhfgdklvt8R
 f8Dvxo/zhG9u4EyntkdvE/NTaV3+SpnmhD8xkQCxH6+R+FQIhq3Y/OBUnyTPKxIMz4SJBxwTPdA
 P4mYZFDojjmbE5olvSU/6gafMqS62PujUqplJrIiQaIE/lXQw7BsHMUwCtanoapYMGn8jcoA=
X-Received: by 2002:a05:6122:4a02:10b0:5cf:ad27:3a67 with SMTP id
 71dfb90a1353d-5f0676ca01dmr1689367e0c.5.1796994725130; 
 Fri, 11 Dec 2026 05:12:05 -0800 (PST)
X-Received: by 2002:a05:6122:4a02:10b0:5cf:ad27:3a67 with SMTP id
 71dfb90a1353d-5f0676ca01dmr1689321e0c.5.1796994724690; 
 Fri, 11 Dec 2026 05:12:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0950653sm79293966b.18.2026.12.11.05.12.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:12:03 -0800 (PST)
Message-ID: <513aa4e8-0e1e-4241-9f06-d23c91d56b2d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:12:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 30/31] drm/msm/dp: suspend and resume the MST topology
 across system sleep
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Joonhoe Kim <26rote@gmail.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 42eldq4TAQbCoUGPEX54dlUSju6yjtDA
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bf6a6 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=aEB_Kgjio7g5rf7PxPQA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX+cRG+ahC66iH
 PcHIEa9PrCwPAtKFTfyY1d50iE9pVLS3vghIC+PtW7oZTXgO6nZtXxqa5E2HWVcwnN8CgSpdvi8
 qTnb+kYobfnpKD4FPciL5gbHOk1w0mWCUCuGoi95ZdSZYD8GupcvJkew/o+AT00qNUMm8olWysp
 4rITWBZ3ax9V5Xec5JqDCu7UiqWVVZHysMqygBMVOcLjXatarjTMaq0j35YSfc/VH1Oy7JTB0dd
 WaQEOVVUexZwColBfnN6qXa4HtTJf5LyWLOeHcpMZMX9i5kz5/69WBB85MSMyZVDcgx/bi6u6M3
 fx5th6BYjrtPX97zynK3/2fg1aB+oGnyrP/KFTXTvTbYYpErBrpNc2IXuAa5NzCgnN3sRSnBn5n
 jstjlc+ikV0ZGCWu5agE5cUiOm47XzHns3flr2IX+XCRukR3UBahkFukFzt2mU4q249kPbpdtJB
 QxM+tximnvl+JizN6Vw==
X-Proofpoint-ORIG-GUID: 42eldq4TAQbCoUGPEX54dlUSju6yjtDA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXy0DB0pcLLwUN
 K9P2aYCfpNEqRPeZtApfY/1h7RThbbd4VhuC45Xwx6nrzCpKUkY5XNwY+kA1Xs9MSIKgaJol8Mn
 ji+sh5IhZDWvl34vg6+gDzwPnmYoY4k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110052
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

On 12/8/26 12:05 PM, Yongxing Mou wrote:
> From: Joonhoe Kim <26rote@gmail.com>
> 
> The MST topology manager is not suspended or resumed across system
> sleep. Its work keeps running while the controller is powered down, and
> on resume the streams are restored on a topology that may no longer
> match the hardware, e.g. if the branch device lost power or was
> unplugged during suspend.
> 
> Suspend the topology manager in the DP system suspend path and resume
> it before the display state is restored. All streams have already been
> disabled by the DRM device's .prepare at that point.
> 
> While MST is active the PHY is kept initialized so that AUX can read
> sideband messages. Release it while the topology manager is suspended
> and initialize it again before the manager is resumed.
> 
> If the topology cannot be resumed, handle it as an unplug and send a
> hotplug event.
> 
> Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
> ---

This commit should be moved to before MST is marked as enabled,
otherwise bisect will be broken

Konrad
