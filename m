Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853D1606A69F
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkbakbW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifB7NIoN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED03D10F606;
	Mon, 21 Dec 2026 13:44:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 187C710F606
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:44:32 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBiGe0436520
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=; b=fkbakbW485BblQRS
 NM5X4sglaBxm0ZtfJvB6Ux8TSdS4Rg5kLy7nJ2GzbtbSbLA8+27Bdg+3TV6XPtRI
 3I5g1ER84bP2VGeJWXXDfppYSZBgXbIjJrw0WTjmWEITNJBNj/AZYYi//jqsvxOq
 8o6dWf3hfYI2llb0VgtdiZgqHlCfB1kD3dio84BpnNTnY2zUAWk3wpQrUHpJ8fBc
 tubN4LbG8USZcJIpbCAS2UEWthrA7ecbjyPTa296Zi9kWzOKnmVKEMJQiIiVW6Qy
 OlUSJT67M5z2lXM8thCS2m8JdmQNB4NusFK2/DUELI1fxaTOE8XJQY8uKUCAPYRj
 7TpFZg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge8bnd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:44:30 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-5f039dba81eso48330e0c.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797860670; x=1798465470;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
 b=ifB7NIoNTORGxeMGlH6V9I0EmXgn2/5HNP8270liWhI+8+rVu3e4Qce9vdWVoMkES4
 O5Ybb4ghzBE/16h2QlWo8hChkq9nj6NTtY1yxFJyRf3LEJvBvd1am4xY76+TmO9ySmPl
 TRg3LiiGsLK5VItLAUw5kY2S6zuHOjC78MQZWEfWA3OLeRVMFi/Sg5nILwZq9ThK52VA
 MUood7qC7vYVT+ur6Gc27VDITTrA7WmeRCva1e2ROn3BvC5zcBoXNQplxzZGbWmyU2SW
 YTWio7Swi4CLDGZEizs9OBPgZlmbuB4PKsdo8JINcjhO9WK/swQHBdQa2hJme5R7qHXh
 VoWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860670; x=1798465470;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
 b=bz5FUMIPsRjA2jSV+BwaLexxvcFRQB/gkshcxqW6WJ9M6h/6rzYeOkbGEdtnu4QKRr
 S8yYFP9HwhiGmDAOSjE528XCFfIPt7tBECuLwYd4nVsTWgO3qMNZ+f+u41keUxvWi6mS
 fQPnLmbYoWA38c/kaLx+ULGltFhz9/2pt15YHRyMp87A+8dJclHBdejZrFva0zPSNM7r
 EtWRB3lkmSl2/egcIAUYK2+eeGrfMA88kvX59VVd1RYHNq5hlaiL9VYVdzkL2VAmYuoV
 o/KrFCRekIlGLJImNDnpba28OBUqTABPCAf9wuBtIgaX2663NvRZhK7s+ucZVXElNISX
 sz7w==
X-Forwarded-Encrypted: i=1;
 AL+hErHM12u95H/GJMonCNt8FRuUY167J5FS4CX4XW7NupFuxKAkkX+4gCrqaQMg7qcWXZKC9o5dOMb5k/0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFTIFCHtS7kbliQkYQj2gkh1logn+9mLTpky55AixbDTvWLo2nf
 aXUc0cnV8rUaVdOffoTIs/7qGF5byBYrDrdqgd/IQAyRGPvRuE33/aoNrfdvPksVVkXTiORG0CN
 8+2Mp5lKCXEIUY26ekNpKTmE1znFh5gtkWxXGecfMzWu1iMnsrTuDA8odrYzD2CgZVVpjgXk=
