Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA9F606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UL6bsLjm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EF8210E169;
	Tue, 15 Dec 2026 11:58:20 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F23510E5E1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:58:09 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF7cukf3917746
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=zxMQPxaLN3xRtrROAQdusBD3
 75YsMEoV/6Osbmcvbg0=; b=ZuzikiOWEBNNg4gZsWbyDDJ7La9lPljnbye9/S1p
 W1of3V5tgo3ZBn+fE3YRe+FKCc+XcspG6hXlXoqks2hSqrOzalwa8MIVHyYUXsi2
 HJZK/5w77f5HEkZqlYTilC8Ukw4TnrlSKBzADOVmUGyueC/DM7+gnmQTXe0fjYwy
 eBJUpSCAXr16Efww9zE4tl34tEF16o+Uo1eMDyn7SK/IdWzptkCq7wssw6Q373xI
 IiN1UMSJzCErgF1sCqg/ySeewIFbFaboEH9Mu+EAgRogLkOzA3iWOsEieE8UDfI9
 dtYQCTPEXhGl49x1Ydef7kOi1iR8mJnGSTVJLD+OWIhgwA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgs6yb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:58:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5363763b556so10396771cf.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797335888; x=1797940688;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
 b=UL6bsLjmIkTF+m+QZOzQTnaTDKMnXlG6Ded/vJQSRbA7VEPUIK5MmTtPSOoEm7f/vc
 fC+4o4bRvsNzDS33ZjSFRZAU7r7OqSPcqTjBk5v6Fmc66zMioJweQfsX7uu47eiPLwZV
 Os+zRNgt3HB/DgSqtCK7owRgRBaPm0j4lFJWOa37VY3fihBzUjBHYaQNipMV930Az/dp
 +B5CqxmW2R0S/c29zhFW+wVIE1/KolRQELT+LXszKuQKcQ9v1br2yNjIvCjbavwQefJr
 2u6nDouJj84/Utp+6qeXiCPxX0dS+bX4Uh4zUxUKujJl5NzuKbLwqwBGzlinzH2+a3S5
 +a5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797335888; x=1797940688;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
 b=tuByLaHVCu+cBWxjtyDzWu8bQv7YnYISzbLvaMR4xh/9JefKGBmSRuJLYUc8iSJUr1
 HbFD3kZioRfJYL9ArJ2RmrPAgjPzNKVHUFUHY18jyQa+qDmoTcEQ1++vsJUq8ezHXnXc
 NBe0Sjmkw3k5/ahprFjlHSnRxEG9wm3IXdiauk9t6D85toumn5xuGWcsrENU6zxIvniZ
 AGKivj1/YCoJxiVBuPMvMRIxNN3gQs5VozWKTP/u3OrYT+rXtNG59tPm6z0tWKdLmJMI
 blUiQTLN2A1OULcxI8lfQQgyNk1KdTHH7pSKrPWa8k/6og+/As5WMRUIOwMti4h92Drp
 Jvuw==
X-Forwarded-Encrypted: i=1;
 AL+hErEOuNv7aA1GNZdF7BWvcETDcI2MNTkRHojLvPdAg3/6IzVxEzrR+uOGSab/5iEzxujpe5Flkn9keQ4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF2H/Sy5/RuhlBBq7LZuOBc9skdeCObCcX9Htx6VWPZy2mnmoyA
 YkHrzo1HR8muGMLMNHheZRrGJu/DXMTTgc4lO+y8dTzuaV48h2Nhj60ZkrNCIr9RaoMMVUpNPd2
 5CMoy9eTRQkIZLWMUS2DNJyFznGH+RTrqfmZMz119hXPqi1jojMYpklb9ONWS/GYDgRBdtV0=
