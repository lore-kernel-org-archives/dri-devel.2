Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8999606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IItccnuC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eA10dEtm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E61110E1DD;
	Tue, 15 Dec 2026 11:42:03 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0EB910E1DD
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:41:52 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF9DggP2932579
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:41:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=HSvUep7S697O2MqgOcXF/akp
 mB/WnHYF6ZjjL6+C8IY=; b=IItccnuCUe/UHjO9mlTbiLjXGDVsQao+LtQIwbsY
 gVzCvpCijYb4QkmBf8jzq+fKW9b2LHKXz8/a/hUUrcE/LrQqMXnffMm1nMm89WxZ
 CzHPDMMlt7KbEDvdClQL4xmvwBRmaUNLbCXBW4S1fKKcqfF792xflG5/576frlZm
 qtuPj8lueHguROTY2uRvsW1TpaPFjdoHw3IQF+5Qvp2hkPyoIlNqqJjq6CfaBtbx
 PbEz/am1gP1OtZyni9z9LrP5XO6t80BwCbRFsR/vuCYTqzCEA2Rcn5VIbQHz4jyl
 l4chjjRFbCpwz0VabTMYUY9VNW2kEztEoPPqqMo/duqb1g==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd522c5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:41:51 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-923c1fae708so17519026d6.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797334911; x=1797939711;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HSvUep7S697O2MqgOcXF/akpmB/WnHYF6ZjjL6+C8IY=;
 b=eA10dEtm4hSXCKSgHbB+nOfFfIYI+5g6VAoduwrfzuZ5MstAy0YCWVE1p+lcnf3Gpy
 0x4w2Bog4rGZDDpgWAqTQN83KCL82XCWev62fkY6yCmWsuTxCJQQAGxETmbgPQEYAXTg
 yhb2bxJAjs7+8ehksue9gwDkU/I/rBTvE99vqiHB7st81j4HZ+9F0S9px3Nz+glQGOGN
 tkDFqQApr+FQsne6BdYKcLiDMSJ0hChwh1S0vd3TnJtA7C5e9c+du6K8gYnqduId5Jga
 x+9D2k6iJG+MEp+59mqocCG5tIzDQJom8wxnZ7+nXvbvUJWKdPS9np0dW2uaG3qKBjIG
 Q4Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797334911; x=1797939711;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HSvUep7S697O2MqgOcXF/akpmB/WnHYF6ZjjL6+C8IY=;
 b=GnuHkTVjpK5eImGmVFt7Yb5ZocwMaBWniwCd4fC9g8enQy2YDObKiG/ZXFQImBez/H
 KEoQ1dCG2XkI2gf5E9ZFB4rLmU15QMCggkRuC8e3UofSK51nZeGNeGc7wwMvsrEKbUtl
 oQ8/HU/Rt56ghzFqk3oco77pfOvKnzFBFAjWRXMOwabSGpN9JCn6BritHmiYegcUcoS9
 0FsK9XCSB61g+TBOYH/KV48+Q+GNNBgkpymaYhs3FkbxTybByMNs6uc+n9s4vmcfEaOd
 ZJhpnlXjqKWgMTy/bW6xWJ9+KINl7Bol+3L7TZixtJZj6MLQy15Y6UZVHJPHrFGinBwn
 fHzA==
X-Forwarded-Encrypted: i=1;
 AL+hErEwZCvlroxCbaUu+lZWd/OIFWrbCW/27if+GoCaGiNaEddWcJ5BVXaUs9Uss4XjuqurbsT5lJSUYCU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHDzD6xcDIbiss/TIL93UJwzceF5Yb6c/1SF63MbsMr+QZO+icv
 LYVUH1H6HUN/6Ygowznzui6s6HqAPE1M+ED6RjR4QgDSbwLfxfpX4by4g1ZqNbIVXcV8vXzjlMr
 DbedfEucIlQ6Tc653cS0MNZuzS7NJ/Xutk3YIcTXpU7i1J1HBY9dzD5gSrpxtCV0gFhmVgqU=
