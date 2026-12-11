Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903D1606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMVaK+l3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F32301133F2;
	Fri, 11 Dec 2026 14:08:05 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C59281133F2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:07:54 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pIB13882523
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=; b=iwPzOWkGZ1/uRUCg
 FGJ/Dmu8DBkRx6JeoafrkTA1bIuMmlmBlkTRqZp/YmjRub0Zm83/1TY4JlYpYz6u
 Z19VJ+LqjV5ofTTlpqrTZSo5x8ovY6+EHmUrGqMLpTebXI1D0+7nxxiEvGAWj/D8
 EnrJyHa77RsEPClF4khpMYQJ/9Bp49DJdw6Tbs9zZgWCJ24cQg9GITZelLfp/Wz6
 pFr+RlQysVPxS+G0Ilp2i/Bbo5CNnB3PTC4YonyCWxv+1yLihOu9wkO2LDxSmi4B
 3fqO+3FYeeShAa5JbXCtIytL3poDkOBrtWNsrKtCH0eWZNGvTENx7zVJisFPcr+W
 BYPdbg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1kgk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:07:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-536540909e5so2809681cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796998073; x=1797602873;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
 b=GMVaK+l3mnrDzbxuaVP9+Ay39AsmIxl9/lk1frwQwMXybbPoGgxhK3k5GmmUP+enfV
 tuvFp4gg8HfC3alkPqRgAtq8j72NiXn+2i2aIjxcC4IodHK57W7A9mo3MVPqh0r7k2jW
 fJyXBpkXNPvTI2TEVWi3w/je7gZgloUUclltqW2ZqbwVrshSpNjl/KvOEs92dPPofFEq
 DnzMp4W5kTI+sP7KgAXaEN0Ov5PA4DsF1JqP1/KZOBygxs6IuXGC6x0F7XOtBV5Erl5s
 Ql8rtzB+s5kktl4dppcJNijLwFN6pjFxfKBxw0/9VCpLFws4F/K+Nyt+mS9Bh6OxFvoX
 h1Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796998073; x=1797602873;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
 b=HkULl94uw4OKgK/CLcCfAZTDtsIqZMpaCX69XlVMQWNRt/41cj1hM30BHoFQYO7DPU
 M2fIiIDP3EUUXnhmZktHy041OVSGf/xxiYSA+s4Eycq3mFzYvPMtpyiA0cOhj5PAziZ3
 Uq2vr1U4MagDXuFBZHxEPiw61e8jMJFQGD8ZiEBOEyB4NYOtTc+7NXSFpKplsNkSQHBF
 HXus2jvRc6KxYcjGMG4UV74kKmlafu4PjuftTK8p0kA5KNtwv+uE++7ntj0PxkUPkeXS
 aeZVHXDu2gO9+0p1C1UNcyAC23gy3eZSIOqqcO3gENXEe3FQQWDO+/VEwjqeed8PzKLR
 E0yQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF1NC6wdTh7UzpzofQ1oXm745ZYIicwafqIXfex45eu10Rv7UJDfSpSlo/lAo19kxqvAaI+0x9TRhE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8lmBNEyDQN+20oUOWunP5Alwz7JIkMLiri1p7zcL9mbBsky6QA
 KPXGO4qbYbmEAqvGxKqJy+oADL5lqBDlBSZEkaw8iCNFT/2lR9dOIehxa0UTMz+CoVc5jUvRPnI
 s4SHo05lkEAnK/p5LEjkSPvvQzi7F+4hJNepDZpJQIoYkYGhQoF+PXNXQ1cRm5lfLUWc48VY=
X-Gm-Gg: AZFdTZfbAajXArYMat8XGBLa5g6QCa4O+lrTSW+s9yKq9AZT52yfQnUP7ecKwpIR0np
 jF8tfb/sj7KShjFkjMoq31Losw2A4L4sEXqEr0BYoWUyUMI4bYWHkVTa0ekIbVjoWK/CqcR013g
 hR8+SZ+1foQvNuiZCzERTU0Qj4D2ckLI5eLxG4hIy/y8Wsg67QZYNH47Oy3m/ulo2IGL/My4tYa
 o0oO+PgJYprmFbBVnjy7cxM355Jw55RA6XRBgwwOActIl8a5CxUaOTyi9sPYzNYG8shrU1ID+6k
 6irBV0+WnU4ee/GoukblCcH574JcJO8xyZ90JZvpx+YJezGZ5RycLHZV8OO5veHfFEzfI3tUaLU
 LFqylOwp6Vdd69mMd6tfyriT/PAMi/FBLA6z4LRefFMABHiqI7V9SK4nu0ES9c32J+xyzbKA=
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id
 d75a77b69052e-55e990f592amr43983791cf.4.1796998073177; 
 Fri, 11 Dec 2026 06:07:53 -0800 (PST)
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id
 d75a77b69052e-55e990f592amr43983201cf.4.1796998072523; 
 Fri, 11 Dec 2026 06:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0950148sm87333966b.29.2026.12.11.06.07.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:07:51 -0800 (PST)
Message-ID: <d7ed41fc-44d6-4cac-958d-5a6e2bf0ca0d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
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
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6BYPu_aEo3ujMY6EXB3iVELiC5UmmaPQ
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c03ba cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX27GS4UZE2ruD
 yDLr49NUgE4yuKIO4x6fDgprFSPSSFxS2N0/dC2zxKMp9SfyKQWoNXCdvY8BvO0+0gjwOo2Uzv3
 mwsl6YRCgFAOBYVMTBEUoZgbvLZdEwmlMnTEJzPatb8iQVIk0qjIYOPsANB3wxYjeJS7/77ZVvr
 aR0VLrnjrh13gP34oOZIwdY2vbJonzcj7Nq+A9jKvt/22QPCzEtXMQGfiTjvzMmfg7c2SS0YW0A
 Cwo+HqoL3QjIhgj4S+a05nl3n8pNwF6+WblMNnka7zelmrzWClz6tvrENLDqgChjMtyGZwmK2QK
 kvTohE+2wZ7Bv1l10prcypD+ws+4rN6PA6VjzPMG4H7O7okv4f5VXPwz5uQa5LjHCLbfzIKJwgh
 lp3L+Kv7lJmqScsU3Z1QezXV+p96oj//2R6H2LEMXTV1NRSP72/nwQ1f8WdRjHPsdfo6zrb+ryA
 ZAzv1uWl4cfusu+pnKA==
X-Proofpoint-ORIG-GUID: 6BYPu_aEo3ujMY6EXB3iVELiC5UmmaPQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX1vcFyIqb79T5
 kvirryuqdTmaunGnVbpBnDVlaJzzSGEQs7HCVwqU9JUNrSp6JXl444xx4LRpl2rpnCSj+DHekxY
 yESD6WGzRd7YACn7wffzKu5oMw5JtdA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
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
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 92 +++++++++++++++++++
>  1 file changed, 92 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index 12ca5ea921fff..3356099696a5e 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -67,6 +67,67 @@ key-assistant {
>  		};
>  	};
>  
> +	qca6390-pmu {
> +		compatible = "qcom,qca6390-pmu";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&bt_en_state>, <&wlan_en_state>;

Please match the property order of the pmu in glymur-crd.dtsi

Konrad
