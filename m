Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBC6606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWYTwUC2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iFp6q61w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F16A10FDD6;
	Tue, 15 Dec 2026 11:41:50 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70DE610FDE7
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:41:38 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF7U8we2434314
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:41:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=YUYjllV9r2PSoIL+k/vHjWe0
 k6WH/dszHAVwx/M9Nrw=; b=FWYTwUC28r2YbyOZr6Qc/0xhAnfHwtMdJs8pXU6f
 Yunkn9yCdCxHFuijYfNiv8EallTzDoYzx+dYN2CEh3I1pNYxafvhp70lYSCmG7zH
 nve6gi07/m2/H9htTIUb3TqdWm2YMXB4zDXeQ5pH5MLCdfLJDLCfOrdpZEDx/CAc
 wgH+z/v/c2L5a+RPWULDf9GfnCRwqftzMVM/2OZcTWmjORitWkif5fWTy++th4zY
 PZBRcRZ/2J8EmFSX8Wns0Qj5y+HC0GwzcTzllUgDlZoiENfbyCZhgs8BHWTNkTNX
 NyNBDYzgQnbqMsUUSxBTZp7u/gLp7A8Qf6Mn7Vs3Whlt6w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e14jf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:41:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55eda8eedfeso8502171cf.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797334896; x=1797939696;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YUYjllV9r2PSoIL+k/vHjWe0k6WH/dszHAVwx/M9Nrw=;
 b=iFp6q61w7y4MRZPIZ8lcL8PdeMSbJ+LyV8taoy6PSP0sQlz4h8IHTikaiXFtfisMXQ
 NCAN1fQQMIawcqk8oYAZyylwdEw3mBfVxXXfIfOPsFqZNIMLVEyJcnMm+QxsuZT1uGol
 6uMW0S2n0NqNGpnFjic3DrMOhvcJJ2dwQihaAlKzS396y3RvitikrS7CkPPJz+M/UPmT
 J9+O8VwR8QcQup5Sv5X3gu/akw6Z9iI1B5i+mV1DFSq90FimMaHX8w3Y+/+I/CsE1HFc
 MI923AxkOaRYVaK/66kZv2b5meV7lQyAoV1FnFDI4FV/yaVwznskYyAi1L24mEm5qWBD
 UlWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797334896; x=1797939696;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YUYjllV9r2PSoIL+k/vHjWe0k6WH/dszHAVwx/M9Nrw=;
 b=v+M9TjCQeAx4xtfQksa16/DXNhTL0DEJAAEmBCs7B/72ky3tBCbMiiCOj5Dkglpn2M
 4WdBakM0ilMZJ6IVmYFWNh1vW1Bl9gvU1Qp6kj+wQ4edKxfRUIDQCRC7mRQQY6bXBuiS
 diPQt3JyB8kWvsLj0E1tL6wAx2tiGwwinmrNW3ESekxhhtGvfTJAYBESgD5HzLuL5Fwp
 +UaFBdbiQdKEo4Lc3aAPOb/tHwvdhXJoCgkgI25ixclgXsFZEa3jdDI7mkDqulAUwt7/
 9u/O2UBjvuyB2woKEd2uXQJrCUWHEV64tPEaqDD2nnBVowWS+uYH4LHz1kw0osJRCT+M
 ANcg==
X-Forwarded-Encrypted: i=1;
 AL+hErFQrmdcta4lZjF2DzI/QOxUnjot2XV7zbnKeS+ud9XBJFnxpv5MRs1CtxulLT70xl8fYVVLaZeUMQk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF7RiGeXRUQWrRDczcUEy0r2ntdaYDUBDXTODtihkPckUqIACkc
 v/GT4QrklqrZWYvmIzyi8HA21nqpUJZLLSyVohVNvui5owYPBDXXGFr0AkSFEcOar5cUq7D0mOo
 khBottthXjzjyjblNC34t29TVhmpCJVetFbm7iB7JQCpTwdmWyX5ghVWRWvkrx92ASXaKOzc=
