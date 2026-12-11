Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EDE606A339
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bi6wm1HU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31B4B10E99E;
	Fri, 11 Dec 2026 14:07:04 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF4B010E99E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:06:53 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p681130762
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=; b=DCzJ1+SEl03VFKTJ
 xovgsMKK8HbDvqHvirHf8p609C1uQmoPcFrvcxD8gwzIw6jsHnx7YgV6b0Ly3pHA
 0+AU6ll3zDnMmiuaRLKmEtJc4mmkod6656i2qpXEMiGZNnYl0RiwxnFqYVRz4tDc
 LH4YFANV+r/XGzzOoHq8x4QIhZ6sUtcfDPGDXo+RtoB8Fqpm6V+LR6nBbZS/BsZq
 6fqAVnB7ILy8zXGp/iEo8vGPWHDmNaa1Xw0FQUWJl/PMdl4sFnu+WEy7pN9cH6yW
 IwHlmn/iXUSwNuqQZUSAiT1iX/AQwIFyIy5MFIylmFR5ye3InJgMpQUGHP4JNVTM
 2ST+Cw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hj73-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:06:53 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-73a1cf1638fso42467137.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796998012; x=1797602812;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
 b=Bi6wm1HUuip0hYw0wqkos18Ud6WS0gdPWT25IRBkttkvyMksDu7UJMyrli1iC1wv7m
 ixM4IOKXQM80uvmIpDfRtJMCPf5RZq50YcyrDWctcizL/tpG1F5xyAHwL/aG/hi24KIn
 81764EhJN+m6foJ0hNQRacSUvfJhmFznPkuZMwvDIbMjU82n8bBiEzDKhhuewQFF8taQ
 m9iW5IakdZeyQHkPwTJrzgy5mZjTRwr0BkNJ0eAcCl0LpMpFBbxHWRkU49IoZ8JvvCCa
 n42iv77GZB1EdJxfKdW6nVnxCZZ8IZQKTxZuOuc3NoV1A43rK0pBdmWYXO1QqvIvzQSj
 ZJjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796998012; x=1797602812;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
 b=EAXK1LZfktsLgHo09m9Wh1pwjrsW6rkVOZzciPwJGHma6ilAkhHxzrVhWMIju+1noC
 z+fQ/mwnJ0YKZL9hhjd0iMeOWVSafPPzRa1wMONfmkUYazrSJIXJ0bXqzb9lduX0sCN9
 305VAfNwUG0R83Cbum3XX+FQBNaXF4G1I9ubdIAgqoNcO/piUpJFQbekMlRmIxoGnjEE
 UP6r/tLU9TgYVg6SR9CuHxVgA0PKigvuRU4zds1tkmJWXeszS5UfGKoX7ibmom7u762T
 RieUZ+FbLPdUxKYa/gpGp28Uy79P3DHa4cmONnAcKQzLgvNIa/T0UpsclDOsbvp/FNhe
 /h5g==
X-Forwarded-Encrypted: i=1;
 AL+hErHg+emojBVum3FEJyZWnbqfZHD/4Y7EGF+36/I+GLlPEtHSHZGoJnm1KuKiSNVe29BpjPRDMmDNkIU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEwHKWY3dZK0mcdXlQQv7diqiYWh1I+oLhaKs3jxIBQk+gv16LE
 kgLSyMm8VZYsr5ngM3scUKKlYW2zXV/FhxA8+E09KjYJ0HtEewX9ALF+paHPS0W6hq+TKNLf/qh
 GP3TJagMkpfLdxh5WgnHDV4rMmX5plIJbtxLJpMLAavU8uPmUp3CrtGEs2iGPdDu28imq+gg=
