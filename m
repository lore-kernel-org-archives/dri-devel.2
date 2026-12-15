Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E659D606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fHSG6GOJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LSvvDseO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AAAE10E08B;
	Tue, 15 Dec 2026 12:17:24 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C4EC10FE3F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:17:13 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF8kTWU4125708
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:17:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 +8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=; b=fHSG6GOJvnIEohj1
 j8EJ0gAvANdX8Ft6pBQg9tgLYEXWEJzlx64mObDUrTEwIhCqVw1MN4Ww0rVljGt1
 7UQ6OqGOIz1flI1vw3eIAbg/KlWC8Tu8q4B02clmvLylyzbGbiorcHiXAhioRicv
 uUjFKlot9RE8Vs2OnlYYxU89slRnAdJbFsnHBHLxCvj0MBlHsrYNZrs9vHV17klb
 YWm5iX8Zib3EIerbGAkVLLugNU7a5VULGIGnCPtoKapBOLL3RpQmrpYc53bbUVeK
 kMBP7+j+Tx6KQHUJtt+qeeu4nQc4j1ko87UHLLiGeaWMnN6S+SXCVKiKPdqQenfV
 lVlRNw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2qeu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:17:12 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-5f0282786c5so28110e0c.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 04:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797337031; x=1797941831;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=;
 b=LSvvDseOZFauRT2upLP6ndgM507RQmGDoIzTOPA2vLeSgboIunV7FwBDSjbFXyorXt
 z+fsZ8ugbPUK5N9P572bmSHdnY8VUvizSjFTeL/d90p4d3xPkWwp7TPh2PeWmqyDxihj
 0GVixHODvpwZjHc3VJdMWaY9E92M1ijenpE9Ccesd770yBmAffUuLPH2sEEz9fOq2ZF+
 sEXgPkTkguwPfZYiS3gZjWo0JDR74xUCHW0CnJfYMEWaXfPLtJEo/9SmzeAN99GlCuyQ
 LP/t8CtNCLg/48hl2IkJC7CevNV5/zgyx3ju5P1MkrlTIteQJEbP7FI3jowYaDZmvwIB
 DcRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797337031; x=1797941831;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=;
 b=0+9YC08LzdIPLnXz68JuwU7OxQCoaPfatmj8qk3bIMM+Otv/p2DGs7rMJYzzuyr9zX
 tnbDr6nZykWfJypVqyDB5TILhAshwd141NfvKtja2mCH9xOISKbF7Ji+tRChfz+Tfl+8
 MNogMYMPFJx8qcDbaWcliwyfoPLzUftZqBC7tmdz12X++PAZ0IAOlnrrha0rBBAutE1a
 VEa/8fDY2+b5i+qVFdWcLVElTgp8xuWYYwFT0Tpu+Binw3VsvzSzWNJs6ikHOBlVgZcb
 ZUjPq9z3NjplCv2ObKsn1SEZWfYEag+L01c4rm67K2PHNCW2Q1uhuMzPfzx1Hs1mOCAa
 9shw==
X-Forwarded-Encrypted: i=1;
 AL+hErHCJx/fRmT665JpYBhRwNBNOZ7W//Ao45hwxLu75vsEOBgx3CU7KRnF4HrO7Jka0wCuwN+6hESM0bY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEvDsYXQASyOL8D89jbl3oefCDkciro0SFpjI6dMxIILcnEjeE9
 u0nEpoPyQGNcEyc4Bq5COZgHhb8zanaCo+JyvisPRHQTl4Ge49LB5wt3vzkaqL7E/IfA9Jvg/Jr
 7IA5rD2rFwYRzdtHMeD4HZAXw/e0ubYMm061KH5Hpw4h8bEim2syHm+tUbBUFbsCJ5l5G/RE=
