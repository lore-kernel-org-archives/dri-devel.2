Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3054B606A33F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IouD2w8d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b8+RDeKM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88704112899;
	Wed, 16 Dec 2026 13:04:28 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C345112887
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:04:10 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbECx3909878
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:04:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 i5MzWzzeIjHl6SPPnBpGFG6gtldLsiFnCq/GAlaeZxk=; b=IouD2w8dXf2e1Pjc
 8dm7DgjBiG2vXj1zEd6xxCkJIGc5mCDZBF/8RcmZdP3ltIQVkAmYcrXYgrOauA+w
 meRXiii8pjVGsHnDCIiZq/D/OfPeIcxfbq999Q+VTA3cFOe9fjDgy+E3HrZ7NEG4
 Y3QRrHgCkvWNnUn5G/DwY/oQgR/hHr/oIUJqAQw81/Po0YEPZroGdysy1S9hPqLh
 xbMhKTqrxxYeZQNRMQTfNcglnMvTO7+SZ5tghIZUB0NjjKyQEHm+qQtp3GW9j0tW
 Q53U7UHMQkZVPM0v4TX8hnUFC+aqOvOdeAnjtoiKKRDO9UkqloRD6aLpO8+2+Q/s
 PnBusg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2tkd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:04:09 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id
 71dfb90a1353d-5c9e0f047a6so118795e0c.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797426248; x=1798031048;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=i5MzWzzeIjHl6SPPnBpGFG6gtldLsiFnCq/GAlaeZxk=;
 b=b8+RDeKM1FcIhsIGKmgTal8WqOAw6VbhZLngAp5RAwHqJvHm2cFHiIJyaSver/oWQu
 /p5oLcu+8MYIyyIbCpDWLrWuQGZ0lh3m9Lyw2QHPL7+6WBBOuSosW5RalHScaU4E/9EV
 3SgeTqUHuqVNbf3jw3xKQMk8BYg8rK3BoQRl2f+X4Vvq6bgghqyqE02XSTcA1n4j+Mly
 o4/lxqTgsMrnW0Cu0ME0V4iRFNRWzw8WJUQzDlxuI1lsVJvHdgoC5ADQfDTXIwNHNhfx
 tUg6nmAgNo6TIarSZ8KqSObuebNX7PWJ/dJZyEqJqxQSadRjXNgZZ0FBHsr2YrW3antW
 J2yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426248; x=1798031048;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i5MzWzzeIjHl6SPPnBpGFG6gtldLsiFnCq/GAlaeZxk=;
 b=aeWKH04l4GwiOXh/z/KcxMzYEvM2mg85qwtjIRcDt/E8b/w4dPfMiXOMvKQtZe1Dyn
 KsgER3kQNXiF0DqkmdFMB1HMQuVra46onFIcEKzjuzEbUCMQqRewQleN7b1AWxgk90lF
 YqlWF1W+iE73Qtyn2X1BN+HucWlnJa/c51QUscjRO8IFoifzAKczcxStciJy6MrA89ML
 Y3rPG8MTT//+cTtahKP9eQ/mrs/2gdK4yWYiuqokiPV7RqVgNfnb3bPc30OUx98XKiGJ
 Af6siiq5byhNlxbkl9lCMGCrd5BBuspH2WnQOPybp/cRzBLTAQd4C1faV32XlU7ynf4P
 fETg==
X-Forwarded-Encrypted: i=1;
 AL+hErH9m/y012CPm4NICIfry/yBXkhEo5SnYq6z+6yCsAElntjmq7M8O1Ghrn7Ly59yZFUITwwSqXjSSdU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEHUu7M1IRmCeR2KQMRAiUi7rimaiVWM7a593URrPzbE5PSVByk
 gF+Pouh/yo1bVIoCrjirx99DcgTVc/qSgghnE9dGBsSEobaCBu9S0xezEREawvUVqgoIxVsefX2
 ZXEnb7cKYgrpEtfQNalDm1CBMIO6VOAtPUGIUAlr19H28Ue9SxHpSPJs4K0TMIAKBePWLtqc=
