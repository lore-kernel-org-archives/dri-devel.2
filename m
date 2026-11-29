Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D60606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 03:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PG68TiHe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FDAC10E080;
	Sun, 29 Nov 2026 03:31:51 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F61710E080
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:31:40 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AT0FrrM2371836
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=; b=m8jCIbkm95kcq2BS
 KV8VmEwTJHLcIur54ZEObq/LLRSTiHdOyG6DmWiJG4E+IO3uBqQ6qJZCcL5Ss0NH
 h/hTwNV4XOR9WQp4/JZcuV6jFzBIpwKq1RWo3VvaaEfJxVOJ7y4tl1X9jdKFsk7D
 D2w4+yxePfx+8woRRFOGJ6jvFiIEpyuVYf4m4q7Tfgx/3RpdmybXM9q3RWbso/Fz
 iIljjlX0D5n954DXE0buiUbxmgFK54YIGXPiixizmo1mIy3+x068fPoXYOkOrFAG
 KiW0rhJaW5Isc7FaGQNUTIdc5R8ibgZ9Ir3AzknDYZfLp5K06dIjJgekeWpzBs+u
 vHnteA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q6325yw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:31:39 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b51464f007so112328307b3.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 19:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795923099; x=1796527899;
 darn=lists.freedesktop.org; 
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
 b=PG68TiHesBv2NsUsy7kW4lySssahwy8WNCYNTV96j8SxzPukEUi9bkGDtTG72hv3at
 vQqhXfGzHBD73CBLa6aVSeAdNoCmwQSYz1Bi8wuk1P5MqyrnVl5+blP2pIWpchesN+Gx
 nZGmatw2nJwV9Vm41DHe6Cqs4MFyTWTClQFVhgQ9OdrKuVL6NBnmIkHBv+U3bSlrKjEl
 Wa9sgOyBeil4tfFjosS9k0U2TmiVh3sFC4vk/y4OfWaYa+m54VelD5+OaspD5smjZMqd
 hgH48jGoZsqAFo8w33RZh4FkIpA2zkk5kPYgRqsj50a7ntZ6xPZPecY5/sbIGWeE1O9C
 8dvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795923099; x=1796527899;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
 b=M+cG/eOUYnXfoCoFx3qBkF2oDEYRPQbO2W58bUKYkVOj1OWq8f+ukLVpmtv+vjMWeP
 QiInF4HwI2bF9B8MWYP8MuyKABXb3mDXQzWa0UtzCkvbV+WuwmzXrssKdFP5ZSEWFeBY
 3LFfeO4v6xtTPszFxZrmeQRqHWSdTWhSU+Af1ZxmQYx13Lk9Z7Hgv+7MCPFphJN/Bs6o
 4GhHqdMM9r3q4IVRra66ngx0G4jzr9D+oRvJA8hrVEMccHraPEJGhWBxdonYgfjZEj2h
 1AuyCXPs2GMZlY0nnSTB1I302iEpTKAfFHL/E0GUi88++rsb43herrCz/b7mlETuOJdY
 /kvA==
X-Forwarded-Encrypted: i=1;
 AL+hErGVDPO9hGRCdDpB+DESkMqnBuRi6UpE+pHqaG5bQC73rSZOBXII18hbFw9QYVBpS/G2EHfXs/fVfsk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Xk65TTHozJ6PdINXG0Fx5hPGl3OWrF5eiBeEuW2541oXMvC7A
 ozoSq0DkqcubvLsykQDpVrPHjQPtSObMV1ZL+JtdFSO5k9k4+zK7LklEIhMkGakqgrhAkivDhiO
 uwfEdRgz8hvl8KP42dVRK2MOKl2WXNi8OETBHVIJ2MhUhLOwX/ZJJG9J6Rr5RyWt0GtKHds4=
X-Gm-Gg: AZFdTZdAQ/Fhzqwu2fko26VdMcnAzI5e9RFFo+X7sv031FNGx9+CdMP9RWlF7TDpph/
 iZyxKhYoMTMUMaALVOhK5PCKhO8kN5Vy2+sLHeaW/Uxx58h0lsLDxs3w2A9zI7izYLWtLj+Se1R
 /elVPIgwFYu2+xRBfFjcrIBqTv89OaVJfWdgjCuaFdxVvU7KhNwLEz0n+EFcOzjX9JBMD0X+Jd+
 bFDOfz5EfcTcmyIAc9pJ0e8iubMmy7R5caKbeLX+SduMHgN9Pc7AuxAScud5I+yYcz76f9Fclp2
 NvF0kULH1biFrgCNwUdy2IikoWHOqR+yhxM4OzghxOHIsd3ij6vusMOuxYJqzxhZQMdCGQGtMOp
 3nIuFUmLhMkD1OKWrw6T20zPaMOJIvwMt8Pd0T+bKvOa8eOA8BqBPsu6i3DqIJqdof/ah1MzVty
 1FcJGNmcm96w==
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id
 956f58d0204a3-67df445362cmr10497389d50.59.1795923098800; 
 Sat, 28 Nov 2026 19:31:38 -0800 (PST)
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id
 956f58d0204a3-67df445362cmr10497381d50.59.1795923098081; 
 Sat, 28 Nov 2026 19:31:38 -0800 (PST)
