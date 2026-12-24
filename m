Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9087606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 14:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMPVbILK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ah/YWoQG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CC7310E6EA;
	Thu, 24 Dec 2026 14:07:46 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 853E810E742
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 14:07:35 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOD3WBH1528173
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 14:07:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=5bz2OL3mpN0BdRWldo/6ewVO
 Nb1CkhidO4BlDQGhvEA=; b=BMPVbILKjpmuhxKsKCx4yaazcNMJ3fFwdd8tkCxo
 HJh+2QrqS/5MbryFtrkcw8VtYc5QRU94danbnTbKorvayYKa83NqIm50b1ixDvo9
 l0vQIEkErX/GiRBlJDm1fCFyA/LTfHG7+CHapkzY29y6dXQ5KREGHWhFSNt+CLt/
 AR5JKXNnytMwNjMfNJnUpvkteEUHQDqbHQxL3GFnc56lteffbX/qsRNor4QciaP4
 sEdby/AkeGC/5DzH2owXVhhmn0lshw/cRkq8Xqvt4bRFRBz7WWlX77uBK7tLa0Dk
 LCmQcYjlkHOqj3cTdu9OOoun0i0RDpdJKinNghsmGw2Mjg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamtytc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 14:07:34 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7dd87d8a5bbso347447137.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798121254; x=1798726054;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
 b=Ah/YWoQGrX8dzOI/po0grJgUrOoI4PFuGLQ4j/Avz7Og5TCkNB1scVNzPR1nPgP+Zo
 7ymOwfaztf27qZM78m3Tc09V/88P5uOqZpEeY3AxkMQeCAPNtPS74qLvQjRT6EjnVKEc
 g4gfvxtE5t9e2waFBx4O2TzqL/dL5hIohLuRH42areE+ohXZEWBYLOPyQ4yIVSlTKgrk
 /QriN0s7lh1FkjWUQQGzt4sT7xdFMPjwgPboU/2Z9u0tP/E/r9Ae6FH7SDu2ksXy9y4a
 E8EGKY7YHkzxP9sjHdeufCcFX0y2b+F1DtX5qnBkxvZM3FGUjkOp+H3V2zss3ShADT/3
 7eWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798121254; x=1798726054;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
 b=2hQjVAB7TzI8Z+6lk1BKgPw8kaQd1FTbQMtT35LRqk0dcRKfRr98vgrFOd6fI+ybkA
 UQw9UpsGRwCLf90DEEs2RV/tvXvVe9ONCQFbHnTvfYFlc9ib7lzNvL0bQNyBxDaP5QNQ
 1AlCuG9/8GeGXTLImBbKVdbS2zXSjjnjSmMo099+rMQ2TW8TEbrRcsvuUEOqoSkt0COA
 NI2ml1wnk6pIxd4JmCl0hsNot5izb9ll5KxnVwVDi7T9pNZG9UxsWKMU4GBPXb15n6Qv
 4n9+50+us7JZkoAENeauBt49uji4wkqkqyMXsgoZdhDEGVr6cXdnxpVZn1KKP8RvFNx/
 q5qg==
X-Forwarded-Encrypted: i=1;
 AL+hErHlA1yBA5XnMt99/MBjkYd/6fcFRiXSfrW+GB2sQQws9WUgz6pLNB9js2LnytFmQMtdYEF8AHKvhao=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEPw6XSvRmFksDGw4DoUL74a3KpoLjTgK5FT3XWGlosGRY2m+1D
 R64itWXuJr7RE6eKvuzlIM1gl/havCF8X8oXwIi3J+1km++drP/w5p2nposZw41xvwfKrk/6oum
 I4bjV2W4wB8XYOLg3P3Z2O5RVA6qTKqQrFSJ1vvpgkKlZkLtu8KrtZb1zi097UiXT8FEXUvc=
X-Gm-Gg: AZFdTZdLNO4ayTxYH1/5yksyaOmIVwT8hcXmJoeJeU79Puoqc6I9/gRPTETSRkoMn8Z
 7J+wz9ue1ygj1rYpWHHZs0VQLsm9OHmuWnMUoEiCCP37RNUuVIl+uCOJfkRAiOK923x7ur+r/Rq
 Y3ic0Q3SMEzSIj+4QDd/1/ld9UXedK9w7aiseIpjfisR+x6dWXcP6bsxIrrnHpgH1rqEi+NjQPC
 xjBfExkKhfw8BmUFrQbGQ4p7GpImtHn4fVEKmQS7+Td2bX3aMJ4kwQbi5NbNp3CFBBUxwrqe/ed
 +4S5jsFER4+HM8U+UDBjcgGg1icHm1AwpVxmdO3J9+q+DM2nGNx6Ox9vorSBYNZY+2yLCMT5Bhc
 0MTrexJD8sA/C189iOl+HkGirFFYpUf1mYiy6EhuMoBaQLaJLwZ1vIis+94X9oJDE+0aubP5gwl
 4R
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id
 ada2fe7eead31-7ddbffe69a4mr3104456137.6.1798121253838; 
 Thu, 24 Dec 2026 06:07:33 -0800 (PST)
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id
 ada2fe7eead31-7ddbffe69a4mr3104415137.6.1798121253251; 
 Thu, 24 Dec 2026 06:07:33 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdd83888d2sm124583465e9.4.2026.12.24.06.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 06:07:32 -0800 (PST)
Date: Thu, 24 Dec 2026 16:07:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 9/9] arm64: dts: qcom: eliza-evk: Add native HDMI
Message-ID: <nggnv2ik3rxrcyengmrlltjhhkmfhqs6n2orgr2xz2buv3uo5r@jrbxzrjndzwu>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX6xiN8KRfDd22
 zu0g3A2Keu/xoV/xw44X3CK7d9gk+Q6FpBoidR7DackWjAPNbxJBuh/lhdtr23ZbPf4ond3cxX8
 PQpSk78I//erSC+Tn4hZPoQ82WI0AKI=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2d2726 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=dRVOcV5t_X_5DyVn8ScA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: 7x--2RtnqcVhYJ2S9F-LW7Fob8LZM9P7
X-Proofpoint-ORIG-GUID: 7x--2RtnqcVhYJ2S9F-LW7Fob8LZM9P7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX39fzgtCffpu1
 0kDgOOxiNJOQfPJj0zMvCt7bV2o5Rf5jN55GzPuAVtP+zBkaSkgeYHCC1WPPW7T07lmfE3/bWdb
 tOeH6ERQZauvJxX07a9DXs8pdE2N+u1yqA8Aw7kw7NiuyLSH0Vhbfc75QrmDigU9uHrRPnLsW1G
 R6Lesn4U9NWF59dGoOBuWmS+ozXHv/ce+biWntV8aK/1wcTarVGrG24dBifdZg7bL2adBC+y6TJ
 toIVkUOnK2v8LHCOB8ySZmsKQx0qY1FWYwS+O0lc2b0+MIX3UDhoweavh1q7+e6pqkaIgB0swUH
 H8EsZbcHj3UXL5z3sR9NDCQM+apwhioxRhuaflN9slGuqN0WQfsEUNZeFsJnyaqimWMXUYUtdSz
 f1VKX64aTJkaiWHC65POvRT1BJVoow2Do8u6qBEVKetAPbzbiApkuBIvCC7yFeAV8uPPFQnhbnA
 vaR/ngejR7IE8PlaXPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056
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

On 26-12-21 15:03:34, Krzysztof Kozlowski wrote:
> Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
> DSI2HDMI converter.  Add the first one, with the 5V power supply.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
