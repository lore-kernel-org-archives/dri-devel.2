Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F54C606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHEwBMXX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvTAOBgK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3BA4112B23;
	Thu, 10 Dec 2026 14:01:02 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D79EC112B38
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:00:48 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAAJIn02667649
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=; b=YHEwBMXXL9/ZWSnR
 4PuOzsl2HFewlF8rhd7E2KjmyB7kC0tqFnynjutHzbBCnEEp2DfBOPWBQmIoJ/Ul
 xCFSK08fNy0XdkbBPDxxe0QNIqqCDlPTga/5IYzqMIaFwY556nlOho/1Rv9UUFEW
 3w2IdXWmZAxXZ4Qaa15W0b5J+pR1FAy6tQXwSq0KWzTrgsS8vXYSz8H7JPE4DNJq
 LYF/Jdi1hp5QC8YHnIw8zh6P4+aBrur5oV7Am51hTDZ7Zq7phMDQyLm5deHa+gdN
 1DRSUFLEpnWqgrXFNzewZmijMISL9mTTn580irprOt5skPI1MjYJVa9PzB1qM/WR
 6v6ICA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0rf4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:00:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5360b8cf8f5so3982731cf.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796911245; x=1797516045;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=;
 b=hvTAOBgKL7VT4zFPPSb3kF9hec9trYfptxf0X67ReYD/oyZ19w33AUiV5v/llcGP2X
 fd5dDYXMmC+Th+FOmoVGxdMNJYuakfUo4iKRsvEg+Cs4xj/HPQatPddj8jh7VZ7uc/Yq
 pfyEmGprQfdu0kXJ/iYUklBSWtwJ89UjC66MdW2pEnGkpb/ZjBE5S8Ljt0+7xiw8kEtO
 2j/FKvf99RKSEl7OQLane/j1xvJOBLvRTFqki/3TQ2stUZiZ30kVwqEHTdVRal6cxkBk
 1v/KRBkAHPMtbtG6JMwNISOOvYPeDLjz5n7KRsomC1cVO4xId78u4wLEjrRMJviO64oF
 JFYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796911245; x=1797516045;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=;
 b=IGoM0fzX9/7oQhkrcnFkYrB+dYiElbFGb9xzTiK75cT2ONIpTAQ7m1H1S62K57qE5C
 Yy6C+z9QigPXXRE440ZZtDCo9LzcKdk3IYilTgRYSCKrLkZukcLzQ9P+R7aj+I21i/XT
 elDJewUAEZDUPg8NW4C4nOTg7k+7O3auKewi7ZGISNGTI8PVu52J1O0UWQvpul7vYLrM
 DyPKFqImoKTa6NhrzWEA06mGW5RWMKOUfIUy1Ry69Nq2lwazMu4tDstr9Z/iv9k+43sf
 lZ6WgWGDGdkxnjgcK1d7UyT764pXhARCCJNzXRdnQPwRc2Uq4BIdMqlJV5/MjXmgkt46
 vbgw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZQeGg7UOf+L6YmB2uw7sHeLhF8zpuKJPOz/yibar1EymyGSRG3cu8RMoW+dnaRAAS/yZQjL/Lm30=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z829xRCZuzdXRgP6Sochtesv6olJLnUs8FvHUhw03sL6p+CPMiu
 c3UUHjZEkCTg7tTo4U9ct6gUkICrP/0emxTK2z3ChjDgy/vmGYETMR7vjdJf4xBzI7A4oaLO4ST
 cA0Lb7Yeg5SsycNpUhm2WmTIL4Kali0IuRhQZgany4kQ8aFQA+dkTNckmj9c8vRnrZoYTv3s=
X-Gm-Gg: AZFdTZcyAtc7mJkpLaIds0Uaxcf+5cAb5vv1l1qYeeF+7HGAk3Kmw4Et4BW46HXimzP
 W69rgp4Ie6JhAiO8ZIOoJHfZyYt8KB8L+GfITtIMuAILAkgt5RUYREYvIN2Ux+bCWvkzLWgTneC
 kM4K1G4SICbPqRhhveSihWQuX+NayEOWvIT1XSxh+2xBWozkzQu9+hBu8AddrpJlt5mEkHYjuLf
 kU69VtYy780A0M1bt8uSKAod5GXYsdjLtvmuma4VFC+eotdC+MA71nzaBfgs3phmkcyOTAuMs0D
 DD5Q/tsce/TPbIxzmcJ7sc08hxyD0ZcnloMGqhroj4KYymQpzeyk5W3hQviMUvJEslm4SDDc40e
 Rr5++tzUgvLBwPIo7hN/86EIzxVW8QoIhYnaKltszz7qU3uqYGrOUIq/nbSpGKgBR7HED+Yg=
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id
 d75a77b69052e-55e84fa7380mr65813731cf.1.1796911245287; 
 Thu, 10 Dec 2026 06:00:45 -0800 (PST)
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id
 d75a77b69052e-55e84fa7380mr65808511cf.1.1796911242120; 
 Thu, 10 Dec 2026 06:00:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bf7ce1sm193523666b.39.2026.12.10.06.00.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 06:00:41 -0800 (PST)
Message-ID: <904d5a6e-4426-4046-8062-fef9d50a613e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:00:39 +0100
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX+n5fG9R8vOsh
 Mu5Ns6dkksS2dHMJXe+BjmEOhn+Y5Ab069cSqBRYm7/UwhbdDQyq+Wo4f/vBayUGB+duvlyHhjW
 480w82ytEzlUxnxIcYn1yhSsdGqPQuNeYnk/qUrLD6hiyqw57LIflR104UKKD7aVG97rHq/IQGG
 mtyuyiDYCIiDhQJy7/8irFvdk2/HGDehIUN8ADm4nEl9j+duizdgbRoxPGoejrT7BDH2onl1QHR
 gTNra0jAyTpABtmAPrCyHhE3q9cn1MMDubNhCMYJSaTVDEWLz2GpeD/In5du8Gc1+S/5TO3bQte
 kGBygDeXRkOGkk5RM2HtjXEQGRBVYR/z9WRCppnDtelRsixXK/0oQlTsKhsT5rvPrj3gH8MckCS
 QW+1YHY4Oq2A8HToIQt5ynWFOJx8EFOAkKJhcges6VCLyp9FGZ7dRX4eHsOSiMeXY9YCD337g4Z
 Yikn2UsTashUS/8Yvdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX2dFGWeyptnGf
 4GvcXtXGL+Qncg6LNCod8L3RwPx0dBcZ2mTNGgGdOKGUZtSKRrsDLdp3HOIqFnAEZaOjhlNg3y9
 uMxoWMQMbyJzQ+n+f7tg6oDMhTtqkt0=
X-Proofpoint-ORIG-GUID: hDrykXRNMB-Fyv6lnZDExZs7KS9xyfJr
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ab08e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=dwSrJAkDpYlKAi3w9eMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: hDrykXRNMB-Fyv6lnZDExZs7KS9xyfJr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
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
> Depends on patch 1 ("misc: fastrpc: Place SDM845 SLPI session buffers in
> their SID window"). Please merge this only after it has landed.
> ---
>  arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> index 97897dd1ecf8..f08ec998da3f 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> @@ -3525,9 +3525,22 @@ fastrpc {
>  					#address-cells = <1>;
>  					#size-cells = <0>;
>  
> -					compute-cb@0 {
> +					compute-cb@1 {
>  						compatible = "qcom,fastrpc-compute-cb";
> -						reg = <0>;
> +						reg = <1>;
> +						iommus = <&apps_smmu 0x7a1 0x0>;

no dma-coherent?

Konrad
