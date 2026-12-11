Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D46D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fauKsIoJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3HXLAHh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B9DE10EED4;
	Fri, 11 Dec 2026 19:30:55 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2510310EED0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:30:44 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBH47474070985
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:30:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=; b=fa
 uKsIoJuhhT+Hn5xfEoakcUBymhffJwfBwm4vTPt5j9/rxQYDfC9rO8hsHU6FMc/N
 KdqX7Aeer+4OXze2Gs343iFtXCgZiCcPk26Rl2XGgyxmFw0KUP9jho9aeiYkUBMd
 NiMaPrTJcQMm1sqrY8GMVzm1vr51XOXqFTKKvBAIVsl+rWNf7DSkXMqMMGE9orDh
 7cWshH3VQXANa/cAxhLioEtoRREIDr2nNx8FAsjWn4YWeQi1WjTYHL0yaemGfdM7
 Q1Nq6HDKPa6hZD7c9ssiSbRwj+CfWN+AYY4UvB9/odTaXgRM7acGufTx4jrUi9pG
 TaKaG3DXn4wBZCJRv5Dg==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8h0hbp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:30:43 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-8644b22d1e9so414716a34.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:30:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017442; cv=none;
 d=google.com; s=arc-20260327;
 b=sJI+2Wn9Mm/KPHfvV6sjgwoVOnWJoHSuw7YlZRBbgmGBODfycfiD7865Jcd6ZS/fqq
 8eUPWkCIiRV0obdnRQXhIboWledAGhYkc7PfeXSrntrEafq/RKkQCAI3sjgcGtzXAS/B
 hBomUrUV+Et1bhvJoSlgonUVgMDLasSddm+KAtbJZwKfhCvSgdSf1oC/6mISOh8BLdxh
 exLkFnU99IMz4/6UiLghmWpJclplkVLmuEktizvstQuljyMoUaLfmnZc32JNZ90ts7mc
 74WHTi5XuSIhxJ9JR8MyYOF9YaWZfBfDBk//XqGCBPnqqXXkZUU3d2lLE/RuaQpS5Fuu
 9Y6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
 fh=Moe6W9TbbG3NOKNclzRFWRZTzlvck+Dt9FS9oXjmuDM=;
 b=n8twCoWt04I4SFhEDqQkrYbrpaDpZzvV6oHAW+GzqHOQSbb8xZ+i89Y3gDzpR3FyKr
 Ar0ArYo4sxYzELkbotucoWk+38zp1Wg6VvHIqexdupuINLn6YDDjK99wik6SozF4vvM9
 jPL1ru/A7eoyqlmVjgvdi5wltjVDq1gtAn8+Lf97g5vYCbIQpmP98uCLGHX1xh+gYuuz
 zW9sKcNjBqwCOfKn02htvKEsft8hQzyhRMVGOXAvH7R7T4qt1qvKJ6sj330EoizI2xDk
 Qm99oQEXSoIXz6DaKnF3wlZ+Dw4bMu+36tWojh498hh8omQkksOGc2haCANGmRX0zaqc
 FZeg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797017442; x=1797622242;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
 b=S3HXLAHhl9tx20zBVrlA7LhKiq18P43V1YsWa2K/FXW5948hKzpPP788rHOiCjtoQt
 +UR2D6Ip6X5rvxaAEipEIl6vxSfC7DCXtzg41l+rCRT4R3u7ZzkgBbX/21S/Qd61KXp+
 OIHHa2CHkr2weqL2tH3J2G8JQ8O27F0s8Z2uQdEVDl6Ch0guzq3zbcDAhUPrY6l6fBQU
 JV/lUQw5grsRCJycvnbzQeePuCC5wwaQisGJhzW0Ku55VfGppUIvdCoXSzqbVX9OJqhy
 DXa0liaMASE3kmI10JZfIQ8CiByC+y9cVJZButKfDMX0y24kgdv0aKc59WjDndCns09h
 5T/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017442; x=1797622242;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
 b=ScmEDC7B4wcv1bfkEwpMyEaYO8F+7Z3hhMB7WJ5PwPHq+asYLuZYaP+m3ru6W/XAFA
 7tKC9OvjNun6zVEJJWNYcGUCeMs4eDtU6YE1WZ3rGd8mrHFSzXkXIdwG423RaF6mFkde
 O1QPlTaxe49CieKBeC8l5gx1TTD1enkcASfsmTS1eqB/ak9Q6velnqNL+5mVW7q23brx
 YWO9QTQ89z7AkFpeSm9/UOvUVAWVAPDy1WrB82WA6sYOsyTexkqBWGLWTva5gE8CiVx5
 AMGW5fqClM1lLbXz0WDhPoIcvjhrSYJ5otsnPPzbR2/CH3JDN4OR+JbF5WCmRMCVnQKd
 Krrw==