X-Gm-Gg: AZFdTZe+Q/lAuKgbkW+KhQvmol/pRkwuFDeJwI63ilj9jjcC+M24Ur55+7DzXg6fC0P
 40i93++xJZdZlg53fuFxjwqt94UqVIV+UXw0Oq0eOU0/adrDM5s3XAPCeYUQhuq44XUX7EX+dG1
 G2wldF3aCyWEECTIxrHO5fL7PrfkWsXOa9Qf5JHeikgjA4xzpFzRrF32W2QHQQIRQlw+QwebusR
 wMEV5OZ/EINCfD7DPifurgUiF7fQH162AB1pZIsxCJfvO2RPmlenyt9HNEOQ/SJVS7Gb494C0ly
 pK1SGBIf/2OT/7C6+/uIYtnPvbh5YE0YuKzXOjJAcXUrUzqW632evln/V7hEbS8DG2ltsoLN1/F
 jp8SgYDGPFuJFkLAmdEJlpwkhLTOJbidzlDtKRSZZKx0Xu+566H9ou1dzroNPsILAwHPZN6khs7
 qsDlXfPQ==
X-Received: by 2002:a05:6122:e003:10b0:5f1:b43c:5aab with SMTP id
 71dfb90a1353d-5f1b43c6061mr224618e0c.3.1797426248420; 
 Wed, 16 Dec 2026 05:04:08 -0800 (PST)
X-Received: by 2002:a05:6122:e003:10b0:5f1:b43c:5aab with SMTP id
 71dfb90a1353d-5f1b43c6061mr224542e0c.3.1797426247855; 
 Wed, 16 Dec 2026 05:04:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef5ec3sm77983366b.73.2026.12.16.05.04.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:04:06 -0800 (PST)
Message-ID: <bbd36df7-ea7b-4c1d-a6bf-1c5ee2c5f205@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:04:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/6] drm/msm/adreno: Program the SMMU aperture when the
 secure world can't
To: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Sumit Garg
 <sumit.garg@oss.qualcomm.com>, Rob Clark <robin.clark@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261118-adreno-scm-fallback-v1-0-e99cdbf3121d@oss.qualcomm.com>
 <20261118-adreno-scm-fallback-v1-4-e99cdbf3121d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-adreno-scm-fallback-v1-4-e99cdbf3121d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5Z_2XnQkTc2KVeXLw9fhVjsIt33HJqkB
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228c49 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=tbUVMzGWZ8bGTt1F5tgA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: 5Z_2XnQkTc2KVeXLw9fhVjsIt33HJqkB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX7abOOODeGn31
 Tb+lbWKwh0AShbmVCJ/zeUkwNPC3His3+3qQFxJMCh/GtnP0IAvk7YR4inblamiZqDacmxgMrX2
 x7LVV8C1islZ9pCS5qrySv+HxeyxsoQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXx/93EEeyqj1Y
 LRt5Z5cmyyWPJHkdUIFAT+mimD/isSnP4Ak5LyBZJkahjj8Hh8tiNp7LeR6l0T75ip1DnDoGjCE
 rcj6r/1ftaIJflZIJuTeSmNVq38OLorgm+b9HKn5hj4cXBfaF5YrvnHDlTSMrtWWwkrICZ5VcpF
 /QSu34aybwPiOc0PEvJPDK7B2Th/8c7cvOkik09jTtEXf6LAIYlIS+wuuLJbxpsTfhCEoThpbl+
 +xqYI/6e3sbr14wMOg8cwH++55jKkq0w7oBj4DFaQ5RllqBbzMDhF9wJJxP4RsMoV69myAcZFnu
 hzAx0wejIpmGhxgQ1/nUtqr8B8kN3B4xgdQf+6ikAlontLQscVJrAnm4/db3yxfXV9qt8UQrRQQ
 e0MPLFdJbRYXSqnJ2rQajRTzFkZN0zKz8KgE9YI9N4X6hyzDcRoqfZ+1yK2RPKMJiZ1NLyjXVvn
 d2KQLzVB+Mws7UPjAbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051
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