X-Gm-Gg: AZFdTZdzMedqmlE4NtdgQ1XuOAqoJWWRww/RWWdfZrEBPDTMHFBfjomp0oFdo+YF5Qv
 s/HByfE20y6lKNiriqXQgxbWuycijiNn2XIG7kjRqagSi2ejmNNSWPm2wvCz50wbiPlW7i0zVUp
 KugympIuZOMtyReoOLAgHQYZzcZmg7jRvHngULJYt9NUL8KKh3aDKJxDUH8cwvnn4jSnSIisoBp
 FzYGNMkF5sFgP/R5h5CKrP0uhhQo63cGvp7rkFfT6Plsws+3N+u6kvP4q9pC6pNC3zFye7pGAfc
 IlFefiV2xrKjLvq31cH8MatmT5DtszQ3SG77UTepscvLYvEYgZTRytEI6CK7gkdlEfpnON+Se/l
 VDZ33Epq+QGfO3R+8eK4an9Em+mR5qa1Vv268Tmn7G53ywJVuTmMdlf+hB+Cq5c+2IoBIWbQ=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id
 71dfb90a1353d-5f0676cf77bmr2027958e0c.5.1796998012180; 
 Fri, 11 Dec 2026 06:06:52 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id
 71dfb90a1353d-5f0676cf77bmr2027879e0c.5.1796998011465; 
 Fri, 11 Dec 2026 06:06:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0aae72bsm85251166b.51.2026.12.11.06.06.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:06:50 -0800 (PST)
Message-ID: <19cd05c9-f7f1-4292-8239-68e87ffa20bb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:06:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/10] arm64: dts: qcom: sm8250-lg-timelm: add SW42902
 touchscreen
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX+wO2PJ2wJ4nm
 gDWt6Iwi/PzN467McekCpIvrHP9pGsCawud8iCskKQfwShqPtxyeLHz1WTTyCFOK9+fGWmLNJiS
 okCkNaqB2t40Ai+JvkccUqWTWCTZhaXHweTG/dxOXDH+7lyO/wXuhymoEE/jq/wG0C+4zRI50vj
 +5B0ye7bdQf+4uOAa2QqsBOG5Y8z2oOzjMiQa3AgzeI24HuHSAEuSVpC+zKazK92Z3nf9XQrWv5
 8z3yAjwZhRvCYhiHTWnUMIu3dGnjNfzGhlwDEVmfI82PYosz05mErNybEYY7q4e7/XSIftORCuw
 hZF5h/f+ru0QjuvqGQzEYW5L+4QbrvBWXYG3H/4LFqc0vcNlTA6YQBvbyHQbGjgv1AK7tKGoDxd
 R+F0DDrhhUBa05wQPfBhzJs6dJB0XremnIPeqycnJFWx/gQrAWG2MPwTYy0Jh7Khdu0WgJLNT2X
 /nMg01HnON65VQNQkdw==
X-Proofpoint-ORIG-GUID: 8GEy3FLHZv9XzZSf98xrASUlc0F8H01g
X-Proofpoint-GUID: 8GEy3FLHZv9XzZSf98xrASUlc0F8H01g
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c037d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=Y8ln4-QtFXwO-0fGEvMA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX21QTBR3mtqjv
 muDGoXjFimIg3BqZJ4jYe01wZfUh31yohAOWwg/CAZZvCA5zsvj5gmkjCLOfkNymHA3+an14OGc
 Ublwc1fqm7HpTqzDHXahOn6/fJsl3c0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056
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

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the SW42902 touchscreen on GENI I2C13 with its interrupt,
> reset, regulator supplies, pinctrl, and native 1080x2460 touch area.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

>  &apps_rsc {
> @@ -461,6 +479,29 @@ zap-shader {
>  	};
>  };
>  
> +&i2c13 {
> +	status = "okay";

Keep status last, please, with a \n before it


> +	clock-frequency = <400000>;
> +
> +	touchscreen@48 {
> +		compatible = "lg,sw42902";
> +		reg = <0x48>;
> +
> +		interrupt-parent = <&tlmm>;
> +		interrupts = <39 IRQ_TYPE_LEVEL_LOW>;

interrupts-extended = <&tlmm 39 IRQ...>

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&ts_int_default>;

property-n
property-names

in this order, please

otherwise I think this lg

Konrad
