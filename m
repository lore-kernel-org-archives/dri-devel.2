Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC52606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 03:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvWwo0E8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XBsm5i/8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3C6310E127;
	Sun, 29 Nov 2026 03:34:02 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 980E810E127
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:33:51 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AT0G6I9673704
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=; b=BvWwo0E88hc4fWrd
 FffQ8OjK7PCoZiFcBEo2t/WfN5dt5J7NuWGTTpe1BF413W+EWbcMSlGCH3GN6ZA4
 OGca6N1s9/KvqAnjSmqdo0W8QYWemYjITsc6Xu2vmwpF+ZSPIeil/ug0R31AyooR
 wcSD4imQdLZ/1hDm7VkR+WEhXj8ZPrCnwpP2mn/uJNxfkPnBhOyBdK4szxolnTeT
 e5vLepoB4nmUUmsEpReJepZezjvIJwgItPoZDHc0icAa7nuvhqFsDrhY4+YuR8nd
 9TqI5IlQ8wIZz6O2euUF+XGti/GBKlBaa+ApeDTSt7EpryKY9pz0ZCgZ5yPc+Iap
 e0ZjuA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4ja1m1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:33:51 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b4f7d6b98eso135546307b3.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 19:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795923230; x=1796528030;
 darn=lists.freedesktop.org; 
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
 b=XBsm5i/8m8AjVIZdRk5nUNgDKzDM0ImbN4k09DMLBbMVCjLubUAAOYl7rSi3ziD3E9
 e74f5Lk/HqQpo7d2UvSoilqgqYIHDwYfuz27z2FQMXBzU0DO3ZwUOKUrsjDrqgfdy+C6
 Gz0aTfYk2Aecu1m4pVgNgNXzeyDoqQIqNzn3jGW+bwiLnl49qQHGbneOthVg3JARG3II
 H3ORr7kKZCVi0WslbPIi8swZ1FZGA0KENuP/nhLs3sn0OhyoiEeFSE1lza9EhGu6TVIM
 Tgt22gRtELYtzeZY6Uh0/ReX5GmAf/mWpB36jmZAuVFjYVIGs0DX+QGTUG6weF8UBmBE
 BTWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795923230; x=1796528030;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
 b=YGxLZz5i7imtnAVpTuEdauBjb+SR3xt9BXLaTXSmNiI9nQLWduAAu74BedHYJZdBA0
 aPJaOK97WYuZK6oa3y8UOyJ0XqlgMXwRgT2oLQ+P/9l217WkEw4cVnJEubYVTiXkHU41
 2BGCyKRf5SuASoRdX802bu3VN41GJF4grdxA4D7AIquKgoG/xXbvvUSEhAtEXNC1hGMG
 Hm9YhUZbyir0H15ShOIt4/yXvmmkJvimIs0Q/6tMiEAFOkF3ZpPDcmWcE9CKtUrc6PBW
 6NqGYUHXtGVkkAzTsW9sucd7R8WMow/7JSX4kQeqj+12YHk5vyPK7ewXGijzLLD6xLjC
 KUnA==
X-Forwarded-Encrypted: i=1;
 AL+hErEjItGXMyFg1G4AMgf8SlX5a4VQP4PcQSNmOokAnn3bRpsiwNRxI/gz8U5FmbBGreTs+ov+cCOhxnc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9EGHTdsEofkpp71t56pxaJT0nQ4ZY8FZSCghT7qHenoBtgRXnq
 wcksD0s6O98sXQTMGgbYnV6xrRksxJq6lcHPXDrs7RYb3CnT/HdhBty/tuNTFPzzVcxqjH3QxIh
 3jjE89Ypgb2gdfqdeRfeQSu+CXvVrnK427c0wCiJedI4ELEtqJlZcDEMxAzYhRV9WB+IgEyQ=
