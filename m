Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C94606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oV55q+Jo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbnRaIqR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 286C110F14E;
	Sat, 12 Dec 2026 23:18:59 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDCAF10F149
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:33 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIannF072465
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=; b=oV55q+JoAuiBAIqI
 eKHv7gj5f357sQV8FM3gokXc9HXKoXI4mk0aj5Y3oK0qGpjmjmuVCWJRmqeMXqGd
 D1HQGtlmuuuSk5itXj1/GNipFM5NqwDWrcOkoLlzts0QShFV+qtuvCG8SLgsD+qv
 xZPkrx7eeWzzn/rA9kfpQexZQnrheI31HzZQs5uF1wQbEfiHt07hCgQtkAoSlGVu
 JtIfi+yiS9hvRZH02nYhnSQKuU+csAHbqrSApD97duYY9r59LxLw186iFsl3Xp/F
 CmS//m/KU/uwqvMhhq2nRRvtf8F48kctSjRhMqMDkgpH/y3abAX8gANLEezaa76Y
 NrESQQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm5y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55daa76673aso60793811cf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117512; x=1797722312;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=;
 b=HbnRaIqRStSckT9LbVh10fLeh7wcPZOM1wOzpVdNpdxa6Yd9kj0wke9/dPyT0N6BWg
 M0FuwRzGa6vA7Z92SfLHlzXupyeehIaTVKg7BzQHGDED94zSnRibdxaQLZ/s2a3TVSmz
 5ryzw3CLIHb/6+mpNeFTsTzEdyMGZkY2gJwq21Dqbwd2PIFzSSCvAzjlP9dlJ0SyvtwY
 1k5h01NzxJSmNPlq53hDOWGUzgJNJvLy50foyDJ8ntkf5hFJZCDE+n9hJ9PkCgAjCzR8
 q+R9q45g/gD0SxPgrzKkVsip636XfkCl9d2kY4DPSXYRQUDNo40mMg95uhDqTb9tJ5ft
 zFcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117512; x=1797722312;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=;
 b=csPCxgsb0zPxORAKwKnjzkSvZ2s1Bcgf77bhtiKPmOMYW6svr0XKkafP6OwELgD7Se
 klzW2FKpZ/iSLr5emGGcizau4/St0DI+DLWRl6xgJQjwKaZELpYELoSx5RiXab85dccU
 SD4wy73iYkOtkpMHaUFx16+0zbfsZct+wiuMICXFWfLoqNciaf0oh1BCa90+G2lEHVT4
 ezcUcfwk8vhFtaOpjPWwLQpfZm/bW1LNWFtLmmeBIB3Sxs2VB1px0I0ufzqR0StyaN0g
 wc7WNgrDHDX/YSuv/3ZD7o9L8ptezp/T/zbk6ow4RtFFPqwlhc237i6qe4sRcM1HJJPc
 ZBQw==
X-Gm-Message-State: APuU4Z9RBStp00xlzEZUNhl4ZOPukpd2yt2tvT7X9O4SASPycH78kihI
 le9/w+t0J+ESOSFT6uIO1H8hiG60wIvPWvQVqI4OmRni0zxf1rZztjL5lHr6wZlsL+vdTIdOpza
 pjg2mPawRu2cgHFe1M2HUNXIL+f47fm+R9IiqhJaa0PHbsUD3mhrcVurqxQrkqILEio7ZOSsg/6
 MbF2s=
X-Gm-Gg: AZFdTZeJWX3IhgixaMFa1/q+9bW3kqnP11n65qbRda7K8fhQv712uLqaPj6spaqz6Nw
 +Vz+0rNOW5F7xcNINF0P72+J02lCOIDO9BgBS3Dv4swMMU0LwPS2FdjN5CkwZ0GeRNACP6CLRIG
 kNegqWYCoYDvq7KllbACO5D8v8iDhQpH+iTkMwxnhjmUT8WRPI+uJoltDs+dgqVPqZwCdS947xO
 QiorbgSYWSTCEpcJNuJWM+02PSqQaOhruTccm6tNrtwMrZlFcftV3JEh1/PCPmaXo554uaw3zTk
 0l6AZAtg3kA2NzAR9Vh3p8MLJy2SS+n2aWmeAOVjgWNciGg+CyeWqd2JofEBRzq1tBTKF6x3wm1
 dE4rEUr36VkMcYuOjkwnTowsyIo7k3bxOCQ/cnvHkH5jOV434AHBWXcGsNx7Cx+voxBevSn3AXF
 cDdiwqa90vll7DVbzbskvqCdL6bJoILj9IFZ1Z7+hCoSSajMmC/ewnXUNV46uMig==
