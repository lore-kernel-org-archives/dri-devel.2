Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD89606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PmH1jtH/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NC4C0WA5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C441210E88F;
	Wed,  9 Dec 2026 15:13:45 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C470C1122E5
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 15:13:34 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9BEhGt1062889
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 15:13:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=; b=PmH1jtH/8xLaE0AA
 4Wilt6S0NlepT9LgzlRdSINOwLERCcx8PqwuKBFg8/CJ9tq3JPpZ/R1rocjbJL2M
 ITN5IDHe7CbM/i48z1xxbmLJfOw0BfDTzMvVjOFBjppzwf5N6AV1ghUBhTqNutFt
 YR3zuzNoxmwfnes+IzuZGu4kj6w3gWv84oCNIoB+AClWa5XogXEgTWyAarhy6euw
 vPfC6BWpwOdACxgz/c9Pde8ths3UP0ujoAz9+oRXEem/3n1QXseO3EAiK0Rtljs2
 FsllZ6EwvISZdDfNCbGgFepVn2y6ok/ByHTfPhR/QqthNigUBnCusggc+ZyzthM+
 Mr6xjA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs39m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 15:13:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f03a137f6aso9931435ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 07:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796829213; x=1797434013;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=;
 b=NC4C0WA51CO7JhD6cVwGlZLFA1O/W6/cq9m/hoShPMbY5uguoprhCAjCgpyRgB5aDB
 0IySH5aci64qqce/6laRje9W3Doqk83tV6/bA7YX8g7k1h+1x5IvLc27LcIKBvGeNS91
 vsm/NS8bZbt0qPKx4aHQlV8q+0c/ee0xOAQFVk/MPbQ4Udy1XfB++jcqeB0lddKHo041
 htVDre7F2i2HbwHswCc5S7IloARH1wNWiRktE0r662I7J+1mAmMghLjmYuED8TMvoMRW
 dfh0Kqo3RqnGSo4jaLfljN/zPQuH99DlGTweSuMenQgFegK2VIwxuwh5aizZzI+O24WM
 YHgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796829213; x=1797434013;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=;
 b=G/2XLAAedtPClnFdBNelHlzAY1aSfceKAfE0K/NTkLsSyHtJZuF2szD3xX/IhhJC4W
 1HgEC9snPy5ftyHa+dJRlut1VEtrcGFjr14ih9Z12DTSt977vYxI+iDuffMfZdODkRZx
 113H8bWaKdKx3SMwWVGcuCgF7OaBWNeSCxWS0xgofKBsy8MsIzABtU9dFRQe1n9+4pND
 /k2EUIGtinaNqSeVRQAGcyCGyP8/8Z56qK0RPGztAcQE81zMZr/JNeqmNLo/6wpKE/8M
 mOJSKEsh2Zpunwsoo/DeONE6FlLEefgOuPYVsX0xhTPEoTM+TUxM3j8wnNUXU50+BN6c
 xz1w==
X-Forwarded-Encrypted: i=1;
 AL+hErFgI73mPzcSDRHkqFf1IXmWeksOnhp57I9uJDmo1nqmqPEHJtnExUNmDN/qBDUdCCgAHO34XlEUXF8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE3Y9agzxyQobvDAd4f5A5BAV25cF9eCNiFvDw26eYeSCueUFv5
 +LAI+9KwXwbFOR0hf01rx/EY3egQK5V1uYDidIOWZHvfPh4JD/8SNfDcdjhOLcRDZ5H6tGVw0OB
 JjNXC94GrJaYuBZS/PQ8WtoPAlG7/t6DhwZBjXLBVTBRI1niG3MxdwZMbfPOwmfD6+DeYEbc=
X-Gm-Gg: AZFdTZcoiIcLACcEBhXtTAC5tn332+rqCEDFT3ZSSUk3NCI++NB5jT8rfqN5loF0Eyr
 tyZZ8SyBHiL+em6Ia/q/bCDijOGpqKeuhRfoTbJ2IjZq0+qPpCjXz/kVCdX9xBEBoCMa5Rg/8FQ
 4X8PrLyhhA7Wr+9NkQcAWvuJdw0Pt1lAnaKqnXsON6jkbSLRUt/7ja5D39NdMkkasdCnl4m6GvZ
 2uN1PrmdEw9KnNcDkUUqKofReqPyPBFavHg2eHIYrMQuuwpCG7qpeHoprxeWone4bGNQ7xz+7iA
 Wx7Ejc8GU/DGmXQVyZ4ZwX6/MmBZwctaT3Gy+7LDkt/+kmNtmIFwbyzonqboMBqMh5FYhE2I9oz
 OlRz2Aw4PafCtFERaArAT/zj6cbhgVj1Euv+BBb/g9Fw7Mky4GpaJBxbSsxItsvct0IwB9m6D
X-Received: by 2002:a17:902:e886:b0:2eb:1dd7:3aa4 with SMTP id
 d9443c01a7336-2f42c58085fmr30858245ad.34.1796829212636; 
 Wed, 09 Dec 2026 07:13:32 -0800 (PST)
X-Received: by 2002:a17:902:e886:b0:2eb:1dd7:3aa4 with SMTP id
 d9443c01a7336-2f42c58085fmr30857555ad.34.1796829212031; 
 Wed, 09 Dec 2026 07:13:32 -0800 (PST)
