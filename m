Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE4F606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GdsByqkM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYZOlAJd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B436310E66B;
	Wed,  9 Dec 2026 10:30:50 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A357110E66B
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 10:30:39 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ASWL71407281
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 10:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MXc/+5zr46ohhQtv9Rsn2kfUZ7EZ3/uF9txqMI0q0n8=; b=GdsByqkMd8cJyCPi
 CcdYLJBms8zLt0rK28WGUHVMDGzHyT5JQkWN+53/t1+zLcRDFLibjyI0I++2WI7b
 K7s5W1ZftkbdW7QRsXdGFd5SF/IRhhpoyKwuuQWOlwjRAYy32awrvxM+dxXkwPDx
 uRbxl6eXtIRbc0N1NjUVDCk2ls2+x/cHaZm93i1S2btGSm9j+TBINCZenvpuJGrW
 CZPrWUXXNvMeyU4eYOL7dfI59BAavuJyACQYj6jWYIL/DhodUZ1rquTeLShVD0t3
 4achCOdvPbvQ8WQeLnEC36OQxJyvLYpAZxRIw01+kEHj+gp9OVqqe4xXRNwUVcSZ
 ejCGzQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresay7p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 10:30:39 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-530cd3dff25so1482821cf.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 02:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796812238; x=1797417038;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MXc/+5zr46ohhQtv9Rsn2kfUZ7EZ3/uF9txqMI0q0n8=;
 b=iYZOlAJdhc+kTn3CjcD/3wnidHoipL5Hd+AOSma5O/0kB35LG6ftvpj8WL4RMJ2ssb
 KBAdd9ovIXd/XuF6IXmTAAKlSM8ikisseUm8KP4gOMPcFkYSkzjJe2w9ZPAfdsMPzihe
 Tatj6bviZRMlciUZkg7QzQzM+uYIvz0CS/0LVudmni6coNEO3ztL1w+tUtc0w98SIZXK
 SChJzDdbLi3sjDHEQjAQ5A0wbnoOwBRWv4yi3N2g7aZTjc43z9oI+4Rxuv9xXz9uGY+b
 x6XJIbfb4PXxncw/PWlR3YcjfBe71OvLwUeTO+qI9uiBg68Djlbs9dIoGsJQJWtrnKB9
 TR1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796812238; x=1797417038;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MXc/+5zr46ohhQtv9Rsn2kfUZ7EZ3/uF9txqMI0q0n8=;
 b=hamP6A8BL4LfYT9RMCvCAP8OeKv3f0XGPSwkVYIZL84CO1PdqjGpbj5LvlTRHKoAuK
 bGwGaDztTuGwpTblzcjYeCeNH3MRSMz+pIqoSM8Y6wGPHx1pEnvvf8rQqjJWy8XAoo80
 tmsrJaHDojSunJJ04ImaOBtLiC8XsELxANtjtAxxPSqJPfjH4cW8ofd7djkq4aEy9ija
 v0BIrjLl4cwgkqVRyafTjzq63h4ErD9TWCUXi1PF0T9QoxkZ+zt3NEL+ekbVDelZA8e/
 1L3lJLMfBKmsTZeDD4zPbRkdjiDaZkNrpnskNapn26OHEtDxro0RcXTAL0eKGaJl4+TS
 G6Zw==
X-Forwarded-Encrypted: i=1;
 AL+hErEDGtdIBInXuy6wYnsuXgIjrAYuylBFE34psEZjaAttBuQu0pxSWzKzc089YEvm1+3CjR5JbKz4YrQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8vSNTNYhRgovKxKCVuD2qTaicpStXILq5lUdaqDWahIYugqRA5
 OukGwWRKacuZQpoXiJRyYcYbI0vaY7VZrRo9vC5PGij8yvh1AfzQCozwqiCe5uaT17dRpEbS2kt
 tvlf3qIdCTT4BwYdxCdLGw4DZ+UeUmx+yo7X0dXSn3ONRWOhDNF6aEFYNiENQRWByILvYtNw=