Received: from localhost ([120.244.9.31]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df33e01e1sm13324388d50.23.2026.11.28.19.31.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 19:31:37 -0800 (PST)
Date: Sat, 28 Nov 2026 22:31:33 -0500
Message-ID: <96f49428e3a3f9ea4e58ae8f85bc66ac.guodong.xu@oss.qualcomm.com>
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
Subject: Re: [PATCH v3 09/17] drm/spacemit: add Saturn DPU hardware backend
In-Reply-To: <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXxAI0zXQaqFCK
 HjMv8Q6QZKKOLhmMfsLPH+y1/8dZF3BEukQ+qm0G8BfofIcFFq8xwU4j/7lRY3Y6JFdg3LZ0LSQ
 Itv/36pzeoFyyHTuXXJMhHm9H0HAYAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX80JgctZJgt/X
 ykwkRWZy/nq9lGM8VRyh6qA5wzhOjU0R6DPfTOeHHJ2KzF7FjTY492zERCkSQ+JMdpDg0HVaIG+
 DvUMmL3CNxu4C3KmWp5e4yEjaIsOGdA7Vv0RXVJMyj0NMS36Q1FVHnWqi8km0G/Y2+y4kJFiSzC
 oBsFEH5eNZ6vraw8/WRixyZwcpZ0Id0zw9am6w30vnKD7ivgGmjlpRMU3vBz/x7SrXPfElp3kOu
 4X37RfjWMV38BdjJ1PL3UMgkWF3QGONsdHu1dsbr0DcGLEiyWNT0xLklAk21ksrLwLTDOWnNRuB
 20zRzpCBSL28IYx/YYdA4HKzK8asdaaET6i+SZ5VZVWG8DEJz0HUfwkL9xovv8GXaxuPehoqoo4
 TBgz1yos1vU57UtlaRPTqNGLZZUYRnD5wdnxYr3r453X+uSHX1viJ3yjixTN62pyfliSvc4PcvK
 n+h4gB4BwvdEMT86UUg==
X-Proofpoint-ORIG-GUID: 349wDMqJinHmejYlrUIvjJWGhWMko65Z
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0b9c9b cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Q4ON_txRMTLcrLp_3zoA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: 349wDMqJinHmejYlrUIvjJWGhWMko65Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290013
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

On Sat, 21 Nov 2026 15:40:48 +0800, Cody Kang via B4 Relay wrote:
[...]
> +int spacemit_dpu_enable_clocks(struct spacemit_drm_private *priv)
> +{
> +	struct dpu_clk_context *clk_ctx = &priv->clk_ctx;
> +	int ret;
> +
> +	/*
> +	 * Rate left alone: the mode's pixel clock is the DP PHY's PLL. This
> +	 * input only has to run for the "lcd" reset to reach the DPU.
> +	 */
> +	ret = clk_prepare_enable(clk_ctx->pxclk);
> +	if (ret)
> +		goto err;
> +
> +	ret = clk_prepare_enable(clk_ctx->mclk);
> +	if (ret)
> +		goto err_pxclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->mclk, DPU_MCLK_DEFAULT,
> +				  "mclk");
> +
> +	/* The escape clock only has to run for the "esc" reset to propagate. */
> +	ret = clk_prepare_enable(clk_ctx->escclk);
> +	if (ret)
> +		goto err_mclk;
> +
> +	ret = clk_prepare_enable(clk_ctx->aclk);
> +	if (ret)
> +		goto err_escclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->aclk, DPU_AXICLK_DEFAULT,
> +				  "aclk");
> +
> +	ret = clk_prepare_enable(clk_ctx->dscclk);
> +	if (ret)
> +		goto err_aclk;

Could these five calls be one call with the clk bulk API?

> +
> +	return 0;
> +
> +err_aclk:
> +	clk_disable_unprepare(clk_ctx->aclk);
> +err_escclk:
> +	clk_disable_unprepare(clk_ctx->escclk);
> +err_mclk:
> +	clk_disable_unprepare(clk_ctx->mclk);
> +err_pxclk:
> +	clk_disable_unprepare(clk_ctx->pxclk);

Then these labels could go as well.

Guodong
