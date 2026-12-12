Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4419606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RG7pKIh8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6Q4CFCF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24D4310F155;
	Sat, 12 Dec 2026 23:19:05 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FD8D10F133
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:36 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaGfj3859545
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=; b=RG7pKIh87YwZuvnu
 Yx8thWxP3HBjD4NAWFUwitlUNIeGrqddMQ0LbNqIXRQAAF5KS+4Y9HiLmT4U1hNh
 j/2vEWFCk7hBHBFehh2pvEVUMTxVOKUXo+qZFWejfB3m2j7o5lmwDvJ+u8n/lvEp
 UzVEP+CpXAikxlAJ3L6c1C2uR4P+5cuad96cuyhfvnFzWEHfZUqB0vgqPYkc1eAY
 c0nl2uaixX98squfKptuKqiRGxjExSupwkfJuVNjBExq0DZck0lBl6O0K7xGFdmU
 sM9GYtVb9o6oKTsq3VBTXQNQfUsCV/WprubI9GkRIZmpHip9PTXVb7RtbGsj/8Vz
 lLdr1g==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kk7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:35 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921e1950a0dso35003756d6.2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117515; x=1797722315;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
 b=h6Q4CFCFwGXPb+ccWvmlNuhzcysugraqVw+7oR2gnXtL4XBgQB/FXhsYSGQkM4lmd9
 2Xm64KnRlFv4QGSmRalyigJF4UHWmhqoBHv95/jNDGu1WS2U7ZBdr1+lK8F8mDYShI9y
 HN6Crp8sglEkzKq45Dov1od+o50ZWIKSmgXDNOF48V8G+bftQTxRiv5xoRlvQcofiDBE
 IaAC/SgkHzkdL0asE3C3AInrMwAv46fVFPu+TVX4w68DBrAGnmY180rx1Zzy/DK4q95S
 Qhc2v3ZOdW3BmHFICYx8UDOABgcf1hV4LrKCZDJX9dIBrM0cyj4TJn+zk/2mJ6bII7yD
 9Rrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117515; x=1797722315;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
 b=H3RzmcKMH7MUb3NrMmzngESBa/0gpccQ2cSVlFvskMSSMPdjbTWILCZKSqGSWziwdc
 gFj6NtAqvMC11GhEPa2OkfNYR+lkh6oIf9R8x8axY/uGHyYINEviSy3JXdihCvRYjMLz
 F/KLzIWOP2DBaw0TJaVkr9ZfIsCOABRdFWEid9lb5EeMgIy6su39WKHr4UgzlYFZSywF
 WfYuyXTQYTC01qtPI/ZRjO5UcRVGJCeOP0/HPNZ+9O/qh6aZGdsB+4Xxib6EPuntUkE6
 x81L9qC5GyidjHOXu+fJ2K6UlaPe3W5v0Md6fej5Mk8qhMu3ZRaJkC0xyucbt1XVZKTY
 EZ5w==
X-Forwarded-Encrypted: i=1;
 AL+hErFsQsDYeP2BlLiTa3nzWgTXc7ydBkPs0HdB7K3jdga/+fi45enHQ1ci9/cD5YPjwZGOVZs/CpIxpx8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+2TXUAux6MV6tNpLCl4U4KtSFjM7jd+IvIrveDuyqz4cOxca3K
 1R+QsKlofZJcmHzwemZm00kOuLPUvElcekg3bu3U08GbVdvRQn7z2RKc5xvVBa8gXj/DDUXzhaF
 9DSXnAPIpS8AqiwyO57QPKNKBx/JZqU8PQq2Yo9tIGJZbK0NummWNMXopx699FKHRl9R4wKs=
X-Gm-Gg: AZFdTZcB1aBitojNaUz8l7wm1jxJhDx8PXqrS2ewuNDtzYn1Q9CDkaUaoIblzBl+nqS
 mkWElMgiJExzvp9fpfvNIoe+ligS8hqRs4jtsROpWC9vnVGqv68d5jGUiIbHqiGJ78fQx9rXUEM
 Un3MoMiJZ3twhxbh44Af/eGGNhTbRK0x12O32ve4r+GVyu1UVk3w1X8IH4hCABGDAdzSB5fAnJe
 eljVxcAWpfJD5wVF2LtWJ01s8kcQMPj8TeYmlDU/bC5D4icQuhZ0HbQLDGoDxPEQMOHD0x19cvV
 tBv2/tyF9XNwqbucpqqYJVMmrq/Z3eYshWb7pFsvJm3LvfoYnJ9LF7gyf7S1KuFbOU5HFMC7+ea
 M+DfmNYKLTEd9NvWN0dudYfW9wpkmhoS59Qea2WJJ7WPh8SUfz2Eyd/sWHdJDz5Ut1oP214HBN6
 bJNdGgzNVNlNWMXgiXSM6+RrbpqyNtCH+lo78hoiQbJ5//iW6EVDzWcyeC+ORAWA==
