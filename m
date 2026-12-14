Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408E9606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB4bR7eB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PPLGXek7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EA7010F447;
	Mon, 14 Dec 2026 11:57:06 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFE8510F453
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:56:55 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHZ1Y1966770
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:56:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=; b=WB4bR7eBlBJtbV3I
 j+/hVxkheY6xozWDlVrKL6Zik7oiVAXpSVm46IiDDRucCMb6XUQWbxXI1skHUBz+
 YLhCamGjcSPXUHq/PomfJr0EqDsHMfJQcZyi1lElDE4f/o0/wAeZk87sakGgAKOD
 eHHHgE6F+s38089yumBxRoaA8Q8J3HGvA82HimiFQ4OS6CMY4eCBCuGQR8sjpKWP
 uuppxFVd3+HGxcWJZOrt9PNmOaztfwX4k085JSdOwJy0JF3bInBSnfL+NPtCIhdY
 3ZqhGMzCdibXP7TbyA/UuFL5vcvPH2hgNBo8/52SbnbBhBIORWvdvkh0n0ailfmU
 EeaMFw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8jx6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:56:54 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-924061553ebso4022176d6.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797249414; x=1797854214;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=;
 b=PPLGXek7FIS9khzjfGQH19/SjzuxulJpwSrEnyfaezPtNkbfKHITs2QnlFxzHjeJGP
 VuCqXa0qSU/gerd4MeJy5I9rjudQ5KKTFACj07SnPqBJlSNiQpwWe8nw9QFRB8ZA51yi
 T+Wmv6m+5aHqqD0CaEJJq7w2U83PbkF7mdfEftGnyx+M10/1oe8vLsPSsdTo3M2L1tCn
 oRaunQyvVqf+NWXY4He+9PJd+PuFdCXlXk7WW1W5ObgXJjTsCNYgoMdFTF9vLFOi287i
 yW6ENdEkiWLoPVY0XCfXP/7chdGvM0XNS9d6mNWIzRGSjJtj5AHdzIXenItqJmultdYp
 cxaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249414; x=1797854214;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=;
 b=ol+4IjXbR6LiQ2D7SGv9iB8zgDjBT+KMShxctSCcAOE7rT9jCR5Q5Y2rVKaQx2+W/E
 J2dSOBCQg5pxzazR61UHho9s/KsO2nyMVAqD9J2TZm4I9/EenBWd+9SA/xQEYIkCyCDQ
 VMv7FD9Cmlb/ciUnChX51H6WdYftuNbSYiS6GIp0TLq5iHBmWv107aMhNr+nMY5Ggi23
 B+dvxVp/ztrN9ufqJp2E2x6FJ+h32aCZKPq7RqMfYoK5lp2I6o0pKpWLW2kvuaV/AMV4
 Hgvd4z0yRjk9aj4Zr3Blgw6qeKzUq/9q09dt+4LsvDstQ3FWmjlTLN8y1+oLUXVoXben
 ytVw==
X-Forwarded-Encrypted: i=1;
 AL+hErGD6Gxjsoj7b1M5DmbwqTrkN7+jD8/Ef1GOTz1NxYJJ3dRGGrcgiC4iZMCvmzcFfWUfQRGPPbFsCxM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEanpn6kdaDIJUeB+miChcybwO+d074PxeyxB+jTGsZ0kfoTjFC
 MDjcxK5vRX4deYI50vHDXg2OSUa4aAutp/u4DPF5yr7Oo52FROIryOhEZuvol3TqSisXRIY+CzD
 kHdWgkl7oqWOqP8IqoZxafc5oO6tr40sL36eLbS0gBEyauiyCp16UvnkNRa9ojkeAf8ow4Q4=
X-Gm-Gg: AZFdTZeQV0GGDQNt/5G4SW/ZRwKBdD9pf+LQhiQbtEqm7ku+bDGtYwqGjN+HFWmWywC
 UToI/Ye/oFAE3uoVwm7Kz+yNhq9xs6V2KrIuX6qP4x0CZ88StMuBnjfDzqj8keeEXTccK/m69Ld
 H2a4xgQf8iFPESXTVZD5qAFggBKosnBSrhP5DITNBSs00d5VKxuSiDmiM0ODhQn/YG6Snn4WiMb
 QODxvAt+lY8I79wlSa+lAH0rHcHK/O1G+qfvmd76GftN4CGkpfame+M4TTXnvfiFn6QEluDooLi
 YAw/jQx/S1R343n+Pqhb8m8ZWMVNJvGOGch5HTaNkndm1Mu39Yw1k8TgOiE99urt53m/qPf7UBM
 F7J4VRvlO3HMypatQvnv0d7aruPlGM2ZF7ELz2vGFzY2Pg4qJfMIcDHmedoQQYFsWmhyAX7s=
