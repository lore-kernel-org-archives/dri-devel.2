Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51BE606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ln/9jRSx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9bl0Oeb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3240810FE3A;
	Tue, 15 Dec 2026 12:06:13 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 964BE10FE2B
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:06:01 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFBkPXS1749005
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:06:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=; b=Ln/9jRSx8Z/bVfMK
 56q9XjgbuuGxVc6l9ZOmT/vP9/N8RykkZeSTzRYZ0FW5KTzX5D1FPREs6ZVDhtCg
 ei9Jr4tZFQWDhPXEgFvvduvj50MlPx6z8ecdkYrZMG0sfv4mEcmLhK3i3MNjAoHt
 7ZctB5KJI/o67ENrPwkAfeoy+9ATPwsR3teGQyB4q+WyQT43HrMipSk3d6Gu71ob
 Z3/ENRfUscljFz6SVM9A/5PgxWJb0jTxtdH4C1YHqxFwnjivrJbu+a0FWpArRxfG
 Nim9+/Z2ChIeAVbDvVLfgxymnKFuEr6cUiTywR+7fSdy0wCc/n06BOdJYWWftXcJ
 qIrMwg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1f01-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:06:00 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5f17b5dea10so19094e0c.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 04:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797336360; x=1797941160;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=;
 b=j9bl0OebAI7P1hmYv236thCwIlBGyhKkDyl/gafOqdtgV7OCRKH1+PwtGv4H4shQfq
 5O7iYFvtIWBUXLAnzaAKUWdkCcHM1CiunC+zTny/JXx1wxi4aMQCxlst8dOwQMC6O8mk
 xNPXXxs7JyKmYDaWTpt0xMLatv0kTj+rHQwtLbopVgj6gEoDyy7madY64RHD5mT8VlIa
 LZtRB7nCGzGVRCoYvF4d8Rd2rYW0YrIPiDufu60j4vbsmO+8LZdgTb2bZ0xP8Bnkvitl
 8fB+eDg7E+J0lSdoB3AeujFOzxo7v8AorKKdrbKGzddOSi1PcuLgUq7+z0ktI8hRLt8P
 u8tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797336360; x=1797941160;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=;
 b=1D4Gr7maJUCJNMzdY6bj1J1mEBl/B6hKaOq4cnyoRGJxLcJd+Dp8ZYdxnq5oPNQwee
 7gaWWQ1eQs8OEfIgcgKSxMh8tc4CjjGkYa+YCcuJiCSeNaDPA7whqEWuOnAfVUaqzEfw
 59rjTPpjNV7aHRBiOWPS9VAismemb//0grAca6T3LSRXL6zy6llhAR1SfsAzYIrYaFHE
 3O3uu4dfcIMebZG9K9/aaT4tYVYuMofFPyRY+7nmxEwzFn638PWnz8Kjnnv1L7IX6dFR
 iJxrBEIj9oegpCboMjIlRtkNZmADZikGyHdl3mz20ThIindn69bWhdww1VSsDN6TtdgM
 xmqg==
X-Forwarded-Encrypted: i=1;
 AL+hErE3I35Yg9UrTU2Olyy9yOWshU3u2AoLb0j/QMv3+a6rXBjYkbLESH/pbJRExs9i5T01BCHNV8Ds4Ys=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGBu0sivDUpEI7f4hvw/hrnp7/1roNdIU9H4wETjJ3n8p6t8L4U
 XkeGWBGvjgrN7aIybM8SRQQDPV8ZR+0bgvGeicG3a2txYoWqOg5LwY3E8iqTwBPmhvh6DJZJyFz
 p3CmGtcVDbSa3wXiVJkN7hoUg1Scn+2i9qKE/siIHEuGemiwHmDW+ulvnyMUZxI9z4xr97iA=