X-Gm-Message-State: APuU4Z862fRlYKd574f6p+vvNzVHWeRklgKFQd38Nh+N7wrPaBltWD8J
 +HGo+DWGfXG4NC585AefX749ScTR47xEiiapovVkMOjZti0y2c8Z4ZcjbZDYn/A02q8q+s/vL4k
 4FCMtEYVJVh0slPWo04GGQnMnoVGDrBBumlkOzbr4ZZTq7bGm2btDg6kaY1BsorXY9O3psv1YJ2
 dF1w/RrlxApbCsLZvuCG67kbvi8Vu5qx1fb7mtFhxkIFyTzg==
X-Gm-Gg: AZFdTZdY9MLTtlRJQSFMmVjMb5JMV5yoXa5xVEU9Oyx87M1B9wcAB6yQcMSHGHzq4U9
 Km/ojJRpoAcn4+UAQjb0B6XhnBVISx3MZGOrS8AqfVoGdadgcBbzvc9yhjlWDyn+4dG+C1Gbal6
 3lXiejXDa5jjrIeAvFv4ogF8zknrS/Q5fV6PmgREtWoEnaa7nHhNGrbvJp7jnfVdIE7kXB/ZVBU
 5mMoQet0v2KKBZCXJJNBA==
X-Received: by 2002:a05:6830:b14:b0:863:2172:f909 with SMTP id
 46e09a7af769-8646c4d31abmr161257a34.8.1797017442469; 
 Fri, 11 Dec 2026 11:30:42 -0800 (PST)
X-Received: by 2002:a05:6830:b14:b0:863:2172:f909 with SMTP id
 46e09a7af769-8646c4d31abmr161219a34.8.1797017442029; Fri, 11 Dec 2026
 11:30:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-8-robin.clark@oss.qualcomm.com>
 <179701409081.429129.9574095716960453780.b4-review@b4>
In-Reply-To: <179701409081.429129.9574095716960453780.b4-review@b4>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:30:30 -0800
X-Gm-Features: Aa3M54pJPuig7Gi1j1w8t4aAgP97dVlZQz6DZvi7Z0WvdcPvLcPKm8gvKFtZZY0
Message-ID: <CACSVV03_8kzmOPwzETsuCdf6hJW3tPLaDv_toYz6ffU73uuA3Q@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: Daniel Almeida <daniel.almeida@kernel.org>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX3slrIUpjlQcF
 iwCVwQB70ZR4UF6hn5vnlVScXNQhjnSyTKNOun/Gn4bIvPwz5B9ByE+DHlKUefFQTr4gbQOYE3Y
 LrzGhAqqCYwBSSAfTMU2AFKvQKJjdsk=
X-Authority-Analysis: v=2.4 cv=JfUpPkKV c=1 sm=1 tr=0 ts=6b1c4f63 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=zz7IP2W6e504lQ5nlzsA:9 a=QEXdDO2ut3YA:10 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX8TerA4qZGjaY
 d/bGcC431tKQJmaw84M9Jp3x+Ko4alxieWdmKNZVsVFVVuGfzocqSnQGtbPer2Tp8oJKquaCHAA
 DnkdiXcF6aDQLtjHLoCWBBxWldRuYCNPGs+F83Wfa3hoHtgDbtyvcMLmrBgU260wb+WEVKQFCan
 9tilr6Wm3dxNec9ydAq+csBr6GIjd+a/kHLXhNgc/IJDlYSgOui2kGMIrfVGpgDd7SBMKbTcIG9
 P99hjSU5VBCdBMOLSfmg9p5DTaoRx/X3zPoeNmlY0uT2o9lZxi9dHrUXLY/eyOxeIu0TXSeWo95
 YA2CsFs97d9E1N096mNUUwxjNxnUhH5z8JBwMecHLJwSK0fRhhrKxgQOakDSio+PcnC/1FLZRMG
 TUWvDzjS2Imj7rtxgoS+6XrcNzX1/qQbAONg5uGBADj8CfJ6YRW5Pz82hVMZj/5qsTQWPRa+tKK
 jesDARA/f17AkfbVxoA==
X-Proofpoint-ORIG-GUID: iOLQFD9hCT3u0MRXy_3B-HDexQ_Bey-Y
X-Proofpoint-GUID: iOLQFD9hCT3u0MRXy_3B-HDexQ_Bey-Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 suspectscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110077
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
Reply-To: rob.clark@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:35=E2=80=AFAM Daniel Almeida
<daniel.almeida@kernel.org> wrote:
>
> On Thu, 10 Dec 2026 15:42:14 -0800, Rob Clark <robin.clark@oss.qualcomm.c=
om> wrote:
> > diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> > index 30b0c7a5f7279..aed0b3cfdb63f 100644
> > --- a/drivers/gpu/drm/drm_prime.c
> > +++ b/drivers/gpu/drm/drm_prime.c
> > @@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device =
*dev,
> >        * to detach.. which seems ok..
> >        */
> >       drm_gem_handle_delete(file_priv, *handle);
>
> The bot seems to be correct here.

Yeah, I've got a v3 (not sent yet) that deals with this.. but
re-arranges this fxn a bit more (splitting out a helper for the
prime.lock part).

BR,
-R
