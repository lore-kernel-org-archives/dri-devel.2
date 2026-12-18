Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3514B606A684
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ys4Ip79a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epOjsH2D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85E94113573;
	Fri, 18 Dec 2026 10:23:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB8E7113573
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:23:08 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7QfNB3768003
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:23:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=e5d3UYAYQRmFEZlywJ1VswrC
 t9Cy4Ru/VwvO7NTcpFg=; b=Ys4Ip79a3RY1uIhHlni9X7cbkXFQMfOK98AD5Cdu
 hvTFwIRKCg+15G7/eHdAiGEIwffpSPWgYdOKzZU1YEulDUgoyR/9hl5bPni0Grnj
 kveyAE6XVJHYaIUS+nYU+PvcnYTZRD6x1GHrlakdJtnmWyv0WtKuQ84dlK2xrQmY
 N5JUUPZJpcL/reuFKNaTrwKTCaqlWLfq/Yn3JXPvtiX4w7CLD8f46gCCnLAvDpB0
 p4kC2IPjWaU7X1/w/ixbu0ax3/zgaT6sOHOyuI8nfh12y3RgBOwDigzyDpbEP/5S
 HTHJuOyAypBU4o4eASWA9bppa4L/ScfvndX0LKh9fhaGKg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v8vk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:23:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9495c71055bso413331585a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797589387; x=1798194187;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=e5d3UYAYQRmFEZlywJ1VswrCt9Cy4Ru/VwvO7NTcpFg=;
 b=epOjsH2DtN76+WOEfxpl5dHlbqkVoi7QhLGRJiKAR+HAOXs6v7Bzz+C9Nh6SENTcKR
 Xp+bOC59acCPXq/sL2YhgnRmq30V7Nl2IXnD1ubuL+kByEAAMLah2AHkPxrclyigaDCR
 dFNuM6yxfLjlnsV3xYnE71+fploNaLP0w0kjvfqf3QM8D4g94LVjEESHYSEV7p8WjqQJ
 550evkkbUih6ta3NEdePcXHgBlRkVY1Rt0GmbOyGLIwaEZxuksQ5B97BqPL3jTQggGRx
 ZFuBfTeGmemqGnPCXzOBTNxSaIK9uOD0/Xo92/AJSEsmFeho+uy0rPweir00o8YYN9Rb
 sRmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797589387; x=1798194187;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e5d3UYAYQRmFEZlywJ1VswrCt9Cy4Ru/VwvO7NTcpFg=;
 b=z8xtZjU9CG5V3yIze5cdPIAaJsD0K5sZl++fM7IkXZ67xwUq3EMBh9IivvLzp33Wwk
 6vitisCtv1B5338FTb0UZw6v+x6zaws3bF1MuVOZN8Ur0hbeJyCGn7Uy2nHkG9A5KZwy
 ghI8Oqs+/vuxOURik7+zGEWgbZmfqRvCQqVFIzI5SE9MoX2bjuKdOR8amp/7TaeZTI0Q
 wGDGl5vZXeuWarD6/5h+CAyTlftO+aeI7jDxnO1SfHiFW7osT3BfmQGXLhO27w3znxBp
 IRI12jI1gBm8G1uogZcVYb7fwEOMluzwzQHIPPCR1xy3VcnGW/Z28HiKP69j2Ks/phJ9
 jA1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGY418JegwKgamXikhWM8EY+QODO9/Jddi+QHQIua57rvIsj4YQ/n08yGRtG1uRDYwKdLycOmAuHo4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG5uDWLBHSL95YBfq8X5d6yDIOuR3a2g8z/O2IvKHaw6/6qxXeF
 PWm9fkKJUKn6YzrzTaAFQd76P21JYblUlj5qNJWE0lTBo4rTw7SI+AYLhu10rbhW8Wg66LPivAU
 kb1fFkyOrDtMzWecg6ICvgeCDsD9akLcIv7fVT3OgUPbm4zloWLC2Jlyv5ERgO6EaWokO2w4=
