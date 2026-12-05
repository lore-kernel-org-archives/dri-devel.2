Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D24F606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 05:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ml0IaCPH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B6FB89317;
	Sat,  5 Dec 2026 05:37:09 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9F0B89317
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 05:36:57 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B55Fti7555075
 for <dri-devel@lists.freedesktop.org>; Sat, 5 Dec 2026 05:36:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=; b=Gu4Jzb3UX/0jStvm
 2r4BnlhZlWjv/Sqp+lcKJbYXUu6+lsNPDxzGH/h05aaIn9F3q/PO+8W6nbPJjbkX
 /pzr8HxHK4LBm8CDAFRrVme+HVog/fERWpiZDxKVZsXwIxKpNGqbr4Ozl26+eUvv
 rsHZsnQych8W9NuQYTz6txnK10I0jn/7vaY/Iipr+EOtAWV1xI5EcLTgR0g174bE
 39hTKlSteOtISrJxDvBfVrku4i+9czkR5hmhQZrvSlRek9Tx99yZkGRnyEfutA3K
 ICDS6Z+FCrfaod3fcOYKoTOym5QPJw/PbLqDOMUscAOzMU2C227DCeEVPJ3hNZ0s
 CV6GDA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtg3yh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 05:36:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f02c63901aso14774475ad.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 21:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796449016; x=1797053816;
 darn=lists.freedesktop.org; 
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
 b=Ml0IaCPH8AHpH4hwEYQaw9lmPfBubkVrMyWyD7uFBEHuCBYuUQ6ipujMMkQUwL0uWh
 n77C2elr/9BnQo96m51VkII5aNrJ3R75657uzi/wjoxott87156YmvoFMpq39hFBlE8C
 KOEHJ3VhmldA5YxWctw0NyW6SjoZDN5nW00etVqUpnLgxfIjH9IC1+Y6ypMinrEkgTI8
 1vNjLmRxvXLMONY8h2ua76YjKAqWJUSDYVRXkGfkQp9h9VOXtzfqic45rLBE440Ukw/9
 U19FcEzm+d+jaTsebG5UMfNbyRzinkB4vlv23OEe25qMnV9UQhlctsoHSt2/afmUwX03
 bTww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796449016; x=1797053816;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
 b=cGqSPwEL7c8POZVJS83euxcNJr987a99Y31L/Z4niGrp+z4BXZaUeZPTPpi/s4nHCE
 Tigw9UIWwMgb7v3plcBXPOW42GK6hiP63TsMO9H3QG1bffFX9RIOtd13JAFvJH+noVAg
 haBtvxVnlECK0/BaywBl2HYMBwAB2QXZXjHZZvFkj75VFqerXczMpmS7cyzoSoUq6f46
 dOeZeBWJSAXfTH9schBPk9Aanh4TS+nxbezeIYyeoXEb4o33SyFZHVZURC3GpbWPTahc
 HkWmi3c79mJNBwko71Ii+Iua2sbzrFvNvLGqv2Z9MDx8oxjHEmdknW7y81lAW7CYh1gc
 g+6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFPONlyk2K8eGJnbL6FkgdjLK2H0VOvjGYRTdkjhrKT1gi39AjgQAM6LagbrwE0L9B4BlweQ9NgET4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFBJxy2hZgjccYomZ9xQ2eOgeuAW9te3Md7j+61gj+/sgkzQnwK
 Mf697pr+xAqFAn6p1yMuSG/T8cmBzVja6fV05GeXl03G+ZyqTYxet7BQfXlUeDrfZltHBi0akHR
 LNFHJ8273Aixr/Bzv1E8tiw8k7AYRiIjF9Q5Al23F94zL6unQ3c24o782mjV03UTkLJAbIeY=