X-Gm-Gg: AZFdTZd9FMEWZNjWNlCSoHthFEsZHKCasIrN/3Wrr0YzLS8jmqHNDlkAxyeow3bcNlk
 k6w08fTYwEM0kwpJ2HtGonLPQcsoq4puKNQsYWgbWZkSiWWDDNZON2hme7nnFJO7N2EUhZLWyHA
 9zGMfc/k3YzZfSNG8hipkkJPQGlHPanwnTIVOqp4fLizbyV0kxyGw62AuDgOK8CdldSQXn2LKri
 f/AA2Me37j6mMSYOH1ojesZprEeVrtSPuVDEJloQOJ9ORjt8898Z/w/psjYQ4+Nl7EB+mtsu2O0
 jAfjaRrMnpaU9Y/7QTvDE5BUZPcDy4hFwozxL0MA1DnJr5TnhLjND1WLMSwieAQxp4cG6y0Dxwt
 VwawI1ZCgGgPoCuRAHJNhv91py5a/XGV2kNIsJNWncKn+8izi0glQ7TP8XkJp1V31PIsd+ok=
X-Received: by 2002:a05:6122:4a52:10b0:5c9:91ba:5d7a with SMTP id
 71dfb90a1353d-5f1a16bf2ebmr547269e0c.1.1797336359903; 
 Tue, 15 Dec 2026 04:05:59 -0800 (PST)
X-Received: by 2002:a05:6122:4a52:10b0:5c9:91ba:5d7a with SMTP id
 71dfb90a1353d-5f1a16bf2ebmr547246e0c.1.1797336359508; 
 Tue, 15 Dec 2026 04:05:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56577f85d0sm51471166b.25.2026.12.15.04.05.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 04:05:58 -0800 (PST)
Message-ID: <7c6305d0-9018-43d4-a290-e81ca944352b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:05:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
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
 <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXzT+dra9cdN9b
 0rRvCUZIkQgQDESsackwUrYLuw1Ip1aDdX7LLh9oSWPeTXGuhSEFCN2hBvL5i+LloUArW0LEWE0
 tvAmXK1BZI4l5jHc3oU9sEw9Hl2aBlA=
X-Proofpoint-GUID: 0DdtNh101d7NRrXcEsr7w-EEx1A_Z2i-
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b212d28 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=OF2pVuE9MXJa06HEay4A:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX4bGc44SHBzqb
 lCWLWabm2FB1Sa8aRShsyswOsRPCCwok0dMJvSDj4MysCdxoTxCOmI6ikLuckM9RvBhFlxcsso+
 X/8pNOqhsgo1+uNA6BdSl12i1rzq3xq07HjT60Y0wBQUt5ZJhJXggUNCr4SI2wCI9IX/RDyBmtq
 iM2PCf6eer2Id4w7UDKPqlhxt28vW+GR4Rw2iFK4Q/aNsSONBkR3EyNtDcKwhdEbnWAIrsoatAD
 lhJI2ZT2tZhAym3gnnwNgpAWhW5L1C4OR3VpxQ5xloeFmtoTrt/zzsEvKTNKDmq0qITOd7t18HR
 yjK/YP9jhGDA7LuULMl4EwN4kHvjE1sHGhOYs1ModJkNCn70jtQkntQjcQUOej0ocX7peo+jIV2
 67Fre4qIx+v75BmAEIYkdFGfPBuZ/+cHgNoboI2g2bNrOv2sQ4atKWsU9/mLte7ukW5y3PQHgb+
 0dJO+JQmKoEqS0rIGDA==
X-Proofpoint-ORIG-GUID: 0DdtNh101d7NRrXcEsr7w-EEx1A_Z2i-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047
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
> Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
> eDP probe()") the eDP AUX bus is populated at probe time with
> devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
> depopulates it. This frees the panel while dp->next_bridge keeps
> pointing at it, and the first connector probe after a rebind crashes:
> 
>   Unable to handle kernel paging request at virtual address
>   0000000800000000
>   Workqueue: events output_poll_execute
>    panel_edp_get_modes+0x1b8/0x480 [panel_edp]
> 
> Drop the depopulate and leave it to the devm action registered at probe
> time.
> 
> Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index 3493cffb989a..bcbcb1aa013f 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
>  	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
>  	struct msm_drm_private *priv = msm_drm_get_priv(master);
>  
> -	of_dp_aux_depopulate_bus(dp->aux);

Sashiko has major concerns:

https://sashiko.dev/#/patchset/20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com

Konrad