X-Gm-Gg: AZFdTZdndxd0qo8W3Q3PDJs8PBNTAFcojHfduarw80zk3xF2EdjKwDSnftpU8yUOJac
 Ar0nil4Ef6RpAFyxUPD4YBmYmF9mAdod0y5GjrVUkfb3wnmtEJ+2oV7hQpoO2uMuntIXNN3Jcys
 vZvGIr/ss9NsXlUhssTlX8ILdK9ucCuXBT1ssGV3E8wYSLBvLpLKrD31mXJsiwm/wta3qiKYQj5
 bRzbq6TTv1bSxs2jWNXrYBBOxY+ij9RlgUhW1OXFnXgnVUmGGT1yqpvHc7sTtgH5UGqi5JA823M
 GjhqoeS3mih3+h8xbDGPCU2WdAyxNiAo4mSRizapJwX30sgkx9o5EZeKcBl0R8dGv1WlA+pWGWh
 mYz5f6b8ac3n/9ph8tKEz9+y4A1TXJVscsJi95OGvEvem67Z3+9fnraFmDKTvjqrnZcTTcwE7Gi
 PXKvvUbEOh3MX0KO73GiLiSSq/0AbNQBQo2V8zIftH9afYuEUWZkEnhmTUu6BzmKuC46RYOxj9
X-Received: by 2002:a05:620a:4447:b0:949:569a:a3fa with SMTP id
 af79cd13be357-94f11b00712mr880056685a.25.1797589387046; 
 Fri, 18 Dec 2026 02:23:07 -0800 (PST)
X-Received: by 2002:a05:620a:4447:b0:949:569a:a3fa with SMTP id
 af79cd13be357-94f11b00712mr880053185a.25.1797589386618; 
 Fri, 18 Dec 2026 02:23:06 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027240dsm2378034e87.9.2026.12.18.02.23.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:23:05 -0800 (PST)
Date: Fri, 18 Dec 2026 12:23:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com
Subject: Re: [PATCH v2 2/2] drm/panel: ili7807s: Add WLED supply
Message-ID: <sugcn6bus5zy2jpmxzq6ozdj2fjkorwqnwbhcutrdrg6d3orwl@guzdrnbi7s54>
References: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
 <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: AQmn9DHCc8z7FVGr7pmo544_UfDopgPe
X-Proofpoint-GUID: AQmn9DHCc8z7FVGr7pmo544_UfDopgPe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXzxpRTKys/wdW
 /qlmE6ZxpvoeVeWhEbd4rtvW9yzMISXOQHKvBmnvWEoBrZpv1IsXLm59i7WIny7pDazkj4R1VNP
 qCof37n1VjOP3PZ48kwdsXumqWCy93QxMvwHFqCDpU+M5rBC+9gvSMiWQjwKv3572SxEee7uBmY
 JAw+0rmTKjeFDJPzjrTwIszQueon3xM2uqftvWwpUncxsx9yJmH7Je0QJ0cl6F6QVqzgvDufeTN
 FMKmrX8STfuojgrhrzWErKvAMEkaH96Ak/ZFM8V+P6/+46D+X2iv4yL2wX81tQh3DNOZpg22fWu
 wm+dqmng9UlGoHopzMGvYaeoETYCLtsbOuDfFvVneqFwxsYY5HtPnKoQB2s+oIM2BRUJV/abcYG
 oyRBd1OuxW3wrWl7uP1Yj6TDI6KD5OetxFTvGRnCIudgJqTZjyCBYVrfpmktE+abVk1pUijp+fx
 4nWRSTksyT0CQ3UHxeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX/Z8euECeaLOB
 AkaSaD7GB+dQlerK2XcEEjcWubyf37s33fJ+EZr/uM6Uvbf1Y6sU9O3iR8bEqlr5HAqPW4Z1o2x
 eTgJetQ0+85j/EvJqGMXFYyG84sgIkk=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b25098c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=1UDKoyG02TZBCFM8hMMA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 12:59:30PM +0530, Arpit Saini wrote:
> On some boards the panel's backlight LEDs are driven by a separate
> WLED driver IC whose enable input has to be asserted before the
> backlight turns on.
> 
> Add the WLED supply to the panel's bulk regulator list so it is
> enabled and disabled along with the other panel supplies. Brightness
> stays under MIPI DCS control.

As Sashiko commented, should WLED be on all the time or should it be on
only when the backlight is on?

> 
> Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/panel/panel-ilitek-ili7807s.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> index 12b491b0bca4..eba74f2677ed 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> @@ -38,6 +38,7 @@ static const struct regulator_bulk_data ili7807s_supplies[] = {
>  	{ .supply = "vddi" },
>  	{ .supply = "avdd" },
>  	{ .supply = "avee" },
> +	{ .supply = "wled" },
>  };
>  
>  static inline struct ili7807s *to_ili7807s(struct drm_panel *panel)
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