X-Gm-Gg: AZFdTZdoeueqYmkgg18J/GdwTfWC+UgD8Oq1r0nWbPtuey8LDEd71X5B440RsO0yaAM
 qKsd1bSi0O0t2EMIt4ZQZwOouOIQPm69Ve7jUbQNz6AVT6MK+ZIKRxMQ+hEqyaLBSo47SQ/In4C
 DtJDr1mAmeHwrlxBvKFkl7fh4KYjzQ/M+93lneb191DbBo5qwNlxrCbUJkFSHIyOUKEBFNSEpad
 BkxdNpZDuNNY0XEKwkMTbW6hqLAxXCNNZsekO+cyeS9Ug+xfc3irb6BioHsRMCFjv8P7v9Y3Ids
 Hcn8yLZRSOTtBz6EXwRi6mggWiuNWDCbZ53XKjfrs1zhNRWowYHwFIAqyycOejde+ggn/pqbWHw
 /uGkE44EHK+NzFqmLAf+TwT0s6IWV+y6EslTtU2ywP9fF1nfnzYprszgcC3yNugP9IxM/0/2lZs
 L4a8UEv4y4xw==
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id
 d9443c01a7336-2f1ba1b4b9dmr37011055ad.39.1796449015496; 
 Fri, 04 Dec 2026 21:36:55 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id
 d9443c01a7336-2f1ba1b4b9dmr37010475ad.39.1796449014619; 
 Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Received: from localhost ([120.244.9.50]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7962452sm22713765ad.60.2026.12.04.21.36.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:49 -0500
Message-ID: <0631148803151ec032f09542477758ec.guodong.xu@oss.qualcomm.com>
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
 James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
In-Reply-To: <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfX9IAZt9Zqxkz/
 z9czIc4gVXfgJi0h4wuhm5Maw4zZfu94wZHTeykJl+3zQEsgsDPxHFi4TPpgnjvNNXWytxfy3l0
 313d9FnhrqeTzrjWox/gwuunySpWG7ZsqpkwdwUfLp9VftNksyVotIt28k7p4UvlGwvYoipIt0a
 W5bZvUdnKHsfL0fywj6ImhUkGhp4Gs/1Aj95X4TYi0d+AGGSd5mGCOtNIkZyQJVZXVpX8dBF9IJ
 HkBRAMOjo8l34UFZzbSAMsaHXShLR2ke2J5uoDrGFmOBEl8aqjaJZ+aaGHkN9zNh8EHs9ipQ5u7
 JKq4Qme9+nc9yIJYZ057WOpIqhZNHacjkJ1k3MuMEbu9iyNPSyer1prg1CMKPiW8zKIUnaPCHaR
 HlC/KDnv8KFDJOdj/vloyPEGhHxFmW8KOP1DknH7RvyY83gpZXz9jKHBBlvg82j0ZVOL/vLMj4G
 KNkQDvHV6tF+SDVW+Fg==
X-Proofpoint-GUID: N7QrRMMFMafrjBpxwDcioWMqpvdcxnIU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfXwcqCS8f+xQc2
 soJpQmlpAygJxZQc0siWyKgR8GF2FctlYjtm+wpZJc7n1up9gW+hjUJN0I74b7qcY2uW7rljwA7
 iZZn+WbblmbWGyst1KAFThy+bHZNYpE=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b13a2f8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=5S3CA2cioSLLhwxDJU8A:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: N7QrRMMFMafrjBpxwDcioWMqpvdcxnIU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050022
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

Hi Cody,

On Sun, 29 Nov 2026 20:32:17 +0800, Cody Kang wrote:
[...]
> +static int k3_inno_dp_phy_power_on(struct phy *phy)
[...]
> +	/* The pixel PLL may only be started once the MPLL has locked. */
> +	ret = k3_inno_dp_phy_wait_mpll_lock(p);
> +	if (ret) {
> +		dev_err(p->dev,
> +			"DP PHY core PLL not locked, pixel PLL not started\n");
> +		goto err_power_down;
> +	}
> +
> +	ret = regmap_write_bits(p->regmap, DPTX_ANA_PREPLL,
> +				DPTX_ANA_PREPLL_PD, 0);
> +	if (ret)
> +		return ret;

The error path above goes to err_power_down. I see no good reason why
this one returns directly.

[...]
> +static int k3_inno_dp_phy_exit(struct phy *phy)
> +{
> +	struct k3_inno_dp_phy *p = phy_get_drvdata(phy);
> +	struct regmap *rm = p->regmap;
> +
> +	regmap_write_bits(rm, DPTX_PHY_CTRL, DPTX_PHY_CTRL_XMIT_EN, 0);
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D3, 0));
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D3, 0));

Why not take the same approach as when you init these lanes? Instead
of turning them off one by one, turn them off in a batch, e.g.:

	regmap_clear_bits(rm, DPTX_ANA_TX_ENABLE,
			  DPTX_ANA_TX_EN_LDO_D3 | DPTX_ANA_TX_EN_LDO_D2 |
			  DPTX_ANA_TX_EN_LDO_D1 | DPTX_ANA_TX_EN_LDO_D0 |
			  DPTX_ANA_TX_EN_DRV_D3 | DPTX_ANA_TX_EN_DRV_D2 |
			  DPTX_ANA_TX_EN_DRV_D1 | DPTX_ANA_TX_EN_DRV_D0);

Guodong
