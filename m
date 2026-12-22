Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC34B606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RCrqqe/f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5807F10FB2D;
	Tue, 22 Dec 2026 14:53:46 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 125D210FB2D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:53:35 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMELS6Y3955857
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=tuvlMJs6APm6eJWNh6dqYduw
 HHku7MR9K63QZGqdbnA=; b=T50sZ8qK3ICdv2NttM3vSp4CpNFvvJszV8lEI6e5
 DitHt1F1bDN38LC/+iNDufkMaoWA6PpRDbLEP1QxGrvDMkyapQdHXfdCJLpQf2Sy
 c/AxwFhZNoeG0Qlly0o9/nlFkkGUWCZXIv4b6xJVbdO2yQ5+ccOr2SA2y5JQvg7D
 rgEVWIhYncyPCfjyoM7gAn6OusgEf1FFvg1uy/1osdAxHfBHgQkNS5AkFpB4ceOD
 gMZxwNbI7Abqaj88pyLKxIvk0+l6zWrZdKkRo4T9NrcIBW0waw5+c9eeLghBhYje
 KX0nSbE+cRiuFxsEurgJ2GwznyZ9QkxS/FdVhxE5dd0lBg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugb687-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:53:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94d50bd21f9so158323985a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797951213; x=1798556013;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
 b=RCrqqe/fa12SpPWlABcWxL0cljD0YEWPEjZMHZ6VP62uBvAgdZlVDEFzi2PXDVO+Lo
 RsmSqmj7tSVpeOq8GdWaA1BGEhYbp3QHKBRH+oRkepXhzZ4nFUcVMOgH57+wbK6+sxFF
 IpxO+lxz2K2N9eCDI4PxZtwV4cU/BQyoV8Fo57Iy1VJjsb1tmSQ30SwOWfjvV8CX/vhd
 /DYIPeENjJvv6bWuGXdPUxAahCubX0iTnfMzuHIgXQ/MGguE0h8KbIAY4jJJOmw3ic2m
 HdQlR1CBbYkH1rZpFC19tgiMUByTrxYvXHtaB7CxKEafj3fHahzs93NI35g9Wm0DBwLQ
 6/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951213; x=1798556013;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
 b=Omx8thHQlmoiQFmHRx1jon2lx/mTmAWRHzKy6bJDIWYIaC8cB2BYhDAGgUBVLiW4r7
 TTSRUqFiw0afOq8sFlYU0Xeg/KCJoii2oDrAx7smFTeSYQl9nO+NuQfd/tY/0urcaI5x
 1FOu4GIOEEcjheROyekg+X4/GuhcdKGKZgE2Jl1S9/GmoTRVcaZQFRUGDc49sZAl30/D
 qNaVEZymFYXHJF5uaZMyaQfJ4xETAe02Xqydn7tqlLlro5usFAv6vSxGWSW0rJdfi6uD
 eh7xs5ksjBNo0ys2ajJLjqQU69aQ4BLPleQTXCmwehSqiMQvYWwtoUApSdnvjcDIDVvp
 b4Aw==
X-Forwarded-Encrypted: i=1;
 AL+hErE+JPcEHXaKtj11xC7a5Gar6okT7RGfr5aqRep9GhjiSeT5QGqK36La0HK1gTL82wolwKMo6WqNidA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFn9QUfrQ2SgS8fC8Hj4UtezrzGf61R6w5yl7nNAUWEgGz5btGj
 EX1U59ElMm3qyxorXrH1qvcwKdo3a9BwgDTnqVkKROMuakCFGoSajt+CGBDz8189psd9u0Twh9a
 Kk/GvutIsItNjDnSgKDWUNxpH4BrUD1WgimKBuVZjVM+zEjcKB9BT0E8jSdZyBUl6P1UgepM=
X-Gm-Gg: AZFdTZeto1GQhQHR4ZLbJJ7WnSDJb2uKL1WRzJcpkrlKJPIC3DXVRKXW37HJ/GayzE9
 hcnPB/Xv582oOltZR6K4HsKvQPUHwuevjs4PcSLGjA9obv7pX0vPd8+OWalDKTW3ah7q3ktpH7v
 mQZ5oib5HyqSOlEmX6/U9IUUNs4dDFRzpCibvhOOZ/8mxujpWGFOBveewkt94iPBlMhKljWBOca
 gqjqJXrZVtRitRp9+2ftvNOjoLHXmQhrBwI78tqzNQgNXj9pAOBG3r0Tn/TC5EoXkyaPOQrIuoG
 4b6yHuc3PTX6/hayllcuXcoohfAdZJGH5XZ/4TmycJ3RZihqGN85WckXxcIGeUg5wOcowOQ0G7e
 3pmS3f5wAcHj8F2aSnPA5+5pUpYeOuWSTS23Ij1z1jtjPLs/qb6Esyc2GXpFGtpfbiNxOaTe+ZC
 7KRIuSrlJyFlNuQ5qUv7cpmX4k5HoyrS9MDSj1j2gcCyKR8CPho+rOssJ25StLzhJ6VuOzw4Zh
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id
 af79cd13be357-9562926436amr356088985a.1.1797951213553; 
 Tue, 22 Dec 2026 06:53:33 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id
 af79cd13be357-9562926436amr356084885a.1.1797951213087; 
 Tue, 22 Dec 2026 06:53:33 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b27baf0sm26247811fa.16.2026.12.22.06.53.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:53:31 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:30 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
Message-ID: <hjn2pom3t2vw2tz54y5tdu7bozft7ixfrsaiqtibwbi3v2qjus@pbynwr3j2xco>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
X-Proofpoint-GUID: qqDFBnkYfXBoh-cvWmZ81f8OCD0fdh67
X-Proofpoint-ORIG-GUID: qqDFBnkYfXBoh-cvWmZ81f8OCD0fdh67
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX4HnJu0ahmLUs
 6H4eQHVTNgTqpU3aBCmLOObGyZV8ndN+VVJG+6IZyul+Zdj8F4JPzknkWJdwyQSSDzaaB0KzmGd
 L24GmPh2xGoo4tXeCmFTbJGMevGhyA4=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a8eee cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfXyqChZcTLF734
 Be1pVT3/PN5t4OL9tKta9aBbvp0LfOH2IfA0naqYAhJn4wgEpiLVvs6t9hckROtRHcTUxDLlDHc
 2yOvAnklbzI9G9FyyyINPpW26MV8iMdrlYnJGHjfCVl3W3q/xYVEfW/StFNPQi9ymUB+As16z0z
 RmRxBla+lYBhqGa50tBCcAD3wi07i720a3jEkDuXnwkZ6z/TWv8wRk/FOtjx0li5i2FkQFX2iBv
 MNk60HlFOU2SzZXxE1IKLpPMEiL7nqg0zmj9aGgqGrIOkHFvBUOq9u3YC8Stg4wPKzdKqEr8/fe
 vd/3bH7d+42ZPfbnmedrtQT3m0LK69KOO9H19sMvI0bVGmWgFbSVnwoym0uLchq7FgF/lPDn1cD
 L7YaDYWlfCUbxKc+slMb9fwJyNKT8Sp7glxmzw1mBFDwe3OGD+MlmaFAI9owUneCt0E6NjvdGPj
 UccIRwzILQ2UJSswo8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043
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

On Tue, Dec 22, 2026 at 03:32:22PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
>  1 file changed, 100 insertions(+), 3 deletions(-)

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
