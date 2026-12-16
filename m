Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A90606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcyLgUWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXqJYt92
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1F5D1125CA;
	Wed, 16 Dec 2026 11:39:52 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AACC1125CA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:39:41 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbGPU3506574
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:39:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=; b=ZcyLgUWw9wmHQvNb
 AXMQp+1A5kk9mNsvzNqR9bdayGwixBn5IerRYnENtkxjVNBdVdoa+xrrWFB7alvN
 G9H8aeue/LqXiapJGwHcm6Q9nY+kiknFd2TZysQokWHnZzIcDa/tohuXuuKCQxxS
 sLDb0ijIyKjWGLOD+fHf2zTGkHUPyiWcVef+tq/NqLwTnJJburhgvCUu/gLs+hCP
 t5dYtTftsnkPhLfcfFmJ/0U1njVVYtkqrDHtRTOgd/Q0H2V8JEpd7wg3Mc7e7sGU
 GotQtenDOs2JQXRpOaL/eO26sBxsb+PE3AylQuSvzd8m/gqMDMvQesoLPD2cZBbb
 3wq8Sw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tr8g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:39:40 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55eafd730b4so3448231cf.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797421180; x=1798025980;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=;
 b=JXqJYt92KojOtmY0Vyw9B2X3vm0nvR2MTJh025sax3JGC6EuVRFeBm8rpK+nkZb4zR
 2/rD5SPPEA2pInvSwvCvaYTGHEV2yG79sI50ohnA2oKEq9T8Wgu8SiEL9p2J5ePlG7JB
 LtR0T1bUyNwYB1LXu0ReJXPnRE1/6qb9ipsa+lM0TTLTRrIRooRP2w2jqYMmgNhwSCen
 3Pi1XR3tnHiLR0b0nvmgzV+kYmR0ojKOGCRSA15v00sB4j8RcPTj2pz9JsJRlYKxD/lu
 vO9qtayl9VvBCGr9b/M1tEhmucIy6MpvGEHIFKbxMd5ykZ1bBaLJF42Rg/EaeZ4+gIA5
 qb9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797421180; x=1798025980;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=;
 b=pceYxr98xoD4n4c7dgFEJbkBZwM6nlcqIA3q8jsxiWNa49bN1f90uGIrQ09Iys9rxR
 TGmtBDREgiMkuE2xHVqXsJ/KyJkZT0zIKgWlulJp/JFZF8Z9Zx1nuAL/DwsaYXhybQgG
 Hn+rdA7iE9Vc8VkpWB1QOMBBq7aPgRVQstztzpnGowb+TChRw8ctB/qTrpRc7USDSWAv
 Dbgs4RG1MdP7YHE2xfIlzB4XEIlqNrrUA6NN+H9sqkVBpoPAXevlOnVR2WTi/YJ9aMcU
 JpyKssxgjkaQyX2+PDjDHjLNxPHQU8TZcOpcg3qCUrrw4UMG6GI+TSI4qOCIrcioeOr9
 bDlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHUDJEG0+UUibs3IuMIpP+qGKuHsfKG9ra0+1nU3pIKP4S30SgY5znoViM+M8Vb4vhlHQFMiOnB+R4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH5NMiwQJibun2qrQax+FZL7ycenhGb7wEYhhXQSblRatz5/Sh4
 flC/XO3tj8wfZxNlVXBTwLuhes7lb4OkIwPKytDVzyhMEDH/r68Zf3TtxBgTua68XLHFe9xtlyh
 615f9OAMZXqp3p2RmNqdUdmxvlC3POke27BYFbhiR/vnlzIB7DmZfMdAISPFFHyAn1N7YW6M=
