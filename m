Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F7F606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pR8CLasY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g32EgFND
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E73510E535;
	Mon, 14 Dec 2026 11:58:40 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8FDB10F550
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:58:29 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHLv53307677
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:58:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=; b=pR8CLasY05eaX7CA
 n7zFhsPcZbpuTkfyTT8NQd3UbswohXBwy6bmyCK2H2NXVSo6jL7XxsoSXYqmXlF9
 IXHGSjD3+tAXXJ9WoanbjcSQdoExfu6LaYJtBoCII9UT2/ztU8PIuezk/+u8+3Rd
 ZGHmZaC1CcCg/3rXXF83eqrnXMs+Cwv6IXFOTwFppbk6wGr8vXl/4LZF1ZvZMcYw
 TjGkGtLvZuV/r43zwOkobvbigUhrx1vva1pUy7ouuVJC2FM6sLU9XPFrNaTEUS2J
 xosmN4WJWab17Bp69mb2qRwXcWJKmTsOiel4dJmVhmKW3H6ncvRcSQJnf44982AK
 pR9V1g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98p4k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:58:29 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55ea8072fc6so8177871cf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797249508; x=1797854308;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
 b=g32EgFNDrwHdp+dlHr0Wp8QM+n/OKCY26ldKvPX7yX4fM4PAFi4rAefmLkVh2awE+v
 vsMYqZDBTL+XgCOLzjS7eT0EzRPk8ugdg1vJS4WUcE41zN9oFwIjHvee9bqaY84HKuHr
 gCA8CtUYoDPkrkCMqJX2vzd7sAgD3U4AVqIIm0b0l4AS+eX5dPm/0xkAxBCetNPOnehv
 5DESFBkZ5Xu71QT/mVlJqgjPe2mUwac/k/1wVTqY4/N11q4lHsPoHgvSxx/rFjUvHdjx
 gwGSSU7cctf7Ir27/fYQgleCJqU++y3BbHsjcPRmzR3Vxz0Jl2WscjnuwchOhzpfICaN
 nOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249508; x=1797854308;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
 b=m1L338HBgBXWWH0vb2bseb3w/1Z7vuFJFJGUkA7DISt3RwJ/GYFHwlPUsep6IE8kpW
 sJCcQ22l1PqgxzZUv/3e6+AhulxrvDi2HHRJXvZQRxY8kaUlkVG4L+dOv1xYWmbR838t
 vQzX0da3ng5jqVAapbEkII61GkVIO2qO1qOYrwCkh5MDfsQJqD86RLtMFcTz5N5VYfiD
 Y35YosRg10sXNUagi5vfAtKpoXfgzJBc62dqBy2Xv08fPmNaf3TJVfZTpi//JT24r3Sg
 +RJ+z+Rki4mUKgjwjzOyyRa3QCThZnc5Ecr9MAd/Gd2Acc8B9d5DWjDnh164Sd4vldnc
 OPhA==
X-Forwarded-Encrypted: i=1;
 AL+hErGd11FLPJauptaFHN+QsYNNP4cJttT7vSSFp5QprDTEUsk0NPowxxENIAJagkZWPAHVyi3KOKHpxZw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+kQGCCUHqy8hJjxiBwYOsnvNoMddKh0b18c7EC55+vFbFFuX+Q
 XWE6MGbIWPQIYu5AT9avip2ogf6MhGFuLL31R+h3XWp+eDIirb+ATeAN0gmhHk65jK/Z4mjaHfP
 4K+s8gRmdyZThg7gPDu7UDLZspO5CJ//a4DzTo/UzSuFmK5IyC9OQX5MGLj6LDG3dZu9ZL3w=
