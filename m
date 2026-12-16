Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3B7606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OegcquEQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ke1CjNp2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE6A1112980;
	Wed, 16 Dec 2026 14:21:13 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE1BC112980
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:21:02 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGEHUiO2686205
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=ZS5yrHVEQsOqi1+x8ysWBNKZ
 1RTdNsWwVzQIHG0UUbM=; b=OegcquEQaNTh4agdRt5bx7bgui8PBjUbnCQsqA1B
 2qVbZKxrjD8GJD7tfDusC5iFgKAFfBg6t1gfqU8sxo5iMyrpd1PyjzElWCYADNtb
 vvQSvStj17oIWuFK2T08d3XxCg1LNoZm8BjwW9WPRqXDkwssQRuLa2i5T1q9T5wv
 j9h4hUqrwZiG6Dv/yUpM3jyoDWsvXmBTl9PwRHBMwMu/9vM3bLtWQr2KQRxw/whE
 9fkXcmzsbhvt4Xkg5HIE4OGV8RGOzUQLb+Rx/WWAPmigCnR6kgHFcDOPEYc2eaDR
 QrL6dyruatiVQFTT3o5oGGxnSMTa+WS7TbGvK5Nbd809wQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cr0eg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:21:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-56022179fdcso34436181cf.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797430861; x=1798035661;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
 b=ke1CjNp2unf4c3qiFB2QZeyP0Pf5tHXHcyjbrZphp8KANpe5pUVjzpmhxwZatEB9m/
 bgMylGNcoI9jhQFBMO43/e43aLX1kpZI9oVmE1q5VmELwOMPcqurYArEYZGP/490jfL8
 8KCtnPAJH5KByhL5Aw7clfleW7cXSb4GbYFqtwwNdihbvf9r5m5S+6wSAgOG8t5TFLwV
 QRdgbau8BtUGwsgKNiLDsZTX6XsqgkHU5j90XTQ6HRdVVJzRTegbsuiPpwu3uzI2reEJ
 /8S/cFKYJNMoWRHFHxYo0OKxGXtoU4bIDMxacsM9QYgPb+SLfiLeBoOhbGFcDebTtcNg
 0ung==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797430861; x=1798035661;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
 b=HHXYh5RFJAT28ZNsybXkgWfu+drGP2n0BBHGGKYQTSoyKTHEgUL6OUErixzfNuDDpB
 vCCUbaE7Lj3ZnHU8pOSYk6lzzabSN8BmrPsEw6rJHFp+oq2eHOxcpN9E4GPcrj/kCI6p
 nuVZkN6Bv22vfAUTLBx/5021dE2Da3boE2yVrIFzKE41L3lr9I9SQYJwfuOqV1DTXi5f
 cDXSFdhPJcn4bOG2zeMNKxmxvpgA1fPttuuOe/XFug7Ekv+5CX9gqBjJueAcTqp1BrxI
 qu6H9vtezEhtrjNbpyPM2bFEgM9kZKVDa4Q2vr58hs8ZZJHCl1l2ZjVEGFOnJhf6yRiZ
 5rBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHAxusgzgpsDHGbiLSKCaN1pSfaTzHqAkhgLFcFBW6n0PgkyTZ9ggRKOR4MLQlilACVQ4h26ZqH/9Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHh7wziC0o7OD1hBViI6GwhS+p8loaaDEnPv+R6I7GWAmBslZPD
 JY0G7oujhSwCns1b9jP/8KCSEj20PYqj7kjZFMqo9iqHKSDD/soYPC3Ou7tjQy47mzrH4w+GLSF
 AUcDLiQjGECDOnz2wSjfGZhItG2pY9vN3vcGjnEse89S6kq0mgx1mlHxEyrgkpOP1dH976B4=
X-Gm-Gg: AZFdTZeqiK69kPO777PyGhlTFVDEENjL5Y0QKUD1rOSkKwkseCczbwHeypHp0VRw2wG
 NhVekLKddyne+ZQKtO0HJuBp7V74spjdX35sQ/VxBaoMVC0Hj15NDVMKaVuzQbw7jBKwxmue9MT
 xjR/q8GQGtxm1iFg19na41wFQO6JpkYsw/6pA0O5IXz8tVrJOPo6JUxMDy0yhyhTPabmS7prugv
 BOk0a4VhP3FszVVf2HF2GQBX5l+BSfgCboxuPlAGRmA20WC8n48rvuNPgoByafTE2dlggV7N7Qt
 nT/xeHkl6htjcHvWVPGFFwtfL7EVCLlUUd5iPzAAxsg+ecZEpPNWEoMhqYK2IiM28zfVHJsmM3x
 mp/fJveufFTRbVYNaT0BbY7mS1FSsaKeqgSxiJuE3yYx3Q2Yp9QgLRUs36aQ5QjBxzJOYm9XOPR
 6d/rBhn1VtnOA2uhZh5zPUwIET+z5oUD1/lSORyr5xP1fxQ9YT7ZJy8H+BptGT5x5i2gZ1e9yF
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id
 d75a77b69052e-5603dceb503mr46913541cf.25.1797430861114; 
 Wed, 16 Dec 2026 06:21:01 -0800 (PST)
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id
 d75a77b69052e-5603dceb503mr46913001cf.25.1797430860553; 
 Wed, 16 Dec 2026 06:21:00 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de99526csm6833351fa.27.2026.12.16.06.20.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:20:59 -0800 (PST)