X-Received: by 2002:a05:622a:5a08:b0:536:702c:f8e0 with SMTP id
 d75a77b69052e-55ea9d9fademr44655181cf.49.1797117512277; 
 Sat, 12 Dec 2026 15:18:32 -0800 (PST)
X-Received: by 2002:a05:622a:5a08:b0:536:702c:f8e0 with SMTP id
 d75a77b69052e-55ea9d9fademr44654951cf.49.1797117511898; 
 Sat, 12 Dec 2026 15:18:31 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, liujianfeng1994@gmail.com
Subject: Re: [PATCH v3] drm/msm/dsi/phy: program PLL_SYSTEM_MUXES on the first
 PHY enable
Date: Sun, 13 Dec 2026 01:17:46 +0200
Message-ID: <179711279319.3092400.14944880881642175275.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126052049.1544229-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261126052049.1544229-1-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXzPMS3xAphx5t
 oqWbMjsRB/DdDObQCuzcg4wRf/aBLtrq0qOLrZwog9hieBi7lytm7lS5GZcxTaVhWF3e7E/Knr4
 Qm61GoJNftyIY0CJc8kk2chcC9/q+lA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX72dG609b2pMd
 Td/kK9lRSFEWQgwjRVxJ6wsdN7/04UlLLzPil7vgiBXSR1fzIxQJV8SD3fyzLeqVvI6SGJ2YLwi
 juRnILRnirzi+XkeVNz/oF5eAeOHT6QVZFqlB0C29jJIkJTOxlnL0wJe4Ld6hy3V46omydofXHH
 ABx18y2kwtOGY0K/GHGqiOav1aPrEaXuNw6jIvZ9m3EGFqu6teh8FmS/01qugedxlNgGNFXLq6z
 mQQnubve0Q+8syU8NhGCpsAs4pgxsZRhAuHe4BYk4kkbk9Y05eJdmvJObVXeCofCDoj5XYlrbrx
 YzJWYXAmc9WU4EDX86rNLphMGoqFkJIuHwBOO9rd/Rg8eVODh0zQ7DOdkNVZPUF8hX1UXoOI4rq
 /3BM4vkx3wjYw2P1YK4E1ObL5pdZ/Ju+VXIIUmSiBmyR2oxpH2i+InYvSZ2UNS9t0oFq+8l99Ro
 SNjBfvXIq0SVJdCaLCA==
X-Proofpoint-GUID: qFQ530nz65bwAhJgk0ckoxD6qs_ptNtV
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd648 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=Ao1EdGEoalTmsAYxDJ8A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=kacYvNCVWA4VmyqE58fU:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: qFQ530nz65bwAhJgk0ckoxD6qs_ptNtV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 13:20:49 +0800, Qianhui Xu wrote:
> dsi_7nm_phy_enable() pre-seeds pll_enable_cnt to 1 while de-asserting
> DIGTOP_PWRDN_B and PLL_SHUTDOWNB, and dsi_pll_enable_pll_bias() returns
> early whenever the counter is already non-zero.  On the first PHY
> bring-up the bias helper therefore never reaches its
> PLL_SYSTEM_MUXES = 0xc0 write, and nothing else programs that register
> before the panel is powered up: PLL_SYSTEM_MUXES keeps 0x0, the locked
> PLL outputs are not routed to the lanes, and a panel wired for bonded
> DSI comes up with the backlight on and no image.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi/phy: program PLL_SYSTEM_MUXES on the first PHY enable
      https://gitlab.freedesktop.org/lumag/msm/-/commit/ad98aa1f1119

Best regards,
-- 
With best wishes
Dmitry


