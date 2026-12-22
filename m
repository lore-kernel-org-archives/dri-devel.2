Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071E4606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DASNhhgz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3FYae0o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DF7410E598;
	Tue, 22 Dec 2026 15:11:11 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 138BC10E1B9
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:11:00 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMELNVu2665014
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:10:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=Q0XP+LjyDgzlFFFIqBR+BUKn
 A8e6H1IZGNNG9GnYXZg=; b=DASNhhgzAmE1gfJc+cSPNRXodNPNHIEkpDYTNx9M
 PkFMeO5YjrumBlsbZpphEsQWYA9HqospR/DuhL7r0ZSXJ3DuuSL7XaSk6TJTAiaa
 Vdr/V4YDfcS202mORbK1cz5WGIWnDbgsdxvX939PczGfYvNjm5eJYnIzsV/+5jJ+
 1lh4BsKSFUqekJji3XuS/FuI5lrGwKDpk2FjygPhHtFFdpa9Ld619L5uTDAKp8KO
 9UJ51qZEXrkFNHpUCOwTWhMECrQ21AynKBRibit6F2DWg12vfXbDKa6F4YOpCgDh
 Dgk4r8D6lVhX1Jn2uyZM97aSwNBVotsPAb/DNVQT/cvbGw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr308r1r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:10:59 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7dd7f167864so86804137.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 07:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797952258; x=1798557058;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Q0XP+LjyDgzlFFFIqBR+BUKnA8e6H1IZGNNG9GnYXZg=;
 b=h3FYae0oAm7UwUDWREmdDYtiy5AoorC/t18Ydj/7FAn/vbYsGYN568T2ujrzeysER5
 X7U6EXeVCv1v9aP8YkLqKAlO2Rb9mJzuBmZbWc1a5o1H4RsAQrVyGYYwW02Df3WXjz51
 UnmFqnCGuAy/A8132qKzfWzOy+5mC6DM/r6jj30aXYqisyJgfgAcSM5NtgBmSrfc5hXG
 S/FqV04KZGS4D13BHlJm0GzLFOSk/opmVGDsMTkwdzNILY34a7n6nYUIeK8G1/R0oVSY
 /yHhaKy5ohJvV1TUKqNSm8lbooXJpNsPX2+QxV8BVEZ3rnbtVnFe/B5aoS2qx9VYAmjW
 fwhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797952258; x=1798557058;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q0XP+LjyDgzlFFFIqBR+BUKnA8e6H1IZGNNG9GnYXZg=;
 b=Rx+vq9xXwU3mTn3p1cjdJ9f3Oc0zemUi5/6WajT0f294bGoTbMocElHoK+59RGkqCb
 AtPiPTpUm4o8ZbCRqrCMwmWlgzkxPKm0Xk+t9cHSSWJmQ1BZHcEgXCKdTyK2ra1zKCSy
 9dUVI853T476QIsccvxbNf2uT+YVS6pCkY3eLqfCcbvnTtl5bNejzB0hWOm/yjXuzbiy
 N4l2F6KpIYXx417uEo+0xD+wCfrFUhHLtPEiFttt0DWuLLsKKHtPFzViivbHMKMO8pta
 y0pcwRuZ35MG4T6y1z1UsU8Y/SSjuTpSN3hBSoIgeehsr/MZoPtopD8J9xNJx/eHnZQS
 iVGg==
X-Forwarded-Encrypted: i=1;
 AL+hErFW6U7G1co7bn7Cl4M2yohjJ8nU9CFSRSTUBQjliRWIMfGTUXZaGrSxWKj9FoN6gybbG4q0q3phFKs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHIfzteP6QgSiyIhu68myFMm7r1qUSNdcxFz1oOOvzkr8bw6ntD
 xuo9Q0Z8M3G3fBhbQR6rvnkmvTIS2Dx9ywixL95/wRA4d2tOQam4kODIF3JuWsnSn3pF8C/W4LR
 0rkswukT05m7JGTbgFDCh6rPJxdM+/1q4nkrNVtnhO8+g4cCKSbIy4s6O972LxB464zVAB+I=
X-Gm-Gg: AZFdTZcuBGTftHePa6xN0kk85ALoZs2edPP6W8j5KNHth8QKSfy3f1InX3KyON2dAfP
 h6v2MFZbOww1LpHpta0lyLd+C+Gtd5Lr9NpIL3G4nslMVohg1uGlj3BKHyAC+356RchyXez8k6a
 k+ukgbUqBW0h2sEfBdQvKNuwgGM7jFK6xSu+2YexRoBL39AAs8x22TbUxXB68yGNJyPNcBOn1D3
 i2A105zIQE2/2G+OLTQaeSS0Jp/2/+56V49cMzmcl2GPZckycxE+XKaXC69ccGHLXSmmCvxg8Ui
 F02N41OdZLvWP2FIFdj3UeLr/Lrcw0kQzxAsx8MhEt7oPHPwN3YBS8aZn60xOpT+lU3WRqkR96B
 ncw1u8jk4CcYVUwZEcDqjrkYUDCp9ege4xjtG4kCsK3M+vMrm5pS7mbFbxZBvm1KQFW43l1TTVY
 4QXGum6DQCAjYOvkqJUWIljWaOVHDOmmlA8Uf+lFpiuxD3Czx4HQp+lSTdfpgLns9uRPG7YV75
X-Received: by 2002:a05:6102:b10:b0:7cc:2fd1:7143 with SMTP id
 ada2fe7eead31-7ddc000cf22mr756381137.17.1797952258043; 
 Tue, 22 Dec 2026 07:10:58 -0800 (PST)
