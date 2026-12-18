Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD52606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A18BCt1S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UwVbtxje
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FAFC11370D;
	Fri, 18 Dec 2026 14:03:33 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B48DD113715
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:03:21 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBftnO2075176
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:03:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=EYFBaMEA04RLL9sTgaKhulsr
 QVd4DpbxaogQd6dR1cY=; b=A18BCt1Sob4w8kGfM7rbsy4/yPuKZlPMg0EFOZK+
 ewI6Zs7PDd/r/gVUxxlQeOm0MVbYioOW+V1vNaE1fcBHZ/xsheIc/CLH6OoPElIj
 5vR6qcRo3FGMNIRekGTCaE9YtHX97q6rsTgY9k6yjCdb+TY0xZJK4yctEKU0zNRJ
 GHnEMKnsBsJUWQYYJxkCWLE2jgNVow9m8FgbfhF5r3aiYIHKS7Yf3pVwbjf3fo92
 zniGj542K7B+enl3HWR6EDsi9jMGYywjoH3KA43QGPABzE/SBcEORmC4H44IvYi1
 TzpVN3/K7vXUFzA3VfhkLKfSv5ARtzCR5/Ze5ytrEu9UuA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5anqq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:03:21 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7db0d4cd685so1452194137.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797602600; x=1798207400;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
 b=UwVbtxjesl7czR8EjDixCo8lD2ix+0su0tW75HT/TDxOZ7GczohykgfhsQrKJn18Jo
 /zF5nXUW3klUWJrYc2GSjxd7iJ629APB5TIuaaTtp876T6fK4obFAKnFGkIXB/pBx3LF
 1BRmBbsSsgobH9dbbJjaUXGlR4pR81q0J7orsUwUdj2RPv/YOHQsfQ6tUWYrfrfMtOBL
 ZBWnzEk8ttygGn/7X/o1nkkC8I85LqdiBNtqfddqfwJVWVcnRguwoCXHYThWhr6t33Lz
 pF2RtqUsh6UyowBXNrx/DAW4E1K+IjZUz+HajthyZN7784v/DvpI4munmoetrUL1QWV0
 Irmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602600; x=1798207400;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
 b=VwgVAaGLEPmNhmMa/rw+TvlSquAVPIqb5/mD5BmGytbL9x78b2U3JJQr1HCbriXSIG
 RCoFRYkJnYPF/kdx5CI8gX+nD2DgwtovL0n3y3WfIKqI91rtgMB1rc/vyIMGGBoDkjpB
 dVYVvMmJRgNwvYQRqDoJKavF9yo8euGqUNrRYKGor6zeIS6yxzVprrmd/B0bFyZz9GPp
 wm8+XvEmEPoPRDjRo8ACGFZmsj9MGV4ktT9sRoO9e70p2Yy3pOK9gLjdCh2zv/C02Sl9
 HTUyWNar56FL5Cy6OjJSFUglqVEikgRI/yUwxkKqzvAEbW+7eXJigwTOEb5rzheSo9qV
 yD/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGTV5unlRVww6pW/kKe6HwUJ2g/OaCrgDx8tzKXEV2ceZ8yHlW9b7IuOwGea7zb442RU2mbVbxSFrg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGwx2VHR6xTRTQxgk3zXZRkFiWEff7yOo5Ini4FtMLFcYnwt5Ge
 3BcupqzcWrd/Ky4eEDTx4QoWTDdcCD+S4MSsHpM8XzP/aUwMefvIw4aCkphF+oW7uxWjYiQ1/bN
 R7blfkDtZ+DUopARyVSykw0+ZsGOnbpNHXig4NpBwNMFnNMjIN77yY8W3M/bHRZx24vnknIC/jU
 RoL7Q=