X-Gm-Gg: AZFdTZcusjVxbnB1u0v7OTmCxs06IMntBoZlt2xjDdD7ZbnIpX/9Qhl/tX9b6XiR+ec
 L8E0Zix4ap2vJJKZwNWyZ7YAusbCJiw+l9FD79bbtkg6KBmPfOfwrHv05pN9KvMpwSToibxs5OT
 f1yzAsTXuad8nFqZxMrWeQtqMX+4TttBK86jq791JDGDS9uSnH76cT0PyjcSg01udCMLGGGs75Q
 Bpo/C2xJjL+o99kO2R/XIzydf4WI6BRom73+cL/9geR6QA0ofuzk3kWShpah3nwo7KDhG5MakH0
 KslXF4K42XrtF5qifF+Krl5yGLgPbTQIjRXGVDSlT0KcOpVZfNLyFef258H2QUYEisgz6+GEUUD
 odbGHyASfsk+MqJ6PkHhvoHSyLfj8Jl6Ot99V3CitETSbewlnGbYM/GcEmPZr03o1pBSHhBVnxe
 kSbN46ng==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id
 ada2fe7eead31-7dd9019a3eemr2066594137.0.1797860670310; 
 Mon, 21 Dec 2026 05:44:30 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id
 ada2fe7eead31-7dd9019a3eemr2066572137.0.1797860669875; 
 Mon, 21 Dec 2026 05:44:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d02e5279d1sm962527a12.25.2026.12.21.05.44.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:44:29 -0800 (PST)
Message-ID: <f076ca13-81b0-4192-80a9-b6d5a9cc4cf2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:44:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] arm64: dts: qcom: Add OnePlus Pad 4
To: nergzd@nergzd723.xyz, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-6-2476ee171ea2@nergzd723.xyz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-iceland-upstream-v1-6-2476ee171ea2@nergzd723.xyz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: D9MzU5RkQhFBtpAY7_omAVd6w5dEsSM1
X-Proofpoint-GUID: D9MzU5RkQhFBtpAY7_omAVd6w5dEsSM1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX71rLfeDHnHiM
 6oIm2KCMl+F6BTnC8Z6n+QlLhHkgf3nbmZm1fwtfNImSmAacf8Qm6dQwYGZM/RlBbnCHZ1JvO4D
 vXMP2V2PhJrdlD0U9b9U5uL8SNTynaU7/slGgb2UmsAvpeR/wgW9ss67sFHdoC1Ui67VYwfox40
 4ZteUkNDEsFTxa61mKDcr1/1EHZNChb7g11yjBCg5r6ssEwpzNEOXoYawwyc/WQWOnVRrJ/xwYC
 +9ZgSQppNTjoY3CXChBbM1PveCeWwAuwR4CH6rZjL/8TEEQI1m3nt1wfV4yKhPwPDZL5z1153Jj
 gZj25/EJLezeBwk5RSOQCpCjQzkE3TLsEf9ZxtjyAdPLoPNxy3+fInmzvux3j14BpRdY8Jln0/W
 zFIkRl1zAscb9lY6e2fzta3Z+FVstUNxxiyPc/R7+6YodLCo54PLaR/tk9/IqKKJz2gkTXpFi9X
 KYhm540RvkxCYsXyzzg==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b292d3e cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=_rQJ6ve5AAAA:8 a=Lsq1y_FD03O8s14b64QA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=7rFmtgtqtz3bGJy_kAKm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX9SZRWMykzVRx
 MOmVGQT9tsDGc95fLcoeNdAvv54BZYuPn2PfrFQ3KkdkzC1Od7OoKlvklTcodJrLo/9av3PCrTZ
 Bcy8cmgMAt+lKG1zeEhtOpGtUuy/lY4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 11:27 AM, Maksym Holovach via B4 Relay wrote:
> From: Maksym Holovach <nergzd@nergzd723.xyz>
> 
> Add the device tree for the OnePlus Pad 4 (iceland), a tablet based on
> Kaanapali (SM8850). This variant of the SoC has no modem.

[...]

> +/* Level shifters of the TE lines of both panel links */
> +&pmh0110_d_e0_gpios {
> +	panel_te_shifter_default: panel-te-shifter-default-state {
> +		out-pins {
> +			pins = "gpio7", "gpio9";
> +			function = "paired";

I'm not sure the upstream driver supports this.. although the
bindings contain this function

Konrad