X-Gm-Gg: AZFdTZeuhjLzbMkAkECXZo9HEMZx66OiSFWEDt7o/JY4/2MY+pqkeDl4I0Yu7ChcBi3
 J4+I/ywNjiOkzLnaUK5wjlf4KjTCd22UmjfN2md6NpviNaR389+EZQ0TSXiE1RYE+Zecnqkkdlh
 V/mqxt2m4oSbIZWhEkxMM5X/XiXjOryqdsGrBuaXNpMyOhLoHZPACJiS7GifWHQwdsFiYw9wj/C
 XQfK5QGGQWO9KfWvI43g+jqa8Zpgd6XBQIZQK1982Ijfa4uSysKr/7A/WffbQ9t4OchsdAbrqhJ
 8S+Kk1npjRIcjsD1OR8UBuhTmCGvea+hFwRehmihnVkKgUBoDPzGH/Vstwvmp8cThEHH/6pLPUx
 ZinrhOMf1A/7mFsu7fyOP7UxD7zCgs2ygctut7qWvD78OTM9w6lDv1yI1/B1f34nTnDtRuOYi
X-Received: by 2002:a05:622a:1213:b0:536:723f:5de7 with SMTP id
 d75a77b69052e-5602fdfd691mr35909491cf.4.1797334911224; 
 Tue, 15 Dec 2026 03:41:51 -0800 (PST)
X-Received: by 2002:a05:622a:1213:b0:536:723f:5de7 with SMTP id
 d75a77b69052e-5602fdfd691mr35908991cf.4.1797334910564; 
 Tue, 15 Dec 2026 03:41:50 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc687bsm2873750f8f.33.2026.12.15.03.41.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:41:49 -0800 (PST)
Date: Tue, 15 Dec 2026 13:41:47 +0200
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: mahua: Extend GPU SKUs
Message-ID: <l3ig7ylw6wswudajg56ay24ifqyicakqnlytdiynm4opr3j6u5@pti7x6n7h5s3>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21277f cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=3FShi0wLK-2EbuRtxGcA:9 a=CjuIK1q_8ugA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX86T1XU/+GKQ/
 Y1YbHj6MM75s7XRQbD+8o3zXqUf4m9Ib7fSbL5UiKxZ+fuQabpBfbnuM7wd/NniCBoihAUVplpc
 ndy063XwYIqy0kQry2Iwcsw3gDMG33+OMdOuSEvZIf+aljvrekHxdklQvQq0ViRncU2sjx+QTUa
 v6TNuMTn1hLk1uFMepnK/o95XP0OVgg3rSHfRWnUkjKGDBBa7Nvm6vFpmYu9bxGrp3l1FRPKM8k
 wT+F5p4jmqqMpQ2mkKfhwsJ5pxZq44rRqeQk7suxRhzyiStkTWQx37V73ElOg1onZ0D8VwN92gN
 edf6Nf5FVDaz+1pGad8k5JeEMOksxyFjyllFIHDDjvuJCaHdpEisBvhMMfyepADjR2AxH8WcCwJ
 EOOizOjVz/cJNbKkunW37yKg5UkjmmVrndvcefCudIjurTOJoHkiGdR/HO+oSnwuIwDIoiqnPLX
 MbwUY5zvr+1dPI9ARXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX/sdBsFLMW49W
 yx6dBmL5PvDL0beb7Ve3gxzDllLHjfg/tTXbKTm1LdSClRdUer7dAG6YHme4aQb+1itQn1vaMcb
 VApB2dbmcBkJzmLOGuNr9HrNx8r2f+g=
X-Proofpoint-ORIG-GUID: iAa2xW9AFnuWJmLwM4TyeQL3rXPOC4xz
X-Proofpoint-GUID: iAa2xW9AFnuWJmLwM4TyeQL3rXPOC4xz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046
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

On 26-12-14 20:07:23, Akhil P Oommen wrote:
> From: Jie Zhang <jie.zhang@oss.qualcomm.com>
> 
> Extend GPU OPP table of Mahua with additional SKUs to support Kalambo
> variants.
> 
> Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
