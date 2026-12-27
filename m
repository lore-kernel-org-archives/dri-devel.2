Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4FC606A321
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 01:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7/s1vmb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPU0NWZZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A48B10E95B;
	Sun, 27 Dec 2026 01:56:07 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1A7410E95B
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 01:55:55 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BR0kbFY2898377
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 01:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=ZGjKb+lqdHe/NxGWFIkW2HaH
 enNGTEIVmbtEIZBn/tk=; b=f7/s1vmboHJhTjGYgdU9BzQNFmmeGdJoTf9XVHho
 VwlEOWr6gHMgsLtSHOVks+pygrbCHpCXsokQ4TU7MMrkQmjufDIQVzkxzpxVUxnx
 N40VOHV/LOeIISU7iAN+oSpJxiWhs1Dd6hOC5o9kNA6Ex6Kzlnj4EzCFUD+r5hlk
 WkLA5zWJZ454yGovGtTZD0VywqvwJee2qe+rrpWGGWWwrauAy8tI8sNZNuXeIQYR
 QM67/nF8BAlvZcxGubvvIdFqkuuvAMzxeXzB0H3Ryx83Yw0iZ+w8GbRnfPPvRdXe
 YJbIdvXP360kDHLKtBI9ndvQk2T05Z5b0tJjobMN4x4czg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0smnk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 01:55:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-934963b2bc0so813695685a.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 17:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798336554; x=1798941354;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
 b=XPU0NWZZTWYMKgrHr3izg8Pgv7lXrIlc11y7CxPoKlQs5RLafwtIQVVg4T9vnd72NY
 j1CwN3yeOJjTr5FOjDy3ZjWjrkvQkF6NWke5HsFWLvxSF8vRX3xc0HnFQcVI0eg63s63
 v5sxSdNi84A/hcyEwB708pO98M2KeMUKT7CRc5mSD3mJ/E5TJmGkMRHMeBEsji7Wi5EB
 CKrXfXcMNfm3IY/1iGt4LGQZ3YsgUGPdRyJ9TeeOWl5KRD9kFqYc20Yyf0a2iTjLxHo2
 DRNHJaEEfPIqfw3m4zW6U25tEtBhPSoXCCU7w7J5+h9/ddcwjn51ympWdTR1e/ddv64y
 4p9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798336554; x=1798941354;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
 b=wDBzrDXn1ipaPtjAIZfQGcxKKdTnFq4qaqHVcTZ3qIJg/MV6Nc9bBO+aQaCCsMvn3Z
 OJ5/DVTk2F5TS6maTPcUqf7l2/A+Yk/wrcFurQJJNsMFhn6dCZAl5agw0pJjEKXFOMXc
 HLTLwY5Lp05n+gy8mxLCfKb9ZuXWSEJLeH5CwIMRCwGpSQkiGoTUsWJ3RNkRfU01Z+VW
 beDS7C3enEI619b5lDsktPeWYgbg91k/ogbUf13DIrXFnbgJ7HnnORfB8/z1aTF4IG4d
 lJahxkd8/p54m1SilY1rGIk+g5w70bN1yKICKkbQix5QdhojO8RrUFcpAEirZasE94ud
 9dGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFdmSr2eHobIhce5km5ICOcs2RRTTTqaa+Mz7of03D8Ej9Y/R/O3axrP2gZRU8hG1utPrQ5/ccxmik=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGNlA2QPslv0QeNtG7EDBs35xcoYqdn+I8/Rqv8Z+SQGbg+q35B
 /GB0hfbhkiQP9eRDLQboSwDBJiUdKdqBQUKauDM7CpYa7aQoEYOwzmuTVAazcakxFrhkLq02Wz+
 5Ax1RPHlCWGk/xbDpNYYiXQmkeStyfIJkuA8hFqOUu+dfLvInBUsEqhXttKicdSKwdA6OSFA=