X-Gm-Gg: AZFdTZfQnDZNe9MI1eRQbH0xJZRIboocoRT44Geyixggl2p7G/qJRGsq7jdQm86W53w
 QK2p7WOuG7lXuRKJJzcLBS8ERENa1NbvlNgTZ7yMvJTBJ4UEsVvLLL7B8cQ9Sy768MggwHT9LLe
 LhKxksP185dY3jVPCjchntdWfRVLUcgGWby/BMA+nenYBNEsH+RK90o3TVClKOiMzV/iQdZAz6N
 UICGGwO7EAV81oAGKXbCxOfGb6bMmOxG+cYQc5HM0GWj2ptlbdLY2FQPXMnZzmAO6X25Qf6S+kT
 sA0L3nXTUDSDnzy7QF+OOmKqkUtx2xYxLS4HazzDTahyAhw7p4ezgOtwcB0Utw8eJ8ZzsJa+vHv
 cROM6Tuly59j85zfuiJweclv6sDSHk1MmRCRVAuADr+/i3RacjWKLFUcUxNU6OvMAC+u8IA==
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id
 d75a77b69052e-55e852dc427mr10264141cf.5.1796812238007; 
 Wed, 09 Dec 2026 02:30:38 -0800 (PST)
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id
 d75a77b69052e-55e852dc427mr10263121cf.5.1796812236690; 
 Wed, 09 Dec 2026 02:30:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bf8e33sm68381666b.44.2026.12.09.02.30.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:30:35 -0800 (PST)
Message-ID: <025440f3-630b-4038-a3bd-435778943503@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:30:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/a6xx: Fix unused upper rail bits in GMU
 dep_arc_votes
To: gollusciolorenzo@gmail.com, Rob Clark <robin.clark@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
References: <20261206-a6xx-gmu-dep-arc-votes-v1-1-6613b5f90478@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-a6xx-gmu-dep-arc-votes-v1-1-6613b5f90478@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXy6dWpgO/XXfX
 mVHtPHHwYstovDZcn1XjW3vXUxkAwfXNRfTHutpmjUuCx3HE5lYuR/h1OvsUEuaeKpFaAtWglqy
 AMi1N6MbDTD5pyR+W1SsriaLoxuE4EA=
X-Proofpoint-ORIG-GUID: 22dMRPe2VGsXPSW237EAyvyw0Ow4IZcB
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b192dcf cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=qPQVqiqi1YZQSncQ3wwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX5YFcEsIEygQl
 QRSIOYua2vAvnZMmfBRtf2Tk/VA4o625pyFWRW36iW6JQp/wPdhbfmqDtAdp1mNkPor7KCHvuAA
 T/QPq0TGlkRSckGrR25XNrQWrDmNiHMNT586QAEsbO7rXd9hjPhJon2n4hYyClONKuHJAtYkFoA
 kRby2hlWerFzTQWF+IEsznqtrFGAjagcshjswoFjCHsameFxll2dHPuNNsXBFT2VEweMWLWLO0F
 Sn9HfX630POqF/BlNXLO6KjKTxXSm7ZaJQJuxTVLEP/Oga5UQQQVFzbJ5czCMDoZT8VTYeUltWe
 RhkhjPJG/B3mxbniLxxEe02Z00jnxNrOMTzDLoyllfFHHl9ySkpIF/nV6QC399BZFnhoJVoQEbv
 cfeFMQYPsjdnQoinVJ9UfTXbfwUjVpCvERkcPFzwCv0GUNMs3yqCZh0t+u12cdzQdh3u3SwRxBE
 rLlcRtisTte8B21xEXg==
X-Proofpoint-GUID: 22dMRPe2VGsXPSW237EAyvyw0Ow4IZcB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038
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

On 12/6/26 7:49 PM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> In a6xx_gmu_rpmh_dep_votes_init(), unused upper rail fields above the MX
> index are populated with (0x3fff << 14), which sets bits [27:14] and leaves
> bits [31:28] zero (0x0fffc000 instead of 0xffffc000). The top 6-bit rail
> slot in bits [31:26] therefore encodes 0x03 instead of the unused sentinel
> 0x3f.
> 
> Use GENMASK(31, 14) so all unused dependency rail slots above the MX index
> encode 0x3f. Targets with a BX rail continue to overwrite bits [25:20] via
> FIELD_MODIFY(GMU_BX_MASK, ...).
> 
> Fixes: 06cfbca0e1c6 ("drm/msm/a6xx: Share dependency vote table with GMU")
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