X-Gm-Gg: AZFdTZfrUi+GZzHrRn2vxn9IBQjN3h8AuYVRaPJ5RzU7AYVML8CMb4DZjS9ifReYpQk
 eEjj6mHX7eEiHkhcVnoFqYC20xTRb9kg/mhI6lWcc8pFDRl/W8C7leeXU2gGIF+h+tH76/2zXX1
 iLzuMdSgohmFwBX9+bEJtpFalj+cvHlDORqfNntQuSeK6tD7rFEMNlLcWNPkdQmfYVlZPsKkhXN
 orEOQQ/Of91bNgTqVE7cCt7YEFsdGnUMyyXY7KWOLXyZOCGaKMtHazdMEdu3vF3+X26d06WKB62
 vHc28SL5S5tqkMRYHOyctNhtUZQEgM1OziyS0zKHw3HgzixOlNFXtmVLTvWh1pw6W74jkG9GlY+
 G9lwG/qgQ4v9qO/x++tX87OZRdvoAALqrhS7643dV9QuimkO0gGoqXItP2hnSU7eHKC70RFNwoB
 7n9F2QmQ==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id
 d75a77b69052e-5603dd99193mr58839471cf.3.1797421179864; 
 Wed, 16 Dec 2026 03:39:39 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id
 d75a77b69052e-5603dd99193mr58839251cf.3.1797421179470; 
 Wed, 16 Dec 2026 03:39:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1bd9sm71346766b.42.2026.12.16.03.39.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 03:39:38 -0800 (PST)
Message-ID: <2002607b-036e-451b-a53f-8579dad55e30@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:39:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] backlight: qcom-wled: apply CABC config when strings
 match bootloader
To: devopenm@proton.me, Lee Jones <lee@kernel.org>,
 Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org
References: <20261214-b4-wled4-cabc-fix-v1-1-5ba88a2fd006@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-wled4-cabc-fix-v1-1-5ba88a2fd006@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX+1bLzK0fkjsx
 Hm3hTXOWUQGubS6gzmaOqRNoACXh1S8S/g++zQhkDhvJv7F3Jap5fnO/RsLCajUgGZVp34Vov1Y
 bb9SJeccpAQNyr0GeJDtEEIKdXhlZ3MFe9XgVeAUB9BeEHqa/tfx6HXIqKllDgOztcdYgTCmXSS
 eohsZqXFXfG4ceMVmNz9Heh4RzA0wIChB4lWfoCzUuJDHYUXsqOGdpQwwUshdwwyYqr1CuzoR/l
 mBaq/U/V2QIRPrCnIkrZ6WPUrzcodhh8cgkKXZVdlUlXFDHtuoE+rMwf7zIaigZOFylSc160Gwo
 z+JjfHCwwmehYCm9yD0azJJATQHrUFZ4/wy1DA1QxogCF6Ptmr3z4h5/mgufa5qVQxtzqBiQo4y
 spPKZURiEbMItH3c5D8aEE52bSqv0ytIBoGnJ6brnSZ8A8jWXn3V1jIL7Z6nyovo67qY/6C+HMU
 UO0ldim7WTY6o3vEjNw==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22787c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=RxfGKH2TrToiC8y-SawA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXwhMzx4eNPRdP
 CezdYMjwt3ybG47vgetwykEBBpUfZkmN4ZzNzm7mSGFHIfdAYdrcnu3hwMLX8Pv6dzh6PwB2xgI
 fWLwIDKHy4vp7X+vdjQqoAU/8rPLK0o=
X-Proofpoint-ORIG-GUID: CWXDdG1YDywzLYUjR585kwT8nZRJET7M
X-Proofpoint-GUID: CWXDdG1YDywzLYUjR585kwT8nZRJET7M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046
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

On 12/14/26 6:18 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> In wled4_setup(), when sink_cfg == sink_en (because the bootloader
> already enabled the same LED strings), the function returns early after
> wled_auto_detection_at_init() without calling wled4_cabc_config() or
> toggling the sync bit.
> 
> Call wled4_cabc_config(wled, wled->cfg.cabc) and
> wled->wled_sync_toggle(wled) before the early return so DT CABC
> configuration takes effect even when the bootloader pre-configured the
> same strings.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  drivers/video/backlight/qcom-wled.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
> index a95eb6736..e41102d56 100644
> --- a/drivers/video/backlight/qcom-wled.c
> +++ b/drivers/video/backlight/qcom-wled.c
> @@ -1063,6 +1063,14 @@ static int wled4_setup(struct wled *wled)
>  	}
>  
>  	if (sink_cfg == sink_en) {
> +		rc = wled4_cabc_config(wled, wled->cfg.cabc);
> +		if (rc < 0)
> +			return rc;

Is that OK to take place with WLED enabled? Other existing paths
only do it with REG_MOD_EN=0

I'm not sure who to ask.. perhaps +Kamal does?

Konrad
