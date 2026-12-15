Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C156606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZUNDu9s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bol5FjlF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99CA510E200;
	Tue, 15 Dec 2026 12:34:18 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56B4D10FE5E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:34:07 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF8vS862763127
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:34:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=; b=cZUNDu9sffzqukgz
 BdDHqVS8aViBtw7sMR7qc0qh3SChL6j/p7/rb3rdwZOtagOfDv44i96kSfpQabM2
 shgwSKEm0b+mQGCUx/O0XnxRUY5+jp7EuMYWMAerx4NmcXrttS7MSztz0v5sU2rE
 4rJT81FtulX/b2S/ebfMzP60pGh1NbJgA9tDFpizd8S1sIElXbKJ1mdMVuPKBLGH
 XaB75bErEOSRfMQrlTnwuFxKkI+FHxylKHfV6q1zLmJiTK9JZ5rhVfPOYk3nYXFP
 kt/uVHAbjkMdzYM8O+k3JcKYQ0haPzrjtJAZag04dg6UX6LN/J5sYH3KDWRxKYxO
 M6JpQQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbcuw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:34:06 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-5f04d6b4736so22338e0c.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 04:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797338045; x=1797942845;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
 b=bol5FjlF7yTRPMMb1KmfPPNGrBdyIv8MP+p6F2CZD9XjfIc2lTgmVw3P9q0pQ/95+M
 byXkrtsRL8OFGnulckCiOCjpSHZLZh5bdRtbbPdCNkFrfkMy+hLcRqWJi7fr8ZSgKWRf
 SeCz+0B0WybU0Huh76qmcxdcB7biqslGuTM1fay03ML7kUCyLhTz76/zqCjCkuJaSLLE
 nVxedycF0ObmtwWfEBuSIhkSJR3Fka3jUVvrnhVYRY537q/UH8jCNLek71afQMxeu/gu
 MitBzT11AUn6o2/6S09lwWOEjdZnnZ3eblnDajzgDX+bS7Y0//GpvQJizfe9H3mGABW2
 8kZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797338045; x=1797942845;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
 b=JVN1TWqMD/erobsTc4NzRbweaqzq0PPncueRXvA7DNj1/ulj4WFR+OPcQJnIicar+X
 MyRSQOxj7HXmD8By+OmhIXc8/CGxrfN7Vfbc7lhdmoi51InRi1EsIq2tWVQ6YjXm2Ce2
 k0iVTqb851b0hhQqpefEi1gVe8fPskdcDzqhrkYZzUUPCTo+/G0Clo2CWLZNL08BTxeC
 TgTabPOjs9TbWVH7GlfRJqNhczdd5u2XZkueG0UrgNnUGEMwyKAXRudRsJt7XSxnNeuz
 8Jvc5ufvqLPUMvIhvB2Fiuq1hZaPMlLiEZHNAqtTmm8dHoJucGx0qCGxOdUr+E9OgU6h
 sYSw==
X-Gm-Message-State: AB4q+uHy4nXA4It+AQMC07lHfo0skBUS7zKvmFQEOpJULVUUpGqURj82
 4gtDlsQgGxIFYvBVu46houzRiu30QFIi+NY5UMhh2B3eXqHlxoQs3QCxogrYnm6WSso1CHZlo0M
 JaGpZJmI0giyX2M+H71IX2J3CopC6SKKSVb4NMPVv1BVWqJ2gNzMybcdbmrMFVIBixXc5Jo8=
X-Gm-Gg: AZFdTZflGsjTnrdKkxiGv0gyk3Haj+vseXhkvg2ddC62EqYTuBpl8dh6GT2Qk4i1z7J
 vK3KCSEyA2w6PfvgZTg6OcYuj5rLTzrP5wILXhXlDxnuVy6nfQRqZWbdy+wpmhknYCFOxBVDsJy
 gzcAIAjS+ESYYTmv/TTCASHbmosdJG6SKi4NPZfZdTVuctVTpNmJdFvRQMzesR639IoQ8NO4s4O
 ctEXAam0WGmIbbGVUfHl/PFWjhul55XcPIiV2dxJEJyIZMAPswh1kf3ojYGzPCzNr2Pb013oGAF
 7d136ecQuYuKtZnZe23JZXV93bChSkFwbuuJ7+Pc/cmL8OCZTCpKyXprEmnoblYBYUcH4sjhDIo
 81zD8XHTN3CmqckQKJs616JmfTCcvgHiX02LpyTrwQiaVrnoCPmG65NaH0gwTRcrxJqW5ON4=
X-Received: by 2002:a05:6122:6857:20b0:5cf:ad27:3a67 with SMTP id
 71dfb90a1353d-5f1a182e933mr564685e0c.5.1797338044743; 
 Tue, 15 Dec 2026 04:34:04 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5cf:ad27:3a67 with SMTP id
 71dfb90a1353d-5f1a182e933mr564661e0c.5.1797338044324; 
 Tue, 15 Dec 2026 04:34:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578d478esm53346366b.79.2026.12.15.04.33.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 04:34:02 -0800 (PST)
Message-ID: <58abd2e7-8e0f-4726-8005-2de95cdf8006@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:33:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
To: Nabige Aala <nabige.aala@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
 <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXxul3rMs2VsFG
 BruXuyuvn3M/yHc/U/BXsPKHulAQb7ZOPITi6c5zqUd4L405YlNRS6jNAeMNd7yX/rvMPxk1nMg
 wXe9tSXl//eHMg3MTPjKnI9XOLlzmWc=
X-Proofpoint-GUID: M1L1Qa3ySs89Ndc6rqgP5HGCnvfhoN1L
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2133be cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=c2b1m3NVJlNk683j4LYA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: M1L1Qa3ySs89Ndc6rqgP5HGCnvfhoN1L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXwgCYg5Ww9Z4n
 6VaB5djnRd92RsdlIawo/nl0NXighAutSwHfmIUPYhLThDtqYYvR/4liZA8C9mQ0lGfpEDag01E
 JAVISYJPXik7gBmNvaJIhntZeNlD0wCK6xOL9uAUpYJak1lHD5s4OjG7iP1o+9QTapDCYN/rpnH
 4vIrScf3xetau8URnB4n40b3TBZej0+D1fgsM6szUo7T2BnkZc1JPiRFs1V9fjIIUfzI4e27sDj
 x36N8X/aahK4qvgecZoxoKFV6iZhYohk/MNxIoMXfwbozFKnBJMkdXdi/y1e+b40viXNQynalcu
 oDMQqu42YCK5Q8+8vaKITQY3+85QQOvrX9pyhVQzneEITVmLeDIbbwDbocZgy+0mQXsbVs3otlr
 /H5/csuxK4ggPCCHaNxVHKePeSujnbF5IimzPvZnAPoHaA7JLd+SD5/FFe4jF7ZPzqEGagMGIVF
 MzX8BF+maZbueE5hZiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 8:12 AM, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
> their shared glymur-crd.dtsi.
> 
> Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
> PS195 GPIO11 is pulled high on this board, selecting I2C slave address
> 0x48. Add the three HDMI power supplies with their regulator-enable
> GPIOs and pinctrl states.
> 
> Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
> PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
> connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 147 +++++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/glymur.dtsi     |   6 ++

There are both 2USB+HDMI and 3USB variants in the wild..
I'm debating whether we should go with a DTBO or a full
matrix of [glymur, mahua, kalambo] x [sip, cob] x [hdmi, nohdmi]
DTBs.. anyone, opinions?

Konrad
