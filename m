Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE8B606A6A0
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o3v6M39O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKEk72Hb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 164DB1137D6;
	Fri, 18 Dec 2026 15:12:45 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79C1D10F22D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:12:33 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIEcK2P3637404
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=; b=o3v6M39OD/9iH9+2
 Xf5NyTdT9YHibl36hcPtH/urPam+sC0PE1quCbt9Pp4H3GgErho9WPsJvgMxq0aa
 024eUwITTl3rwVE1lMWlIlLnioL8KnRrTw8wk/2V/abKk6gRmW5x30YhAimFOdwW
 utIX/RuensQntuBTKxvo/bdBOjmzsyqk9hQwT2ghAZaYMa0Qrn7pSy1IxXildl0v
 YYpfdpHOkAahAKVLJqj2/TLGOVn1RUNczRIf4tZYjX+HxRgNWKuJw+sxJMzb0QEg
 6MsP2cbHsvlFh67TU2UX1w05/HhWamLs6WHv/kQaz02CrIz7WJy5nEiGEjVIKNz0
 yZZbhg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryh72b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:12:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94e09c4d687so363950585a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:12:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606752; cv=none;
 d=google.com; s=arc-20260327;
 b=eJoL7VMZaLkrqq2QmhrFSn2O9VmOwVrdHJqrwS/0eRmps10UBemtCthg2t6aBGuPy2
 VmGijMKJABMvZUjroz/W4lC/WHWnWHFn7gGSPrH90K6zRquhprzgn2aHdb8BoABDTseG
 UB7rCp44Z0P1YfjjQjNt5O7YJAuoHhR4PM8gw+I56m0anTRWkojpOpgxBGvwgxgiy1Ka
 XyzsipSpgZV/ERHd5X+SMnn53m7sJ4ETAMdulSyl1JjuRR1WiLansQQQuhvxRJjWELc6
 uERB2AXxeJOJlHJIpWVW5PqAvoN8kn0N5mmLoVNXWasStfxMh/8/g0nWDNUnkj36ySou
 5E3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
 fh=A6oaKA5vCCthQFpvd5700RkU+lxGtX7BIJlnBPcVkLM=;
 b=kY+SOW4lTDPlWbpuESAeTdyMEtXbVvCUlTSIorugoF5muMJV/+XcYt2r8Ss5oDdwaa
 gj4pyoo1L1n4sPbTtPCt34r+T0HeD6ghsvzb1dEE3XBTbEuqMGsZ5ZYx5gPPkheCnpzt
 Ta30lfMhtya4B8UYJiW/ofg1RPdZIbMGTE98zbQMJwL2B3tKWvuVZCcKdrsXGds2EplH
 8Pi/Llv1pBcpeI9UZf3YhumBYxVJXTGAJcWtWwSo8uTFlaW+G2GkvlmZPyJJkolq8mPt
 4Eq/MN/1ilsmzlXUfPm7qKt/Bd3FxMqTs8XUy1oYLG/5/LAADKTva+uvOTpDkUTZ3cxs
 WMlg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797606752; x=1798211552;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
 b=QKEk72HbodxZPtOLorIugKkLpGW5UmQbXgNlq32tgQFcqifScCSNhMvz5REqO2syZd
 N48d/QQ/XGZxK9nddo8OaXU/HIQ94spkGT84AnyAqO1KbdnVoc9x+pflXqi2ki8m59jk
 /pmB3H9Po0h8ySMxdD2CJo8tU897s0YAZdv9azvMU3eVYkaZo/RyiAnn8pQUNfvf7XlS
 97eI1DMqduQh9JVE6f7Eww01gEDIn+EfVbf2cLtIBQmxil2jGQNuzDszIghBSMyMQ3wb
 OSeAMJgJu2/nGLs9DyuOtzbXaTS0o3RDanWtwsqZyYdIbe4HEVM093xhQ1ro6v6xRDjc
 AfWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797606752; x=1798211552;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
 b=YJDzPBxXu4C7Uxj8MnIbrCNse8kpAgMtrtEtyxPvcSB63Loercn0nC3ELgFNyca6/8
 L5MDOApT1oBEhB86CXkuPZv9jm3kG5yOkIjQLGLLQ6gdXcVz/qeE4K9xogcG7ITgtBox
 JvqV8q1ch6kXSysZNK1AvMxlaAp/wXdZjUIQDWAuf4iB2IQg/56FTxetv+DI0qDIJ+YS
 B2tR2IZXNl//46+0H1UCflu/z4yjE74oT2stcI4OpWFPf0ZeQ5hL3da/O3aiJtgoFzMF
 7Jw0G6n5ZIOWPqIcqp9OoXs8VfhKDuzCLrglULBreJqF8J0G0adJWjcNHL1TG7XdCJXj
 HroA==
