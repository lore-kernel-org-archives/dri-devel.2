Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB9F606A33B
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fwZWorKl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 402B710E86E;
	Tue, 15 Dec 2026 09:47:13 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E8A010FD05
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:47:01 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF5XtEE4029508
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:47:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=; b=MSRCJ0qyZmPy+DSu
 oj5kpeENZGagHjPhDJAPPavRkU9TuMMz0KhaGRHHKgMjS01im7ZkzAxR2sE5K3rI
 n3HcPhpHMLqc2rTePGWmbT8IBSN88o2mvyolUp09mryfsa1jRw0GTEgWF0qnI+y6
 OloLpQVav6FMhFGwbGkNMbtZAIHV6EwbG8VBf4B5SV42xA8PZWj9vMeV8xVaeTcH
 ac+pg3Bywyup7soR4414IvWs47vbP13GXkFVF7C2v+qpc4XbPUvnqyUWB0DkaDto
 ywWaaMVSwSfldhG81dE1R9l9wTyrrRHB960yizDpWcIMpc/uvAVgvD6YBUwxXaTd
 MCyOPw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh091bx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:47:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-54e4ecd1b4cso1374361cf.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328020; x=1797932820;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
 b=fwZWorKl8kV3yGwbd01x9FTKVbnvWLkUASwbcA+dGH7VFo2vsURuFnFiFRt8SGy1t2
 bWVBXy9c9bTtCe689KZoRO4A+DwzbJwU5zNINMY6l79ls5cm9IM/HLK8pU/q7XiUFmWe
 KlAZnr37FMf3HFnFQIUDBcnfYr89JKktKhLgFfq97qGDkmKSiiQsBOZJ9HdWcjwcnhta
 evEcxEeQGltreTGEALNIBbvsM6yll6uhxIjBuAGfIMNMJsU60SPFivdhv29697eyfdTO
 smO4XV0+juALXmf2bG3kWnOqvuQlPNqhDIovnUmwLwhXqnqcP5d9dzQ+kYHv+xP1hBjB
 BzsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328020; x=1797932820;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
 b=000NoM5DybtviZKLAxRv1GZI5Hbm74UBEZY++KM+qHtHIV6cc8yRQzmbBqfYKHlTt1
 qPnNSi1B9UuW+d6ngYgumEnwDDgo7//hC95ChIS/BfJUsbHBFCC4k9IZDwaNUChKAGzl
 YbLWD/tJ8nC4BgSdw0F+WU5mFQbWhZzWNdrit2wC9EpnSu4HC7eT/2dKZIa/NZft3HfE
 AC+ilDjgPm+Zi6fOTlY/CrOOzCI4RAbPZgx8NiieAGbfh5W1IUi5bpfE8klnznz8Qf5P
 9ikF/+VydnLpNL8V+PGc0Did1g6Wj5Pa3O2ikgKOHQ59iABPw9eOpaU16VIIyexmUaVk
 SH+A==
X-Forwarded-Encrypted: i=1;
 AL+hErHLBiYnOtG8DOKcLh7s0H3zPW2LDXrvM9XTZeBV9IFmzKo7RkXP3TJRRQX2yH0cHEdcC/APFsQTfz4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8RlNwcOGLpK4ZVe27TIzL+3UHqCBa/ReWjnvdBqGNnmYu4r/Od
 /FLhKtDH1blATGMFe9jA9TIgHsQjH+sx6xcjPnrB2E7YIBb5co0sSu1QUvy6hCv4U+y454R4B1C
 d0OKxFVFbAcddp9OzIEo5JaGNn9p926v/Jwdis67ANrv+0lN/bLrpChB84ksYmIG8Xrr7qxw=
X-Gm-Gg: AZFdTZdUD0pemLdgGVU/5M7k/TPCD7b17srM/jBSIOiZX2VgfDeaCXTuGbT7mGWRscb
 2cYru15zPxfad2ulJ5i7RoC90yQMCIr7swSnKzOrpjPK7fJQBcHB/QNeVvdSUFMx1/cxUrZ6j3P
 Z2LbKBjcbCBG1JdW4U334PqOW9Vtzo19W3Dy8uclSD0P9w6V6/x2g06wOyMJ7r8Rv0JwQ6318LI
 hfoON3Ool5A11XiOspBaCIN1s2O4GN5Xt1uBuLNEeJYzXI6y/+8IZGMgDtQEqX2je6Svb8+LBcG
 lSS6TdqzC4xP0tIH6ZIGqkR2i9g6S0Q47TNI1/wvXzlOo21bUQIIgV5c4mWadJi3BFOIOhd+wq4
 8Mio7pEqCvwY5TFhaFcvKdo2/qENdyIG37dhmBi3DAy5CKZvHDxEn9U4ijJqPtqHnUesaImo=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id
 d75a77b69052e-5602ff82c0amr35945581cf.5.1797328020007; 
 Tue, 15 Dec 2026 01:47:00 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id
 d75a77b69052e-5602ff82c0amr35945071cf.5.1797328019478; 
 Tue, 15 Dec 2026 01:46:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5657363e80sm39882566b.7.2026.12.15.01.46.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:46:58 -0800 (PST)
Message-ID: <b4d5a964-2f0a-4091-89bf-28b1b2287257@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, Jassi Brar
 <jassisinghbrar@gmail.com>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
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
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX8k3PWPNltRJN
 42bWAEL3cRlQiCTOknPK2wtNc8TbK+menrzjfiLGCarEWhbnpLWI/OIhZnlfKzkeTv1JDrvesHu
 qGa2zNBgDeZxupmJISHXSNWCMyw4YHeAz+1/Anp1EtO79F5ja4B8fptO7WdhJRVcPgpAcCF8Jl0
 DpTa7xP+WBgtLK6R6KKG4HWYn2/FY9Xo3ngCxkZsmNx4p5hxNTyn1EPt5d2FR+V5Q9aRXOuLHxg
 k12QyANnaXVJLjYbtD9cXCJ8J3UeqGIbCAv+rXxugDWAkpOGV1Vqb1bpyDJNInPAOii6kJFwSAA
 I51fkvPuHG4vPEGZGT/fjrpeEOlK+NCY7aiASoCqoSlu2lBsOUTgtv8oLBhTsApEKp3vDovAJQf
 KXbK8jw7ZItdBGO21Ye1OW/pDXGePg7obJ+rS2w4MMAT4InsG8PCazwSWYOPZZ6YOGIG58Z4lOj
 7ynBXkr3bSgmwvc5aCQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210c95 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=WdQf8cBVrmNyLlXc6-YA:9 a=QEXdDO2ut3YA:10
 a=TpgoBOgV9RAA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXz5jy8xqzOGKx
 KqhkTUUPkVUm6SYp8nDe0nbWMQd1yhZqXzfyRwBou5OQpg7FFsXFsjILf+Gg659uuW2oRR75wb8
 Iu3yK0DvKmq5LX3h56ksTKGAN2O1zok=
X-Proofpoint-ORIG-GUID: _CZ-F4nN2azo6cuWkQy1D4d4RnNrjY29
X-Proofpoint-GUID: _CZ-F4nN2azo6cuWkQy1D4d4RnNrjY29
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038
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

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.

With the other comments taken care of:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