X-Gm-Gg: AZFdTZep2oAkO9azGSR2ZwhJ5iOfENlSMRm3eYDzmWJGKtdkVMb+ftiVRhE4n1DJYVY
 sMs5sY6NBMJlyGP4TSsqf6nlcFra0PWRx/Yb5d0/dIcOMmymK/DMcu68urkpS9bnJh9LwTDDSgc
 0b+/ews62BneiELRJFs02B0VY+FyaHxhDvk/39eT+0cFj7M+u47Y+BYwhuHliuDNoYqlTGHn2uw
 YUAMcwu+OVPbmV03Catjbgo0znOYvKRi7o1aqomCNrCWn9HDRQ5MR8hlpLPT1PUhZqjP34N9T0K
 7YpkkL0MNxDXU69PzGQahtmby9+xjwN+bbtfFbefDeYB7MET1wcEQ5mM15mX/r+5inC67EO4YXg
 UpS3E2VNtsfdXxnlHoAtSIAFKKtRl3zw+5TvEWt16tsv+K3rj5OhfXeEoPmCn7UNbT93528k=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id
 d75a77b69052e-55e9fb7b48bmr201165571cf.0.1797249508073; 
 Mon, 14 Dec 2026 03:58:28 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id
 d75a77b69052e-55e9fb7b48bmr201165301cf.0.1797249507622; 
 Mon, 14 Dec 2026 03:58:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017fcf37sm168898466b.69.2026.12.14.03.58.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 03:58:26 -0800 (PST)
Message-ID: <b70d4ff8-e36f-4d3f-b046-4f0ab5ddb727@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:58:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] arm64: dts: qcom: sm8350: Add the GPU speed bins
To: me@fromdisposition.org, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
References: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
 <20261105-b4-sm8350-gpu-v1-5-a7175cdd6512@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-b4-sm8350-gpu-v1-5-a7175cdd6512@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fd9e5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=pS0r9Tm17MFKybt1PrgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-GUID: kW6fBOueY_EQaC9TvKQNzwK0ljREscS0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX1F+plH31mkmz
 iWsih0DIiila8y5oOaqPM18mUt3BkaEIeRMerYA61xSjVpSsmalsYWxheqcaa2OIw/9u2Ydr4qY
 EccMy1a5e77Ual3rOK8SPsOBp6J8NYkxXTZ6bA9JYDaDW2ytV62u+3IDWa8GREBlsifZWPDwBPg
 FTGfbJ1VolLylXBjb2V4ot7JdMlxvWNmtBhKFhcZmjlbd2Lz7zMjJbSZyJ5LhVmjbdvZXXWcPRg
 RLaO/dJxLXRtjoqsq8Fa1xYzR7GJTUpfQ6YpvLDtfKP+4g05JbTtTcplPTQ+V44FR7ajURZw/ja
 EU3FhN7T9TzLrU1EPSm452CTDXrx1z/dL1OoYTmwzgXnxndRdqTTZv/FAqwCVbRbdcfNqpuQGB3
 QbcoVl4IE6qfyXDHG+3WS4OGAN6wC5DubRVoahCMzNFCFcScBPdY7fg3ShWm82YWxY4G1N9ERx9
 9bgfLAcDZZMEFTCcY8g==
X-Proofpoint-ORIG-GUID: kW6fBOueY_EQaC9TvKQNzwK0ljREscS0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXxA6nn+t9Mk9h
 TQiUW+gpZFYe5xm5XJGf6XmW0KciTtbcOav/XmGdrKpCRUmnzF7u+VToCyjhSOHenu4Fy1if1KB
 H3tZE0EDTUgAoL6bqmhWu5rJx/pTLLo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140047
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/5/26 2:30 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> Today every SM8350 runs its GPU up to 840 MHz, including the parts that
> are validated only up to 738 MHz, and no part gets the 900 MHz level the
> best bin supports.
> 
> Describe the QFPROM with the GPU speed bin cell, as sm8250.dtsi does,
> let the GPU read it and mark each OPP with the bins that support it:
> 
>   900 MHz            bin 1 (new OPP, same bandwidth as 840 MHz)
>   840, 778 MHz       bins 0 and 1
>   738 MHz and below  all bins
> 
> Drop the note about downstream binning above the OPP table, which this
> replaces.
> 
> Reading the whole nvmem file needs the SM8350 keepout regions in the
> qfprom driver; without them it resets the SoC.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