X-Gm-Gg: AZFdTZdIDET38W4+1p/WkSEZWy47+EuXu+VMMZjKtjrmVam/e413ZfP5hrfk3Sd6pQ7
 6R/ELTlm27Y76kX1E9GatN5c+O5dxQKITfzlKSnZFS/YpqGxPYHawFt1mSmIfjzMDeGEIR99vs5
 uhjwrMh55H54oBD7/yZ/ABXzEODl9o8lfz5Nah+xpcqSYrUOe52G0hGEybK+Wq/p/MeT+QB27IP
 0mArlc7hQI4uc04LanvPyYnDR3dicQ+xhTVfhswl4riLXN2sltJX23sQ3Lkh6UJPVZlv/X9gG7d
 Kv672qELsOg0411nkW9E+moYe/CfE7Y09qynLfMaMdfT7e1nJo2kPfAxNVrZTgjsHuW+P5PO+cm
 yDV9yStH9U7ELIL6uvUIhlDwrYmea8HIBVLJ9iGxhXvIMS8BdkpCzJj80YPX+U5IbLNOBVYMBMg
 ==
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id
 d75a77b69052e-55eab4d1f0amr159503901cf.3.1797335887727; 
 Tue, 15 Dec 2026 03:58:07 -0800 (PST)
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id
 d75a77b69052e-55eab4d1f0amr159503061cf.3.1797335887092; 
 Tue, 15 Dec 2026 03:58:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95ae5fe0esm3295644f8f.2.2026.12.15.03.58.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:58:06 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Krishna Manikandan <quic_mkrishn@quicinc.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>,
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
 David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: generalmobile-shamrock: new
 device
Message-ID: <sl5vcu5qbw5h3vouacwvi7fdcx4eeuz32h63zrmahppyetqokz@6z3htns6eu4a>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Proofpoint-GUID: yma7KAYZjSng2pIp1Jn4kHnPhhdsD9zy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXy6d78UqvwowP
 DJOpEMOVzPgCLO++q8axALlTIy38CyLD/u+ROseq/87SGCU5MNEUSkCldP9rKp1BwqqOpIEhY9p
 HPpAdyhHz3do92h+CQZwa9pXtMfnjzI=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b212b50 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NCdQflJRAAAA:20 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=gPgdecO3v_1KJYKv7AYA:9
 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX4h+DGKvylTnr
 GrG8IrxkIM21ezmNfj7OlGhd/fcbcOjY06SrLWTb92Wq6mYqPwSdhYUf4PpwCq7714qrdUo807w
 M9kAU0Vw39+ud+ZNGZAd9Yx8VJgNBz+gMampdeiuxWPiCVkXmg8/dMWHvUqNz0pZjrDtMT/zY/I
 fznQdyTjfacZCiSJfIrph0fSxTmS51ZpOvtwl7yMtv7Oo9ixx+fX62diGo7uveJ+ID5VE+Z+30G
 zkoJ+jLOt6kH2ksMz6jpDzZOvJTGF8RQwGAUIYagd6a2PP51D2PMVFSrTI/r2yRMj2IR2g1vH8S
 mcM61HFoZWeBmOizCdXPnKsh1a/7sWWF4cOyCt1+Jc2wCOXOY+L0aA62XDHSYe2RY0MjbTWa4yi
 RIr7QfpYk4O0aoKgwMbrvEHv74AZYEt3BiI8M70NIl5Umi5crjIsmyTGAWqZhw+mRWl4q1+W8Li
 9p7Cu/+s4IPwVHD8Qig==
X-Proofpoint-ORIG-GUID: yma7KAYZjSng2pIp1Jn4kHnPhhdsD9zy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-01 22:43:50, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add General Mobile Shamrock (GM 5 Plus). Shamrock is designed
> similar to L9300. Downstream reference is [1].
> 
> [1] https://github.com/Asderdd/android_kernel_generalmobile_shamrock/blob/cm-14.1/arch/arm/boot/dts/qcom/msm8952-l9300.dtsi
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>

I'd change the Subject line to something like:

arm64: dts: qcom: msm8952: Add General Mobile Shamrock