X-Received: by 2002:a05:6102:b10:b0:7cc:2fd1:7143 with SMTP id
 ada2fe7eead31-7ddc000cf22mr756316137.17.1797952257569; 
 Tue, 22 Dec 2026 07:10:57 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be48b258bcsm24761231fa.2.2026.12.22.07.10.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 07:10:56 -0800 (PST)
Date: Tue, 22 Dec 2026 17:10:52 +0200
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
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
Message-ID: <l3jvjga5p2zrfnfygoyfo2asmujkybfg7ud2zblhyi54qbrpqa@slyykg5a4umq>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
 <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>
 <DNRCN5VBMAG8.53WSQU3GYK0M@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNRCN5VBMAG8.53WSQU3GYK0M@fairphone.com>
X-Proofpoint-ORIG-GUID: QugvykeXWNSFE3qe9NLQJ5GsqWFnDSze
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX2hGt7Ik5nHy+
 4iAeJwk5Zo2jwIEJKPlVDaGQ5hcc79oUJglkIzip+SWiuTmO0ZEPuUEpd1dtbX2QlR2orkW0iYk
 eFxyZGffx19+Qhu1UqI3ivueguDzEjE=
X-Proofpoint-GUID: QugvykeXWNSFE3qe9NLQJ5GsqWFnDSze
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX/xJKRshIEIBN
 DODNmUXbG3RS//ZTZzgdwur3t0YfCqyFVgM6GKXUpj1IOOgZCT9KFMwVvpF+Xnd/s1HqhU1OgPu
 EsrbubEhaToO1hFGJNEjQxD7ufP35L6tD2Mj3R/H6AmVkWEOgn1vwJsrj3vHMJpZGajr00YuZ2e
 F8OG54ZnZG/vXs+Hx9Mb/URROqTuppmbVA6UYR+V0KfyJ9/eU/85c2ljsV8oKZhuYIFz33MCvhg
 NJGBHePnuuCiRrpgQ1Fn7/kiysRgKparhurpN31SjYMkPfsvZ6LNSCGtn0o9U9aU0THvFGDtV2d
 NhG2g2+H6jXQRk9XUfA7PzTE5cN/YOSNM7bHlVC0h2OwYdUJEdeSXzugYtQE57hSqfh/6zkXoLU
 RphIvjWX8ICWmbJDzbEU2rqRw+oE0oCJkHdeL0kXSUNalOofnBHbpyofbkTskw6O+jnRWbkpv4B
 ZbyZxsf/EK3kKYjGE4A==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a9303 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=6H0WHjuAAAAA:8 a=MWjbUfh-XFPxh6BrjscA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=sptkURWiP4Gy88Gu7hUp:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044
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

On Tue, Dec 22, 2026 at 03:59:41PM +0100, Luca Weiss wrote:
> Hi Dmitry,
> 
> On Tue Dec 22, 2026 at 3:47 PM CET, Dmitry Baryshkov wrote:
> > On Tue, Dec 22, 2026 at 03:32:19PM +0100, Luca Weiss wrote:
> >> The PX8618 is an IC that sits between the SoC and the panel to provide
> >> adaptive tone and brightness, color accuracy and HDR upscaling.
> >> 
> >> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> >> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> >> ---
> >>  .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
> >>  1 file changed, 118 insertions(+)
> >> 
> >> diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> >> new file mode 100644
> >> index 000000000000..34334fcb9896
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> >> @@ -0,0 +1,118 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: Pixelworks PX8618 DSI bridge
> >> +
> >> +maintainers:
> >> +  - Luca Weiss <luca.weiss@fairphone.com>
> >> +
> >> +description:
> >> +  The PX8618 is an IC that sits between the SoC and the panel to provide
> >> +  adaptive tone and brightness, color accuracy and HDR upscaling.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    enum:
> >> +      - pixelworks,px8618
> >> +
> >> +  reg:
> >> +    maxItems: 1
> >> +
> >> +  clocks:
> >> +    maxItems: 1
> >> +    description: Clock connected to XIN pin.
> >> +
> >> +  reset-gpios:
> >> +    maxItems: 1
> >> +    description: GPIO connected to active low RESET pin.
> >> +
> >> +  wakeup-gpios:
> >> +    maxItems: 1
> >> +    description: GPIO connected to active high WAKEUP pin.
> >
> > You mentioned that it's a 1-Wire. Is the actual W1? Do you have an idea
> > how to plumb those together?
> 
> From what I understand, if you pulse this gpio N times, you send a
> specific command to it.
> 
> These are the commands from downstream:
> 
> IRIS_POWER_UP_SYS, (1 pulse)
> IRIS_ENTER_ANALOG_BYPASS, (2 pulses)
> IRIS_EXIT_ANALOG_BYPASS, (3 pulses)
> IRIS_POWER_DOWN_SYS, (you get it...)
> IRIS_RESET_SYS,
> IRIS_FORCE_ENTER_ANALOG_BYPASS,
> IRIS_FORCE_EXIT_ANALOG_BYPASS,
> IRIS_POWER_UP_MIPI,
> IRIS_POWER_DOWN_MIPI,
> 
> I haven't quite wrapped my mind around when I2C control is used, and
> when this GPIO pulsing is used, but I'm honestly not too interested in
> this, since probably all of the fancy things this chip can do, can
> anyways not be mapped to upstream DRM interfaces, I assume. Downstream
> is using custom ioctls with custom user space hacked into the Android
> HALs.

It might be interesting to discuss, what the chip can do and what you'd
like to be supported in upstream.

> My motivation for this driver (& series) is purely that this chip
> consumes quite some power when it's left on, so we need to power it down
> to conserve power when the screen is off.

:-)


-- 
With best wishes
Dmitry