X-Forwarded-Encrypted: i=1;
 AL+hErE5WGDvQ01Kme5xdUCuAJpyfIeqW2CBAKy7QYWboR5ERlPumiKgPaawtsmGhBZKS74RJu7JSmVfdlI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGAD2fsp75qymxmXzzL5QXqdggGibTS0Ppxa/dH5PMQdeV5q81q
 M8KXqNuWB/eCkTKl1CLZpAUeapyCGM0qjYdDHFUEwNyrFPat5K9wRvnWdfjBJk82ff5ocrS67uK
 gzH7p+zVnx775DVkg0J0stdkbr3T2jALsoeXJmjc4iEUUqPmSJhI/aN5uf3jw/9WsmTCxP5q7ds
 0PS96CkDAOWdJN2qfgW+GaaHaUK93qArd6Bzbit4AMJfnPhg==
X-Gm-Gg: AZFdTZfYfedHI+8YAreBSBel6lKk5mfshi2xKz8NUOLDPxke9qMAgPw83yY3d8AiLk+
 uiPa6Z7aLftOTJGXI58i/Ukb+mek1Td99zsKG3dOcSOdWS+NDAth9kVTgy9jg8jYT80hVYhWhhe
 m6wft0pdf8st2jMrkH9t5sjmpeRGyQOd5sqJ6hO956xtAYQXzo5GALhPgWJI/U5qsuEMt0MgDB/
 4zo/shxI+Zeq4xq3jD07osGrlrkfqLczOHAnqybwMbfZvIda/K/lngjYsmT6XBrGWDMet4ZqIaI
 rZqLlN0uneGOchqalTo9EOff2Nh8hSb1e+UV8dg=
X-Received: by 2002:a05:620a:400c:b0:94b:96d:fff2 with SMTP id
 af79cd13be357-94f12c9fb3amr1062544385a.74.1797606751544; 
 Fri, 18 Dec 2026 07:12:31 -0800 (PST)
X-Received: by 2002:a05:620a:400c:b0:94b:96d:fff2 with SMTP id
 af79cd13be357-94f12c9fb3amr1062534385a.74.1797606750895; Fri, 18 Dec 2026
 07:12:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
 <20261218-10nm-phy-fixes-v1-1-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-1-d1cf48dbd918@fairphone.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:12:19 +0100
X-Gm-Features: Aa3M54rUUt1_88iUaXGzmdun8aGPP2hKNbuqjMKXrGG7MoxKn5jr6sc824G5fHY
Message-ID: <CAFEp6-0C01KqZaBwF0=8Ofs02ddNyX7QgNz-Hy3+NdKigCnj=A@mail.gmail.com>
Subject: Re: [PATCH 1/8] drm/msm/dsi/phy: Hold runtime PM reference during
 pll_init()
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 8uZpPxr6lgKbfTOCUYZqiPGOtDkfj2Rq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXxmCYUE8jo/ed
 Wwug/jqbPaY0rFrnXl3cl+5I/Y7efRic7TPkGca/N2e0QCxJfQ5I0+vjFMSzf2/SkIZIfKcLbot
 msqrUAfmlBVc7hWT6W8aScRzO5H6tA5j59vO9OnYXiJIOFzi7hQjtclnkll8XVOVlg3ItP2vVAp
 9OpDRKb4OGZDpQMKY0MlH29SPM/XT93jhn9/0HPoTQJmTConrIZYfPfnuN143wD7MHHCpKeOtmW
 DXpZkw1ml0aZPHO+91rRDzYvIERnfFOOVGaRcZshqg/+hjMAcxvfOdTwk1JW1Rno1WXuQFtUaW+
 Nk3K0nYKmKBQv6VUYIvc+Ek3IRaxFDG29Wr+xrAy/WLt09K+E7zepkH47dm0rv2S77F5rnL1upD
 uwQMBStiw0UewNp+HrEi/sIS+sxvu1JTbNv6e1Vja7F3GNEsOhOJZeyBfmMgaS2gTbl2Okv0wd3
 Bf1jnnq2K8E0mCwkKTg==