X-Received: by 2002:a05:622a:44f:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55ea9dd1edfmr42955341cf.63.1797117514648; 
 Sat, 12 Dec 2026 15:18:34 -0800 (PST)
X-Received: by 2002:a05:622a:44f:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55ea9dd1edfmr42954871cf.63.1797117514155; 
 Sat, 12 Dec 2026 15:18:34 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Krishna Manikandan <quic_mkrishn@quicinc.com>,
 Abel Vesa <abelvesa@kernel.org>,
 Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Del Regno <angelogioacchino.delregno@somainline.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Danila Tikhonov <danila@mainlining.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] drm/msm/dpu: Add INT2 GDSC power domain support
 for Kaanapali
Date: Sun, 13 Dec 2026 01:17:47 +0200
Message-ID: <179711279301.3092400.18116743608168759784.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
References: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwIp8yHLyI0bB
 zsVFJcc4ODTGHvmrEDCB5UsifEbrOEVrKYJNA/vhrMryKZW/Djd9UiHRRiL86t10EEmBnKApzn1
 1O/l6OTJuBCd3bRi10jPgrKGeb1u1+Vfugo6B4CML1quo5+cR+ALotTh7UB7WOTf/dg5z1dvrry
 nGXMB5BX+VMFK581vnUUnmArx20hRMQEvEO39n5Pu3T4GrNIf7EpzS1CC+xr3ULlZ2IiqZrcEW+
 wE25Y+/HgcUNoesRFhA4dsZAdxC452fGXgl6wJVMoVQRUTr7hAps9Ly1K32JlJbb1sdEEtSSPjP
 Ofk58qoEOb+1JH1CJjeUHdRI9J3RW0asfcg6as9JdhEo1LBzbwmy63NoHqIa4uaccm29BP7y03V
 2Ok/FJKAe5pyN2oGy4naXZ6pfTI/lgvGz+U66v3PLKRp7kSTWYP6n/2ssMQrpPUJzFJw45JT99k
 IhrlqM/AZjv+cimzchw==
X-Proofpoint-ORIG-GUID: z_Da1o1ICTk_nYsHMrifqXQ0tKJBSJZ4
X-Proofpoint-GUID: z_Da1o1ICTk_nYsHMrifqXQ0tKJBSJZ4
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd64b cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=flRCj2FG5nblvy4CfYYA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5BXmKZQ0wYGb
 zVPloUrHOsdclwAYuMribbgjJiykOD3OY9DKtUlfdogvhCOYhMM1uGSTwCfqAOb9ICSx6TxO1Xh
 Hu2UlijxzdTTSpZxZL49wNS+25czW88=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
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

On Fri, 13 Nov 2026 16:28:50 +0800, Yongxing Mou wrote:
> Kaanapali (SM8850) has an additional INT2 GDSC that powers a
> subset of DPU source pipes (VIG2/VIG3/DMA5). Without enabling
> it, those pipes remain inaccessible.
> 
> This series describes CORE and INT2 as the DPU power domains,
> updates the DT bindings accordingly, and explicitly attaches both
> domains in the DPU driver. DPU performance-state votes on CORE
> are propagated through the genpd hierarchy to MMCX.
> 
> [...]

Applied to msm-next, thanks!

[1/3] dt-bindings: display: msm: Add INT2 GDSC to Kaanapali DPU
      https://gitlab.freedesktop.org/lumag/msm/-/commit/1c51cd5b7e5e
[2/3] drm/msm/dpu: Attach CORE and INT2 power domains on Kaanapali
      https://gitlab.freedesktop.org/lumag/msm/-/commit/0b210f7b6820

Best regards,
-- 
With best wishes
Dmitry