Received: from [10.204.104.211] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3e40e1sm18508545ad.54.2026.12.09.07.13.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 07:13:31 -0800 (PST)
Message-ID: <8a74ec8c-75d5-4a68-9d07-10cd8220701b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 20:43:23 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] drm/msm: Support for GPU in Nord
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Aastha Pandey <aastha.pandey@oss.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <av7SLvRI48ZfOqU7@QCOM-aGQu4IUr3Y.na.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <av7SLvRI48ZfOqU7@QCOM-aGQu4IUr3Y.na.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19701d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DU9_st1KpjK9hhvE3KsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXzBhSWGoBhGNe
 ubKtMuhQBmZ7onwiZfqnCCCDIj9/7LDbyEQ58mss2a7DGK2dAU59tiRjZXgmoivtURQAut+YKiK
 km741K8lX11wez7jx6GxOxvJPLqVizA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+1xmf7NlkVhf
 hbTQe5p2fWnaWnQjJco3XJFA4529MVUnbRVVT24107Edp9PqF4zBDEXqmb16aCZ7m+HgHpVtkiA
 cLK8kdmB+j+wHjAyNIhxTJuN/cg+yQTRq0JBOLYrxrRbvnFfHn1xd2Dl2p/sCQc3J+IQ89d8mHN
 2ry/Nrmsm9xOY1EpoYgvPrjphD+bMax8WA2SX1jVD9ubeJX9yGQUUUPuTkht9C8YVcG8ZqCHDBH
 hrRwJUCaJPCs4Ff0zsgFgFsTp3juaydkF0Y/V4UydTMkO5Vtc/wRE8dBZgu6KtobzOqx5fIAlaA
 kVewWBL87ibhG9Bx+BI7L3AZ/GAtz/JD97gmQVFp6HwQ22xSMyGWWkOAvlLOfUxaASdy25SaEpV
 dzNfflw/ngM0rpfWOnk5XBFe/Woofqql1L29e5X6bxx4x0/dciJtmGJ4Z0bmtLd4MOlc06j/1K5
 S+Vom2OMZ5CXYmX4RSA==
X-Proofpoint-ORIG-GUID: olWVa3vsTNT0sK4ACxugjT75LyEAV7ZN
X-Proofpoint-GUID: olWVa3vsTNT0sK4ACxugjT75LyEAV7ZN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/19/2026 4:10 PM, Shawn Guo wrote:
> On Wed, Nov 18, 2026 at 04:30:03AM +0530, Akhil P Oommen wrote:
>> Nord is the first Snapdragon chipset with 2 integrated GPUs. It has
>> an Adreno 753 GPU which is very similar to the existing A750 (SM8650
>> chipset) and an Adreno A735 which is similar to the Adreno X1-45 GPU.
>> This series adds support for the A753 GPU. A735 support will come later
>> in a separate series.
>>
>> The driver and dt-bindings patches are for Rob Clark and the devicetree
>> bits are for Bjorn to pick up.
>>
>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>> ---
>> Changes in v2:
>> - Rebased on next-20261116
>> - Collect trailers
>> - Split the GPU and GMU nodes between nord.dtsi and nord-embedded.dtsi to
>>   match the existing Nord layout (Shawn)
>> - Moved the GPU cooling maps into nord.dtsi alongside the thermal zones (Shawn)
>> - Fixed the GMU OPP table to match the clock plan (Konrad)
>> - Link to v1: https://lore.kernel.org/r/20261009-nord-gpu1-v1-0-a06a6c57bde7@oss.qualcomm.com
>>
>> ---
>> Aastha Pandey (1):
>>       arm64: dts: qcom: nord: Add GPU cooling
>>
>> Shivam Rawat (4):
>>       drm/msm/a6xx: Add Adreno 753 support
>>       dt-bindings: display/msm: Document Adreno 753 GPU/GMU
>>       arm64: dts: qcom: nord: Add GPU and GMU nodes
>>       arm64: dts: qcom: nord-rrd: Enable Adreno 753 GPU
> 
> Akhil,
> 
> For the future posting, can we split driver and DTS changes?

Shawn, for leaf drivers like GPU, isn't it better to post both driver and dt bits
together? I try to combine them whenever possible as it is easier for reviewers
to see the whole picture. Also, personally, it allows me to track fewer series in
the mailing list.

Bjorn, the driver/dt-binding-doc patches are now available in next-20261208.
The DT patches are ready to get picked up into your tree. fyi.

-Akhil.
> 
> Shawn
> 
>>
>>  .../devicetree/bindings/display/msm/gmu.yaml       |  33 ++++
>>  .../devicetree/bindings/display/msm/gpu.yaml       |   1 +
>>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi        |  79 ++++++++
>>  arch/arm64/boot/dts/qcom/nord-rrd.dts              |  12 ++
>>  arch/arm64/boot/dts/qcom/nord.dtsi                 | 220 ++++++++++++++++++---
>>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |   6 +-
>>  drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |   5 +-
>>  drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |  35 ++++
>>  drivers/gpu/drm/msm/adreno/adreno_gpu.h            |   5 +
>>  9 files changed, 361 insertions(+), 35 deletions(-)
>> ---
>> base-commit: 38c8be16846f10f3a710351357e4f4ace7254c8e
>> change-id: 20261008-nord-gpu1-7e71a91ae653
>>
>> Best regards,
>> -- 
>> Akhil P Oommen <akhilpo@oss.qualcomm.com>
>>
>>