X-Gm-Gg: AZFdTZcyHY1bRUJeLnFjliMZmCx9BCk6z5Z7Qp8IyodL8MJtdLdiK9OQByEEHChDqxx
 25hJ0fvE13jQU3UvmwuKhKZiYEG2TDAR3LfGKXmYZroOqIGDQesEJUvTgrh6vRRZzTEGhjIwbMQ
 2tTzt2S1BX/Qx8YGkyVf2z5IYzTpr0W4TUUh3lu+r2AqgOD7GELrN6ojViDZWLyfBjb8a2lQ8nw
 NEkFl3/VNV7nkToEcrciy0ujVeK+EGWc1FxPlQBW6O4y42IkVtlkbmsIT8CAHn7M/nWtXLk/LM3
 kAhneZvdKOUGFXLKMKlNIJdJKM5LgCm54zMQ4jM9d/La4UccRS4xifrVGNpfpdkREBDQIwP4Jed
 KRsksnq9HpJM20Y7XNmH92owCPSJmZ+3qL9ZMqg/DG9+ied+BBhjc/nlC2s9LVdSeEknqEts=
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id
 71dfb90a1353d-5f06c0b0380mr6178940e0c.4.1797337031309; 
 Tue, 15 Dec 2026 04:17:11 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id
 71dfb90a1353d-5f06c0b0380mr6178898e0c.4.1797337030848; 
 Tue, 15 Dec 2026 04:17:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5657363eb0sm53891066b.4.2026.12.15.04.17.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 04:17:10 -0800 (PST)
Message-ID: <155ec48e-0b6a-498e-ae7e-5740910767fb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:17:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Antonino Maniscalco <antomani103@gmail.com>,
 Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
 stable@vger.kernel.org
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b212fc8 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=baIlw1Zp5k7f4dbZrEUA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: wpAklIbqBswz3Hz-L9oS3TRPBMK1iYnb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX4fgILy2oo8gr
 6a6bjMHN8bFPQJMPyyHY1WISq3U4E5ZcOsUhTKMbgBifyzHFtNAC6+3jf31vBx9xL8b6CVstva7
 SkY6lQyb2sq1WuwguTVCmBAuA9XxuLMqvp3zVMLsbL0iNFN65BJpYcUqeRVXghgXva92Ti0FF5e
 7Rtd2kus+LOgGsIhB2A6bA7FFUEG23qllQzjdamIsRx/QYtUcK4NN900oFaN7FRN0vktwFWnJx+
 DG8dNAZ1PGUBtcE2iUM4y1HUVK4N3zurfK7s7kdxg38+M3grgZKclEGfWvFlWey3yfR9HucdJ8e
 hQicgzyGaIDM8IYbqQQsbF9zR6ALRW/8RXVTQgyFAFL8VVk34OeA7nqqOQipha9w2XofE6RADMH
 E4j3pq82QUiJZL6Oiv2C6jXjatjxBuzyVXVYXgnWFKP/J8wsUc2Y63r0FKhPxij0u9tOmDQRRPU
 OYcDg5K9q3NCXoAs51g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXzSXG7b3XuN+b
 HZFxa1c21Ub5MJLIMKXardDRGMRncLgdSzBICPt1BeFubl77TMuEj0hXhANk/qlWT7R/PVtBzX0
 gArkPYVylE/Ujo0HmmBhrhe0UGT0lfU=
X-Proofpoint-ORIG-GUID: wpAklIbqBswz3Hz-L9oS3TRPBMK1iYnb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048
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

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
> CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
> as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
> while the icache/dcache/dummy buffers of the new instance are empty, so
> the first GPU open after a rebind fails:
> 
>   *ERROR* GMU firmware initialization timed out
>   *ERROR* Couldn't power up the GPU: -110
> 
> Clear CX_MISC_TCM_RET_CNTL when the GMU is destroyed, so that the next
> instance starts with a cold boot like after power-on.
> 
> Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> index 48f61b62b58a..90d4bd72f9ad 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> @@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
>  
>  	mutex_unlock(&gmu->lock);
>  
> +	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
> +		int ret = pm_runtime_resume_and_get(gmu->dev);
> +
> +		if (!ret) {
> +			ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
> +			if (!ret) {
> +				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);

This differs between gens:

        /* Turn on TCM (Tightly Coupled Memory) retention */
        if (adreno_is_a7xx(adreno_gpu))
                a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 1);
        else if (!adreno_is_a8xx(adreno_gpu))
                gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);


Konrad