X-Proofpoint-ORIG-GUID: 8uZpPxr6lgKbfTOCUYZqiPGOtDkfj2Rq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX8lpQt8ObnL3m
 3PQ24Nh9F2jtSW/JjeW64s7cFX03sBzJwc3Y7XnPU5BNa7n/T6rZIeWmFgywthGMfJ0p4dSrd7f
 LOJRfvq+HpvzVqeKT7I2T2wIrNQEAc0=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b254d60 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8
 a=xChc-hj05yBom4ZhNxUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060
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

On Fri, Dec 18, 2026 at 3:51=E2=80=AFPM Luca Weiss <luca.weiss@fairphone.co=
m> wrote:
>
> Commit 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
> moved the DSI PHY AHB ("iface") clock to pm_clk runtime PM and dropped
> the dsi_phy_enable_resource() / dsi_phy_disable_resource() calls around
> phy->cfg->ops.pll_init().
>
> Although the Common Clock Framework holds a runtime PM reference while
> registering the PLL clocks, ops.pll_init() implementations (such as
> dsi_pll_10nm_init()) also perform direct MMIO register accesses after
> clock registration returns, including msm_dsi_phy_pll_save_state() and
> dsi_pll_10nm_vco_recalc_rate(). Once CCF finishes registering the clocks
> and drops its runtime PM reference, those accesses run while the PHY is
> runtime-suspended with the iface clock gated and read back all zeroes.
>
> On 10nm DSI PHY (observed on Fairphone 4), dsi_10nm_pll_save_state()
> then caches zero divisors for bit_clk_div and pix_clk_div. When
> msm_dsi_phy_enable() later calls dsi_10nm_pll_restore_state(), it
> overwrites REG_DSI_10nm_PHY_CMN_CLK_CFG0 with 0x00, triggering warnings
> when clk_set_rate() walks the clock subtree:
>
>   dsi0_pll_bit_clk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set
>   WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8
>   dsi0_phy_pll_out_dsiclk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not se=
t
>   WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8
>
> Hold a runtime PM reference across phy->cfg->ops.pll_init() using
> pm_runtime_resume_and_get() and pm_runtime_put() so the AHB clock stays
> enabled for all register accesses during PLL initialization.
>
> Fixes: 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Debugged and commit drafted with LLM assistance.
> ---
>  drivers/gpu/drm/msm/dsi/phy/dsi_phy.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/=
dsi/phy/dsi_phy.c
> index 300b4a37e598..f46a44ea0eff 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> @@ -808,7 +808,12 @@ static int dsi_phy_driver_probe(struct platform_devi=
ce *pdev)
>                 return ret;
>
>         if (phy->cfg->ops.pll_init) {
> +               ret =3D pm_runtime_resume_and_get(dev);
> +               if (ret)
> +                       return dev_err_probe(dev, ret, "resume failed\n")=
;
> +
>                 ret =3D phy->cfg->ops.pll_init(phy);
> +               pm_runtime_put(dev);
>                 if (ret)
>                         return dev_err_probe(dev, ret,
>                                              "PLL init failed; need separ=
ate clk driver\n");
>
> --
> 2.56.1
>