X-Gm-Gg: AZFdTZeOVnpBcaKXEskDqzh0JNvs9LMcLLnbqJuGcwKPL5qTJFZBZl3ue05QBzVYsl4
 q//d3/zAWiitakjjY1IZbXep2lUmzUkMjtWSzZMJdbjtgtIedqq7Yml9xICeWkuj9wPYp8XzahA
 Y46sBEKBZBktEsYIeAR62bRhYaonJ+oos2dpFRlhJIKc3MjnZhkboQBydOfUeIwW0s7uos4JGhg
 D/+yVAaaHsv+b2l+2EIorcBqDJy4b8t27DO05fQttPGzZcQ5sclelxakYoLFXBMD1Q58d2sJfQN
 f86ck6qe5sOFPy/ZSWmwnHrMpoZu5ppfYC6YD7d+kCqGGMXp8PSqYjrSFwwaHSxN5+tVG7Pp2R2
 F/CYeP9bqSMRmDOTJSqzJnBI2oSBqbodY2qQgjUiQEg0IAWEgYAKqZzlGQtJYK277gyxsyHNBx6
 SusgXxE4vscerC+vLYvkvoTCiTJ6qy3QeZJttodEKPvKCBvo+Gi/Kf8rdmFmLiQOgdeXY6m5hv
X-Received: by 2002:a05:6102:549f:b0:7d0:b125:79b2 with SMTP id
 ada2fe7eead31-7dd6c084718mr2681063137.1.1797602600069; 
 Fri, 18 Dec 2026 06:03:20 -0800 (PST)
X-Received: by 2002:a05:6102:549f:b0:7d0:b125:79b2 with SMTP id
 ada2fe7eead31-7dd6c084718mr2680988137.1.1797602599115; 
 Fri, 18 Dec 2026 06:03:19 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5403f204fsm2424369e87.14.2026.12.18.06.03.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:03:18 -0800 (PST)
Date: Fri, 18 Dec 2026 16:03:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org,
 neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
Message-ID: <hicyum2l4nmdqgi4jhur7kwwp3fvoyjdj46s2sinqbohrhjigb@nixi7i66evby>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
 <sashiko-outbox-277762@kernel.org>
 <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX2emlD0YGAMoW
 RyIklY1g22neSHIHGt51UpyvLloVlXh03WgJo7I40U9oZa9VH5MFZfOXg7z6LwT7xVl8UCK2ci9
 /Z5M+8F1y9w3C1FMVWbm3U5K/yCwcvYIRFE3VaYPmHB+43teMurIMdNbjbH+tR5dEomAYhfwkcZ
 dU1InCZJguzNCRu6xgrpDfCKRFfMJulDy3qAO/yD/wJy6NWAjdhIqXLyApM6qgZTwAuNvfZJUaS
 M++joS+ySGqXotg6M+JkIwksL9/R3bqw+uprBXe3QQ8ShpSAlkaTrsM3EjQqeBanT+8mvQSW/lw
 O1h/mDdI6YXJTuzy6X68ksVpdhD9/2wUMGlVGu1vACBoyAZ8E9edZMQIR8QJIV9pAICHMBcm77d
 17KgrfiElHYxaYmSfHr+RUaOqYNr9dDxZtickfi2FsdhACf/KdSHPU2g2ew07s8VvXwzLBYhxa2
 A7MDfA1VvKv5P1WmTnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX7dpw4EPl2aKb
 705ocb/mVtDE7U0v/bB4t4MVqm8L+L6manKis50hUgdrm2E7JGsbQf1v2D5YODWPjDkNDGCXmO/
 B29lGHnpE3VCrC4Ej6iFpENq1KN2scI=
X-Proofpoint-ORIG-GUID: iX3irpNFyxxXdPHppD4p6g-qDg7wpIJI
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b253d29 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=L08H_ryFlcvnD9dysYQA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: iX3irpNFyxxXdPHppD4p6g-qDg7wpIJI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055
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

On Fri, Dec 18, 2026 at 06:55:26PM +0530, Nabige Aala wrote:
> 
> On 12/18/2026 6:51 PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
> >    in commit log
> > --
> > 
> > commit bce373502b4fdc78ed508e2029c78b12507c0e67
> > Author: Nabige Aala <nabige.aala@oss.qualcomm.com>
> > 
> > dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
> > 
> > This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
> > devicetree binding.
> > 
> > > Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> > > differences against SM8750 (v12.0):
> > >   - Added additional DSPP blocks
> > >   - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
> > >   - Added one more DP
> > [Severity: Low]
> > Is the SM8750 interface comparison accurate?
> > 
> > sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
> > only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
> > remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
> > INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.
> As per the Pakala DPU block diagram, INTF_5 is present.

Which means you have a catalog file to fix.

> > 

-- 
With best wishes
Dmitry