X-Gm-Gg: AZFdTZeQrv+RDGrbroYvKAyV29VjCGmumWasAnOsCsrsWWzSGYtlVmN5DEhZvlcdMJk
 yd3bJ2K4jZLooxewsevJqGYFgicY/QfNpSkG9vYpwgNW8Ft6vvNfCEHlt5iiXrxnn6knSEyS1/e
 Yp8bWytWy9cOLDMkDWq7jYkqgiz/Tttm0HGBfXMrtSBJlClj4JR6TWotzOE3WGM9NkajtbuuRNE
 RHGKsfx856jkZqtoeHgw3CIYF0KhLKmTibJK5xKA26s6FuYUSPBU6NkBoSLXWiMiboGJAFEtyoQ
 wo/q5srIS12JLdTd+gof9zO15dNrZWoyht06ZLadMJh0jgIxWEg3ZGHCEA6rE55iBfD+BtrA0u0
 g/UzjOwOWqX8ZkKQlgn8GPC162RXx6VIPyrMRXvpMH2V10FRhxkyC7GXdIdCBD7pi09YfPq4nUf
 1Gl/rgZnTITvGhO3iYxNlPZPfVrP2P633y9slKqu+KQHyYSzxEWiOMLORrPFGyKM+2hhabGxdR
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id
 af79cd13be357-9562b93e360mr1959129085a.74.1798336554147; 
 Sat, 26 Dec 2026 17:55:54 -0800 (PST)
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id
 af79cd13be357-9562b93e360mr1959126485a.74.1798336553618; 
 Sat, 26 Dec 2026 17:55:53 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e8d6842sm4395287e87.6.2026.12.26.17.55.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 17:55:52 -0800 (PST)
Date: Sun, 27 Dec 2026 03:55:49 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kiran Gunda <quic_kgunda@quicinc.com>,
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, mfd@lists.linux.dev,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
Message-ID: <zrqlip7em7ey7hv2kt77f2x2hvdcegmsv6whwwa4jcqbxsya2v@qq75llsanjlu>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
 <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b30702b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=7xGhp1MdaaFubPLcB6IA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfXwkbcy114eD7E
 Xc77RRxXw2oOKKMV0UAWKoFL1h6EOZIS90SzBqaagXTbvnGE3ubK40aPbS4v8O+wd9wT7Nb7J20
 EY0vzO+JzPXURa+CAI1vB1GHBxV/gTMFS33hWxbxal31PxR/A+pqh9tjTUMEvdf4Qk9gO+cRlJX
 qy7KtnRxWfldRj3R4njTwPBF3PIDUJHsVM1uuoWLuy66p5qV1gew8Hs0U0ISot0adOWbRr7q7RM
 8xOHE+ScpWHztx3DZXIqXOPSQrc3iCFJBSdIZvyn6f7TuIIDZg5sxp6sikOLQPVQ8RQtpXgKVue
 xaZxeXZnCmomTx4vfOKOKMCtUHDiKMUcczooMiX50AM1wXY+NNI9ama9qbYKnoPi8Fto2gVoc5x
 wcBWty7WpMjGeypqrhY7mpsJsWNlMJbJlkOLiHd3h3Fjlg95UHWvhrLeLUNM7x2Zulo0MPdwL+m
 0pAi3eyqQAO2m4OlhYw==
X-Proofpoint-GUID: rbbbwdXnbuv4Qb1x3gn3VboA5GGNJqB7
X-Proofpoint-ORIG-GUID: rbbbwdXnbuv4Qb1x3gn3VboA5GGNJqB7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfX8vSy+vuLbjc6
 TJ47NujKFLh76pzsSoeisXWw9m+XOJ8dyLXo4xon6SjMoM/QAQY0hQNG0310KJn0MT5hfwAy/T5
 2rJGWpf1GlXRV6BEIdYjsJKO1HOkapA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270007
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 01:13:00PM +0200, Dmitry Baryshkov wrote:
> The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
> the wrong address the mux driver fails to probe, the Type-C controller
> and the DisplayPort controller keep waiting for it and the display
> subsystem never binds.
> 
> Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

FWIW:

Cc: stable@vger.kernel.org

-- 
With best wishes
Dmitry