On 11/18/26 2:08 PM, Puranam V G Tejaswi wrote:
> The CP switches pagetables by writing the GPU SMMU context bank
> registers itself. It reaches them through the CX SMMU aperture, a
> register block in the GPU, which has to point at context bank 0. The
> secure world normally owns this block and programs it when
> adreno_hw_init() calls qcom_scm_set_gpu_smmu_aperture().
> 
> Some platforms have a secure world that does not implement this. Nothing
> programs the aperture on these platforms, so the CP cannot switch
> pagetables.
> 
> If the SCM call is not supported, program the aperture from
> adreno_hw_init() instead. Point the GC aperture at context bank 0 and,
> on GPUs with LPAC, the LPAC aperture at context bank 1, the same way
> the secure world does. Disable the other apertures. The SCM call is
> still used whenever it is supported.
> 
> The values depend on where context bank 0 sits in the GPU register
> space, which differs between GPUs, so they come from a register list in
> the GPU catalog. The aperture region comes from DT. If DT describes the
> region but it cannot be mapped, fail probe. Add the lists for A702,
> whose entry Shikra's GPU also uses, and for A753.
> 
> Signed-off-by: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>
> ---

Rob, Sumit - how does this fit in with the secure mode work?

Konrad

>  drivers/gpu/drm/msm/adreno/a6xx_catalog.c |  9 ++++++++
>  drivers/gpu/drm/msm/adreno/a7xx_catalog.c | 10 +++++++++
>  drivers/gpu/drm/msm/adreno/adreno_gpu.c   | 37 +++++++++++++++++++++++++++++++
>  drivers/gpu/drm/msm/adreno/adreno_gpu.h   | 21 ++++++++++++++++++
>  4 files changed, 77 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> index 4ef2bd6e7ad2..fe1902b8de16 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> @@ -736,6 +736,14 @@ static const struct adreno_reglist a702_hwcg[] = {
>  	{}
>  };
>  
> +/* GPU aperture: GC to CB0, other apertures disabled */
> +static const struct adreno_reglist a702_aperture_reglist_regs[] = {
> +	{ 0x00, 0x000a8000 }, /* GC: CB0 */
> +	{ 0x08, 0x00000000 }, /* CTRL: GC only */
> +};
> +
> +DECLARE_ADRENO_REGPAIR_LIST(a702_aperture_reglist);
> +
>  static const struct adreno_info a6xx_gpus[] = {
>  	{
>  		.chip_ids = ADRENO_CHIP_IDS(0x06010000),
> @@ -1198,6 +1206,7 @@ static const struct adreno_info a6xx_gpus[] = {
>  		.quirks = ADRENO_QUIRK_HAS_HW_APRIV,
>  		.funcs = &a6xx_gmuwrapper_funcs,
>  		.zapfw = "a702_zap.mbn",
> +		.aperture_reglist = &a702_aperture_reglist,
>  		.a6xx = &(const struct a6xx_info) {
>  			.hwcg = a702_hwcg,
>  			.protect = &a650_protect,
> diff --git a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> index 9465ffa3dd12..43d681aa3c2e 100644
> --- a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> @@ -279,6 +279,15 @@ static const struct adreno_reglist_pipe a7xx_dyn_pwrup_reglist_regs[] = {
>  
>  DECLARE_ADRENO_REGLIST_PIPE_LIST(a7xx_dyn_pwrup_reglist);
>  
> +/* GPU aperture: GC to CB0, LPAC to CB1, other apertures disabled */
> +static const struct adreno_reglist a753_aperture_reglist_regs[] = {
> +	{ 0x00, 0x000c0000 }, /* GC: CB0 */
> +	{ 0x04, 0x000c1000 }, /* LPAC: CB1 */
> +	{ 0x08, 0x00000002 }, /* CTRL: GC and LPAC */
> +};
> +
> +DECLARE_ADRENO_REGPAIR_LIST(a753_aperture_reglist);
> +
>  static const struct adreno_info a7xx_gpus[] = {
>  	{
>  		.chip_ids = ADRENO_CHIP_IDS(0x07030001),
> @@ -465,6 +474,7 @@ static const struct adreno_info a7xx_gpus[] = {
>  			  ADRENO_QUIRK_PREEMPTION |
>  			  ADRENO_QUIRK_IFPC,
>  		.funcs = &a7xx_gpu_funcs,
> +		.aperture_reglist = &a753_aperture_reglist,
>  		.a6xx = &(const struct a6xx_info) {
>  			.protect = &a730_protect,
>  			.pwrup_reglist = &a7xx_pwrup_reglist,
> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> index 54f337475231..c3c84629c5f4 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> @@ -675,6 +675,13 @@ int adreno_hw_init(struct msm_gpu *gpu)
>  		ret = qcom_scm_set_gpu_smmu_aperture(0);
>  		if (ret)
>  			DRM_DEV_ERROR(gpu->dev->dev, "unable to set SMMU aperture: %d\n", ret);
> +	} else if (adreno_gpu->aperture) {
> +		const struct adreno_regpair_list *list =
> +			adreno_gpu->info->aperture_reglist;
> +
> +		for (int i = 0; i < list->count; i++)
> +			writel(list->regs[i].value,
> +			       adreno_gpu->aperture + list->regs[i].offset);
>  	}
>  
>  	for (int i = 0; i < gpu->nr_rings; i++) {
> @@ -1193,6 +1200,32 @@ int adreno_read_speedbin(struct device *dev, u32 *speedbin)
>  	return nvmem_cell_read_variable_le_u32(dev, "speed_bin", speedbin);
>  }
>  
> +/*
> + * Map the GPU aperture, so that adreno_hw_init() can program it when
> + * the secure world does not.
> + */
> +static int adreno_gpu_aperture_init(struct platform_device *pdev,
> +				    struct adreno_gpu *adreno_gpu)
> +{
> +	struct resource *res;
> +	void __iomem *base;
> +
> +	if (!adreno_gpu->info->aperture_reglist)
> +		return 0;
> +
> +	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "aperture");
> +	if (!res)
> +		return 0;
> +
> +	base = devm_ioremap_resource(&pdev->dev, res);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	adreno_gpu->aperture = base;
> +
> +	return 0;
> +}
> +
>  int adreno_gpu_init(struct drm_device *drm, struct platform_device *pdev,
>  		struct adreno_gpu *adreno_gpu,
>  		const struct adreno_gpu_funcs *funcs, int nr_rings)
> @@ -1238,6 +1271,10 @@ int adreno_gpu_init(struct drm_device *drm, struct platform_device *pdev,
>  
>  	adreno_gpu_config.ioname = "kgsl_3d0_reg_memory";
>  
> +	ret = adreno_gpu_aperture_init(pdev, adreno_gpu);
> +	if (ret)
> +		return ret;
> +
>  	adreno_gpu_config.nr_rings = nr_rings;
>  
>  	ret = adreno_get_pwrlevels(dev, gpu);
> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> index 2911d440ab17..021802c6830c 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> @@ -88,6 +88,19 @@ struct adreno_reglist {
>  	u32 value;
>  };
>  
> +struct adreno_regpair_list {
> +	/** @regs: List of register offset and value pairs **/
> +	const struct adreno_reglist *regs;
> +	/** @count: Number of registers in the list **/
> +	u32 count;
> +};
> +
> +#define DECLARE_ADRENO_REGPAIR_LIST(name)	\
> +static const struct adreno_regpair_list name = {		\
> +	.regs = name ## _regs,				\
> +	.count = ARRAY_SIZE(name ## _regs),		\
> +}
> +
>  /* Reglist with pipe information */
>  struct adreno_reglist_pipe {
>  	u32 offset;
> @@ -129,6 +142,11 @@ struct adreno_info {
>  	 */
>  	struct adreno_speedbin *speedbins;
>  	u64 preempt_record_size;
> +	/**
> +	 * @aperture_reglist: Optional GPU aperture register values. Used if
> +	 * the secure world does not program the aperture.
> +	 */
> +	const struct adreno_regpair_list *aperture_reglist;
>  };
>  
>  #define ADRENO_CHIP_IDS(tbl...) (uint32_t[]) { tbl, 0 }
> @@ -250,6 +268,9 @@ struct adreno_gpu {
>  
>  	bool has_ray_tracing;
>  
> +	/* GPU aperture, if the driver may need to program it */
> +	void __iomem *aperture;
> +
>  	u64 uche_trap_base;
>  };
>  #define to_adreno_gpu(x) container_of(x, struct adreno_gpu, base)
> 
