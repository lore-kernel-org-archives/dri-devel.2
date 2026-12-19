Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E86606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFYEzUfv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 602D610E6CD;
	Sat, 19 Dec 2026 11:19:25 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20DED10E6CD
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:19:14 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6u7ke427402
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:19:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=8zdYCNymRG8+csWuN/eiLPDS
 YNhymLaA5GxguSDXOMQ=; b=STXh0im+q1Ix2wdWKNcWXr5OMDTk7FEnVytRlABd
 VEyFEURDJL5TdRHnv2XlUBihYIGYyI7jaiXtwEDylhYnlhPgWQ+wY0bHhetf01r4
 gPqcXVbGyIIGGGXyrjiRMqhw4wAhiN9GeXAYkRMMB48WZIJ3jBAbXN8ZzsVbz8YU
 XAAKnLnEnVDazKYGM4HnriaaQyiOqfHieeK9mjZZhZy0B4VmTwTmWfFe+XDyLXCA
 GowS2RMWG5Ig86DrQ+qzNdrQki8YLe+b2dOArkGb4vIXt2EfhHqceCi4ViRMxuF7
 BDQ4Mw2P4zrQ0h0CsPI1OXFPz9fd/5tTFh+msfCCJFK0Rw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrryee-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:19:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9496ff065bcso442690685a.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797679153; x=1798283953;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
 b=SFYEzUfvrufS+N9EU2bfp/FgCSOjZ9+kXhk7Z2g7a0l+1qwzw+eP7MphGEMtxLIFY/
 GEVsOm7ToA4q0jhObATVajEw2or+tVKPm3uLgZZL9dW689X40OhkJgv1Xy+qSDGUOmnR
 BZiwrLw6YHQpYR/m2WV40Pu84W1S1m1zf1Q1A1qp5H2ePUUbxyeswn7hczDaSKOEi8Zs
 J9Eo57vF8WB5WFYJwNTJAjYSz7vwh6q5Pwod3jnSbK0iAWjBJvJIdew6VCWjBMXvNV5e
 lGjD2AaXVyvzPihaSb1KoBTP0R0jV7eQ7L9/fHxBYcStA/ElISp374BCfULwv/i8ZJEF
 jI5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797679153; x=1798283953;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
 b=yFVunpDx6Z7lZNOEONoBzuxmykufOB8ETwy3pnrfoIKYod7pCEEJWL07PznIi1SOia
 KItfOQgmYxMdtmukJ0E7v5A/TXrrAyWM1eGXlXQg5WsUIxIeNtgg7PdmZWUmIFpPFI3F
 jK3IzGLhQRajx/N9qDN4KA03agS1FV8zym2/kNIMEBZvf2t3W1nsRLYU7RYgItgZaq7u
 xWUDRYZQurL0KTgdKZAnq+azYzoMjG8nUHz+9qasdP+CIejyF2tv/f+hgewdtSYwGUWv
 keeBDPeEOKeDDC2HY5KyUC6CAfiyH/JHPOjbmr7Wr35kb+CDhJK3UiCNdfVt2hMG6iJR
 HyzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGaWdgAPqWbwfoF3R3zSrRY4MK2FpzFMFQfHjD4QNl+yIbOOxja7xzya2YmxlimrhQtoyZQuTrGo2I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF7YtrYbF8CW6vY/+M60lzB6AkkZ5Xlw8bmk1zLbLtDZT5IMVo0
 rG4B4AQePpoB33hqSg/LcIPQ9uwZF7gbDmsgD4SmghOW4f1wmYp5tGo2A8hGnvcOOWgdtiljm/r
 fte8ybsUsrWP2zX6eQp+jZvLINDlT9z+rUCQ10uZRy4AGUPwxrSagYLHRcYr0t4uwbT+ZOFw=
X-Gm-Gg: AZFdTZdHnZ8gXUMFiOPX22itZPQFry8HAlgeh6MMelHzGZt1ZQ0FYbAA5XiwzWoB4QJ
 nE9m6p9hJR6gLSUUewoh5hjTFXeMQ1UJ4gdKFXNkE5E+1l+ylpWWfaB5S+aJQ+WLSeIMK5UbXrZ
 Bihc8BjpPhc5UHc0fonMM2l6HgyCdHVJ+NCZibmV8gsfaNqntvdntJTWqjM5QZlGasDrZU/lAAd
 vhO3ZzlSnRRZfw1baBgF5oc/O+g0BCSWpnHObpBxf9tM6/7HU5u/q9k17pLJLp1nQ3d1DS5EbqT
 4Ho/pVF2UR8lDzzehwKKaYiLo42Ky9+OrF9LdMQ7PdW5BSTpYY8EdsJXIOkbgLszscZTUzQx8G5
 vRb5Ly5sVJ4hH0ba3Uf8GpOFTLZR2adtaAeyQRXa7YW0o1BQbz7mdYG9Q6MbLP+hfx7KtgfRc/D
 hLQwmre3FuYgSuatoiSW5FXuZyadJrqypdB7q1ohqcry/HO07VL5u4OjgCasO9Dy/bJdIp1U+5
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id
 af79cd13be357-951dc72b461mr242064785a.13.1797679152572; 
 Sat, 19 Dec 2026 03:19:12 -0800 (PST)
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id
 af79cd13be357-951dc72b461mr242056285a.13.1797679151923; 
 Sat, 19 Dec 2026 03:19:11 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e8d6842sm313327e87.6.2026.12.19.03.19.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:19:10 -0800 (PST)
Date: Sat, 19 Dec 2026 13:19:08 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
Message-ID: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5JWpKoEnmZhn
 SlujHH7D0WzU7Mhjgw9A3ZBIt51nZnEWPZ1ctb04uc6WusB6Vda7AbaTbvMhMEOKiEutSZU0EWJ
 h/jpbEmqaGpruLqrb/2gOGPJgYKxIocaKzQMJ7wH1mqnDYTC5L/yrFuvUERojGGlTu0hjfhhIcH
 rn/mOXumsiOQfhpzItDJcoyeO3+G/ZcH9UnT6vzBNNPTq3K/TOUSFPqOgH65j0fwm20Lc8xnvmg
 ntb1iZMZjaoHV4zP5rpWSKprZAC0oPyxdT3ELFko3TqqmfXLT2Nxrx7nSmL/hiKvudYONFlLZDA
 CICh0XP4Lat5F68766pe/FpyB4yIOgrLHPmzVp31xzYNh1+/dkV03HVUOHHBt4aQVVG/r7cCfat
 6bmUTvw0rZAOV/J5+3ASeKD8Ta3lb8VFDHMLMOmEhWpHwHNiM9DJlamsBASoKnUnay6aeo6ie+P
 hBO/0QKu02Wms5g9mPw==
X-Proofpoint-GUID: wGRrknZi0YBhPHNahf4m3GSeBMC6mh4c
X-Proofpoint-ORIG-GUID: wGRrknZi0YBhPHNahf4m3GSeBMC6mh4c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6oH1At034Ytl
 Q09yUniYn2q02W93VxUly+bthewGlrfsvUitBRNOySe2rkUC7poOgUPQwqKMyJa5LGlpiqcY7l+
 yak2uvJLoo+wGlTr65YT+LHEBwdf2hE=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266831 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=b6oOg5BEd1VyfTopL0gA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > Drivers can read the SoC ID from SMEM, but not its version, even though
> > some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
> 
> I believe 3.0 is pre-relase and we can drop this

I didn't really care about v1/v2, but I don't remember if v3.0 was
something used in wild or not.

-- 
With best wishes
Dmitry