X-Gm-Gg: AZFdTZeaRsVr1XvSofcUfFUhEj54T0UpiEOgqEySfg2mI2tJcGXCwbMfIGOtA1zZxR/
 9/HWWgrf6IPoYCZXnLGUK0YgNeMbWJiVB1O2fsxp7xYijAQG7UijlkVjLtcrhO5FW6LLdPHSl1m
 DS2hmKqzjFVd5XxgKoLwfgADCNKFQE8Q6N820vTd996rNf0TwB6BizKKb4jQMqX6SjcRb+PjqI4
 Njt0WX4xyl/4+i+Z5VxJyA0g122A+AyUSy5pRptquK4dzgb63RLbp77yHW5a2XWB5Rnaurg8r8r
 puKOKrxVjOto0vTJMNuzBYPf2ZxrzosWhKqEz5kcoJLLusMKX8/ajIbJVqYthStaB/jbgprUIqt
 l4DeoAHqFHjgS843234s7t8rT0JEnZ28CLOVPMHRs86LNEjMw0gpBJupDCRcEj6pjKBmHbswy
X-Received: by 2002:a05:622a:581a:b0:560:3107:417f with SMTP id
 d75a77b69052e-56031074de8mr25859351cf.16.1797334895862; 
 Tue, 15 Dec 2026 03:41:35 -0800 (PST)
X-Received: by 2002:a05:622a:581a:b0:560:3107:417f with SMTP id
 d75a77b69052e-56031074de8mr25859051cf.16.1797334895216; 
 Tue, 15 Dec 2026 03:41:35 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1d61sm40651655e9.7.2026.12.15.03.41.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:41:34 -0800 (PST)
Date: Tue, 15 Dec 2026 13:41:32 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jie Zhang <jie.zhang@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH 2/3] arm64: dts: qcom: mahua: Fix GPU OPP table
Message-ID: <x2ru3fwl7vodigpt6eyprr2rp6mil5fqz74ymlxlxcr5tqyspu@jigjget2rj5h>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX6PgLpwfd9WHb
 lqZZx59vJ3Jqtl7zUIe97l/rof4p3BXjEk1WULhz3nG9lkMLPzfY0M5yzh9RzV5z/NCky/JVaon
 o6e6mRHmKwR66Ehvywe9w8k01xnxMrc=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212771 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=9vDqW820VKp5GmDB8EMA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: fN98u2daWN3aoNmjKzM2Qmok3WWJRx4R
X-Proofpoint-GUID: fN98u2daWN3aoNmjKzM2Qmok3WWJRx4R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX5stmMmZjTxnJ
 JmHT6tcy0+Elwv0MPwtLqDLss6MO3NRgLbzbwlQwtjYhT4EniIK9nIGl9qHqnNZthdItoQtUPuc
 pbE0LR8FILYBsW0J3urncznSMaRk/iZKPIyxnjQIJ9PoA7cPxIWRK5pvTB+XzPR3TZRM0d0GeXQ
 dFmQtPKMeLfGTX6qco8iQXIYkjlS68C8ebJO3PI/LXquMzTSOOzU/Div9n9ySbypA3ZH90QYgmT
 vWYu0RyNnMSyKbseJxBzse/qqZ+s6m0jBKFUSap2o1TeuFTEVvXlOajMP4uvBhgH1oL6bXJyDFg
 gn98f+XOI8135cldxzUW5fzbEnvHA+T0jXllW3Iwk5Oz8tZ7e8vumXC6avrjLIVXLgwH494qFdu
 5CykUS0N2OHvJ7H/sX3Cd6oG6gN5U8PbPo8hB/41h2te2Bms6w2mzVMwe2czkEX2fhYmpylo5fy
 7UKkDW29miiSz0ZO3Dw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-14 20:07:22, Akhil P Oommen wrote:
> Mahua inherits the Glymur GPU OPP table, but its bandwidth and ACD
> settings differ. Replace the inherited table with a Mahua GPU OPP
> table to fix both.
> 
> Fixes: dbd5d59091f2 ("arm64: dts: qcom: mahua: Support GPU and GMU")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
