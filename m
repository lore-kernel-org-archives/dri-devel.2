Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30ADD606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pSBNfszE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jplkdKjW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E80F112B31;
	Thu, 10 Dec 2026 14:00:50 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67C2C112B22
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:00:39 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAC0Nl64013303
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=; b=pSBNfszEwD2ilqjl
 Gmh2Q6VUz2whcc1+E15d3SG/8vNlEtt1sqUxzmsiDLrM6qhbHCx4K6bx82cW908m
 CYrs3qdoELCmohkqfNDkM4Rx292fIPHpSbkVHSVOEF9khlwS73UPZdY7sgcrZN3h
 0bAkxhseoLey6XXtzy2Rla1dMp4cz037BtcQMiRcBOp4YDs9Y+z+Wla/Bl8Y66ks
 cy0lBgbTL/mUwlU6ueFTeG0DP/0RShUUJdTSOIfZ7/Q6WftYWI4d9dLpvTUVwEU+
 olkEatPTCVXxZ3ODNizd+OFrkstAaNOTd9ER0Ro6JbWzpApeY9TG4XoD1l/k9x3X
 pcU8XQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9pt6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:00:38 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id
 71dfb90a1353d-5f042bf706eso128373e0c.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796911237; x=1797516037;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=;
 b=jplkdKjWAVsbBzFQtuoq+CLrt3E9e+CVzhssYIFGBpji0wgkFh5nfyfSMQYpAE0401
 +CxuO1GD33rgR3ALDFG0fsH017pQuENezhiNAqh+Pd2lfrYx0dk9zlwcBS3NXcPcYfjG
 Jp8Xul0QjKtFWW2RVF4Ks78XHLVvd5tBjGzQIqZbPBh1GgXrdHsojDaQ/Mls5kRWgaOs
 oytBUGqenz1VGRtfly8GNvUz2i9T52KHbofP+RcnNBVArJA/UbPWXBPB+YDN62GAypzV
 9MFtl9Ce4EGrwGkZ/dGKrmTdFmi2AT+NXJzveF6AmlyaMPe2vqM5xZe6vjD2ur619CF9
 nDdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796911237; x=1797516037;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=;
 b=GfiCUvhCptJ7pHwAjHHtpDpKQOOvWTKpCFszdIVanI0ZByTr+WJAKKm/FcqH0zWBva
 +2YrIOXkJYUBKNccZbJc2rsIXci/RXttceAxNa+BBqNbeXu3y2aCPI4UbLunJxZg/oUY
 FoAmz0hVjhm0C79VjjG7iZqfM4ykSk0xvo/WbjfRjRiZsC0R87gwRwLVaLHOy2fk5TBV
 PdxyC0zQkq6lS1vv61e5vkQTDBabjzk/RHXeC1fzvp6YzZlkM1baOljAxxKaIg8IiKD6
 Tm31x+dG/cXFo/IUDjOy1ecJ1xU1qAPpmnyR6L/P2RZ1EFgTbrjosu1yaEI6tby3uKC5
 v5sQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFR/UhWL0WRzEdpd6xYAUOaHxlbY26j/fAibM+ujKm/IbFQNMIMwam1PPKDnq9a6eey2BQYZp9Okpo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFEWIMZ3xwn1+/htyGnOeww6VyCjCgeEUObvGexa+d7Fcu8R1q5
 BF5u/+epM+2P7v19TPFt7XJWR+hm5JDtNBcUXib2Gtihk2cdTwraBql2WSwiSQ+fj3b6RoV29GH
 Jjhqon6wE7thlS5zlQDTT/gMSk8yrUSWMjdiXt6nD+XivmqU4tNgTnGCg7JaDVoIDJGBdX5Q=
X-Gm-Gg: AZFdTZeaVTZUlZsDNldee4Vs17Nh6oL8+VL+CCebr2nsvB4wTQSJIL/UQFBNHKRgGzx
 mIdnpuDlYHunC43Evmh/RwOe/ES/nYQ521qYwz381dPy361cwXGHy80l1/XLefNkxEJOtDWDZVv
 BvozCpcOEM898akP7jdqmHI03H2MufsiV9u++70t+w+z5qmdZUGTfFnCMF5hcJl1IGaeRHGyTCu
 ZwgvMXyGNrqqsPUTZn7tNl8ZGMIF7GdIpy5FNpUDYTrxCYrrLojlK7LW9xMSbKwxP9wE7CQc62m
 YKJOAuBVbwDJ7qvK8bwsEJrKHQEWdpQ0uqYdFpMuzKh5yhrOLNQmdxhNtAfAn3INjAOiYbI282K
 yQwbFPJGtoJIXZkvJwItoEukvSNs68PU1S9qytWYTHgftTlLCKXGNeCpb0hAhe0OSuOGT3bQ=
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id
 71dfb90a1353d-5f0531de186mr3306296e0c.2.1796911237507; 
 Thu, 10 Dec 2026 06:00:37 -0800 (PST)
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id
 71dfb90a1353d-5f0531de186mr3306264e0c.2.1796911236875; 
 Thu, 10 Dec 2026 06:00:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bf7ce1sm193523666b.39.2026.12.10.06.00.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 06:00:35 -0800 (PST)
Message-ID: <76d982c2-f507-4452-a868-ca2f916aa8a8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:00:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ab086 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=0eFkyRcT3oXonzHOjwQA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: 3n_Yf_E3ZBm16S7ZQqxKNGXbt8fr32Yn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfXzBTk3KYLj2b7
 mHbVIkApaSAb/BnpltUiVO8LA1Xm1pdGOR1esCrkJegi4kmaB1jBH79xCvweLIVIz7Ds0rFkUy2
 yxxTmf982FGglA0/3B7UTDslqUkHwihpZzYiHSx60tq7EK2YKItkxVOSEEQIMVE9aaXZHfIInRy
 yDZ57yk/t9ISWB5YoU07ZQ4lesjUxwj3Mx71Dqqe8q14szGG8g+Xjs2f40icayynlhbcPKKjLFW
 SSBKKnWDnOTcw8JTHNw14HMUADTPA+j8PR4Vk/HYcM5eiqv+p/vd8ohr25iqi+heBde8AITaUwM
 6muC25WjQ+k2eL/rL0GNNHqXhFsbQFdLeixL0ID3+jYsz2SEl9KGMwlvnpeFXTvpJ32OCt8xNb7
 tLPkYfY60gfOuPoEcXH4qBjtwylMnBE8MEZT8kieyooTym/nbwprhfv5TJkbHtNv7f9JEarRiyl
 2pdD86Yk1MzvKJ1zQxg==
X-Proofpoint-GUID: 3n_Yf_E3ZBm16S7ZQqxKNGXbt8fr32Yn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX7aoaKScqHdJC
 6N+NE31V9NNt7iYWrbSrp4LYoSzNY3mLTdHZW51UavbuZ7t8XfeFdU0az0bid3kicFsIQeUomXL
 zDwwOVxW/OG5LnfAIb9QRdTN1bULUkI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055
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

On 12/10/26 2:21 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> This depends on the fastrpc driver placing SDM845 SLPI session buffers
> in their session ID window.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