X-Gm-Gg: AZFdTZflVXURk/4LlY0yh3fRIRAQyPGVdnAQ+J+6+aGbFMEarSNzb7tzuOwC3Y9Fa5K
 P21uVYt+VVy4J/rjBsexHPLjO2Bny2TCDbstrHqKHdp4Y5gP46sMoSKWeWuLfCIG6QTSdOQIQI6
 gOG3fHMSvB+Lccf/LUOQk8IHxa+h1hFhcEJcexukivdFaEaqMVvY6Ge4o+hyI9m/dy8+deb8nSW
 mU4ZZum8A/4MZ5bTh2S36fDjl/JX3x2GREhAcWCpSpqZzASiakg/Ni04piUzlMRalBrcMXMSwxF
 jvnTFP5ewoPOdOq6givjKmzLlPZmh+yVAOkMIgUMAZeHIxyYqqI5tSmJQiaMCbW02+mNicQ/2MN
 nvxW0gTsshUAoUhOtwYgm5udr09tsPsrBwSeuJRdUa8oL9uHx/WNwemJ+kCI9xt9Mde41VXkvIG
 +VOBLzmcXsxQ==
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id
 00721157ae682-8b5635b5228mr48472637b3.9.1795923229735; 
 Sat, 28 Nov 2026 19:33:49 -0800 (PST)
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id
 00721157ae682-8b5635b5228mr48472337b3.9.1795923229226; 
 Sat, 28 Nov 2026 19:33:49 -0800 (PST)
Received: from localhost ([120.244.9.31]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52033f617sm110791247b3.39.2026.11.28.19.33.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 19:33:48 -0800 (PST)
Date: Sat, 28 Nov 2026 22:33:44 -0500
Message-ID: <31bf13bfae6d7778f472303bfe101b32.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Icenowy Zheng <uwu@icenowy.me>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>,
 Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 10/17] drm/spacemit: add Saturn DPU KMS pipeline
In-Reply-To: <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: E38ZiJho1ZUdJP8RC4PwNmgLlHTGlvf0
X-Proofpoint-GUID: E38ZiJho1ZUdJP8RC4PwNmgLlHTGlvf0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX2xyOHdAZre5c
 mKCjVVDQ1DtBkMpZGP+acD07rBg8mPc40hWjh1aVqn/3xzKe8pr8cz74CewxXM5RCHuFWebl1m1
 7VMUq5JOQG//uTKpC0DXrOStkkTPLi2oyvSMQxUw6p7WF0xO/niChODJr00WiltB+wLdnXcJuKE
 7az/qnaL5gn3Igt4TKdaSv7CEeATSd3KAzks5C30Bf34W5YSvEhwRsrxSLd3qjGmRgvwt24X+ux
 hHiUnRTJb7weBJ0YpuCjMw5C9g7CmAH0RQOa9EDIm/mEjT0Y7cr/wkED6+0gtgNu/5OszveyGTr
 WnfP+yhsnvYroLPpgImo06E0Jm92Wlzv3TnqqP67WMru7MLq89qDqet5KZpp3ff3+q3blmp3l/c
 tehwf2U1jIE079zbDFsq4qHThXnFQ9MxLPFfsfBW0PTC4DEL2VbfAX9w5s8gxfhLwV9ePRaGLPm
 FL02/tG0NcrxYOkhWbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX3MLQJ8dbwwRP
 qMHhJO9qLyongalbdhiddHukVYKIfsXVpgh+v0kKbAi1so80La6UEhqx74PWQ2yrwgBR+pbOWWg
 iCr9kzmi5qF/IHD/pgAqrUkEmPlF8hY=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0b9d1f cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EeVw9TY5Ke_yehSuVZUA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290013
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cody,

On Sat, 21 Nov 2026 15:40:49 +0800, Cody Kang via B4 Relay wrote:
[...]
> +static int spacemit_drm_master_bind(struct device *dev)
> +{
> +	struct spacemit_drm_private *priv = dev_get_drvdata(dev);
> +	struct spacemit_crtc *a_crtc;
> +	struct drm_device *drm;
> +	int ret;
> +
> +	ret = aperture_remove_all_conflicting_devices(spacemit_drm_drv.name);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to remove existing framebuffers\n");
> +
> +	/*
> +	 * Bind-scoped, not devm: the aggregate can rebind without this
> +	 * device being re-probed, and each bind must release its own
> +	 * drm_device.
> +	 */
> +	drm = drm_dev_alloc(&spacemit_drm_drv, dev);

drm_dev_alloc() is deprecated. Its kernel-doc in drivers/gpu/drm/drm_drv.c:
"This is the deprecated version of devm_drm_dev_alloc()".

> +	if (IS_ERR(drm))
> +		return PTR_ERR(drm);
> +	priv->ddev = drm;
> +	drm->dev_private = priv;

So is dev_private.

Guodong