Date: Wed, 16 Dec 2026 16:20:57 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/sun4i: dsi: set the connector orientation from the
 panel node
Message-ID: <2cvgwo74v2wnrfei7ndicl5of2aexvcrq5hmwwxu5jo2tz6ntm@puxt3ndl27tu>
References: <20261101203406.1360656-1-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261101203406.1360656-1-romain.tisserand@gmail.com>
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b229e4e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=vi0JG3hCgOGJNKvf3Z4A:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXyyfr1cad7zOT
 MMbnyLviDzPfx8fHsnqo1WeJz48ahH3rfp3XVD4SABBYC8gIrFCKB7W8Eobew5i9RGUeoHJjy5Q
 104JPiMIPTJrOhWT49nhEh9z0wP20Z4=
X-Proofpoint-ORIG-GUID: hP238OYEzcRR7GX6iBfEw07MwQpP_Xhw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX2knF93L7V1mI
 IkDWtfDEEF+oJB0HpZ8HOL2dopiDP10bC6VfSr7Y9dxPbRZQfQfGnImu3g6RNPNO4kyJrbeejMq
 U5DjminYCWukQGQT1ByP81m4rTrjb5JGCsJRMCHu6wbIKoDalBaBG9+pNt17m0OTT/8meyK/jth
 lu1PGbar/bc4kJRsbS35/xksxx86unoy8vISBXGjUB2xh/eBmV57aTatrkN4NRKZNTg07tAGr/8
 jZsleiu4ZZ34xd21PU2etFp+J62RUI1WT56tJGcz3QFK6imusFgACLub0RrwlmkbPOFXHKIHBGM
 939sJsB4eP40KprqXoh3k4a3g+GMYjtUkC+yG6HHuAQjjjrsA25H4ssSGD3rObMva3EUh3vHgh6
 QIpPRjujjbOvzZVoNCy9ye/dBtKgUr2naseLQPvbO1mCCW+cl8YxpqpjUbqSQzRlM0YJAx4aURt
 x63aGi9vtAZqPAihWUQ==
X-Proofpoint-GUID: hP238OYEzcRR7GX6iBfEw07MwQpP_Xhw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160057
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 01, 2026 at 09:34:06PM +0100, Romain TISSERAND wrote:
> sun6i_dsi_attach() only accepts the panel once the DRM device is
> registered, and returns -EPROBE_DEFER until then. By that time the
> connector can no longer get a "panel orientation" property: it has to be
> attached before registration. The fbdev emulation is also set up from the
> hotplug event of the attach, so it gets no rotation hint either.
> 
> As a result the rotation property of a DSI panel on these SoCs is ignored:
> on the PocketGo S30 (A33, 320x480 panel mounted for landscape use,
> rotation = <270>) the console and the boot splash stay in portrait.

I think, the sun6i DSI driver is susceptible to a binding order issue.
There is no guarantee about the time when the panel driver is actually
probed (and thus the panel is available). As you have the hardware,
could you possibly rework the way sun6i handles the DSI panels?

The issue (please correct me if I'm wrong)
- sun6i registers a DSI host
- it proceeds to bind all components,
- once all components are bound, the DRM device is created.
- If the sun4i is loaded way before the panel driver, the kernel might
  attempt modesetting, making the panel not in sync with the kernel
  assumptions.

Suggested fix:
- Move binding of the DSI component to the attach callback of the DSI
  Host (and unbinding to the detach). This way, the panel is always
  probed before the DRM device is created, the atomic callbacks always
  can access the panel and handle preparing/unpreparing/etc.

- Check that we don't have sunXi upstream devices where the DSI host is
  enabled, but there is no panel/bridge underneath. If they exist, you
  need to handle that (e.g. by omitting the DSI component or by forcebly
  binding it from probe).

> 
> The panel is a child node of the DSI host, so read its orientation from
> the device tree when binding, before the device is registered, and set it
> on the connector then.

This works, but it makes it hard to add support for DSI bridges (or stop
using the DSI panels directly).

> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>

-- 
With best wishes
Dmitry