X-Received: by 2002:a05:6214:21c1:b0:923:c21e:5b1c with SMTP id
 6a1803df08f44-923f3e3cb5cmr195454516d6.5.1797249414007; 
 Mon, 14 Dec 2026 03:56:54 -0800 (PST)
X-Received: by 2002:a05:6214:21c1:b0:923:c21e:5b1c with SMTP id
 6a1803df08f44-923f3e3cb5cmr195453816d6.5.1797249413481; 
 Mon, 14 Dec 2026 03:56:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40d04b1f4sm1897253a12.9.2026.12.14.03.56.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 03:56:52 -0800 (PST)
Message-ID: <2604a490-fe43-40c3-b446-9b13c2acbb76@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:56:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] drm/msm/adreno: Add speedbins for A660 GPU
To: Demeter Barna <me@fromdisposition.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
References: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
 <20261105-b4-sm8350-gpu-v1-4-a7175cdd6512@fromdisposition.org>
 <56ac1346-3164-4418-a00a-168323787535@oss.qualcomm.com>
 <9bb065d6e969a550eec543cc888d1bfb@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <9bb065d6e969a550eec543cc888d1bfb@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX3rpTgGTszu0a
 lCii4ZplUSRjgd5urNZPRMo/yZpCYzaJhbnF3bXjx1z5FScUcj4pMbLJToa72mm5skDFbTX3jBH
 cznSZ9oDpVC2m9TmBojjdb0pmO1aVG+1NGomfi7ua/VRz1s920z3V4MrFLnXD9CCyCGblaH5HeC
 LZJcf3B2LSlRfqVU2GgWCuDQGRnhZ/wm/tX3mXvJwjvYlb1a/IgBwFG+An8JZsCQGvRCV/4Rp6M
 e8MJXPXDkdQBht4xhJ2E0vOUHMc2APEKd+gab1KZY5Q6uXJ876YcfYXEGYobVcBnrAPouawp7NV
 /U6O0pJ7SMny/zb9n/+zvSOp6l02V7DAozA0UAVRFJfiZA4MTvdKAIiuU4HraCQ60vL1v7oFl4N
 wgYHZV2Hw7EFjHFPKXl/PicvDzMgZd8MuYywB+rBmOVGhdccN2vtg8QegoqorCw0NtdEFwt7XID
 yU68CFjexhx8JPpTIug==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fd986 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=cOfL_LdV7U9gyIxE0UgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: M208XwRxTRhxQkWx_n-pI-OtzuRDlos1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXzSeZWsdWAWnf
 HswQ9fQsk+FKGYGDkrVh1sjqSXDrnG7VkrQFjRuCNt9FwVxvfH4hZMPDaPv6et0i5plfonXpZxb
 EsXBSNVGqgqZvBf0TFznL+MDoN8YUvM=
X-Proofpoint-GUID: M208XwRxTRhxQkWx_n-pI-OtzuRDlos1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140047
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 1:23 AM, Demeter Barna wrote:
> On 2026-11-26 14:29, Konrad Dybcio wrote:
>> I only see at most 2 bins, what's your source?
> 
> The downstream devicetree. The one on my device (from
> lahaina-v2-gpu.dtsi) has two as well, 900 and 840 MHz, and my unit
> reads fuse 1.
> 
> The 738 MHz one I took from a newer copy of the same file, where there
> is a third table for speed-bin 4, for example in what OnePlus publishes
> for the OnePlus 9 on Android 14:
> 
> https://github.com/OnePlusOSS/android_kernel_modules_and_devicetree_oneplus_sm8350/blob/oneplus/sm8350_u_14.0.0_oneplus9/vendor/qcom/proprietary/devicetree/qcom/lahaina-v2-gpu.dtsi#L903

Got it, thanks

Konrad
