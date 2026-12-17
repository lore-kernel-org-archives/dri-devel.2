Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3281606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djk3nqOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kX25kI8S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0757510E46A;
	Thu, 17 Dec 2026 11:14:10 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1028710E504
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:13:58 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHBB4nQ1901867
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:13:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=; b=djk3nqOZ18KC6c/S
 v2s4chlUS5x/QfpgKujeGhou3HypqlJVhhaqYZDWjmr8XRe2MvValO6ahxBNFFMx
 afDoNge5Jr82C2vD9IynFYZPyHFb7vw7M0XPlDZSYJ+XGhwkVPU/snY0A3eLRX56
 a6kirK/hE7Gs1D+nch2jlSNvto3XYa7Qet2P020VlI8KqgREnG/a8bA+4BwSgBWP
 qTvHU6eax37LHUJ3XdWQLcnUwNyIOWKM2uGSCFMpvyGDsASmaKnnQe8MJvFgOA2c
 C4+Vf+S9YWGLnLhF6rQcpVt+G5fknsm2DlyrtaN08LUUlexXC0hbPJAsGuiG6HKC
 6NSaDw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsahv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:13:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94e38b1d393so17396485a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 03:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797506037; x=1798110837;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
 b=kX25kI8ScKMEplhj8aqQmhHLY0DNSngNAOjA4L1TkSI0+gb9Dl7nNuIa7cQiHDUiCE
 mgT82wR6V33jtXHZcRBu4RwAaD4qefn6pd2S21Fots2a30gEcLH8jC7AmSoGhACPQMc0
 6o7BiQjS8InWu4tR1wTf5WYqHC9bGf/BYwXsPVoWMyU5nLfoQk8LTPGs3omscFz64C7Q
 EpFEmO5gUeN4PvxMDc1DpXRJ9Osx2PtHSDQ24q8eURxcxfGhfXCXvbazAC6Jq1x9rxY+
 wT2LdtWH1mEIsJFPrOq2ArpDNU1hiC+m3T3gkBT8QOzCkAOwvZNfkFlPxQdWJMJXxulh
 4dxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797506037; x=1798110837;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
 b=hZYP2iuq0HTbyCnPd/vPBSj23J8zX1JXo1/O/cKsoZusijlX8nUxfXtWesw7Pjx9r3
 S36I1BrZnwA3MHJEaT4Yw+91WHYoUO1TE+FIG/f5BiVTw3kIPFEMcGXFarEqfA4L3Gxg
 s4izmSZo8rJDOZtgviWieWgrHnZplXmWYNn9zy/0Wv7FtbHQpE+819ZsxTDVxC+nVVrD
 oyytUfQDVD9YIUVdZ4/aFQdvk17oDclFDm02Ps2i1dTJbVHo9vGn69zPVDdHOKIoW+oc
 vM02H8JvzPbYD12eNA6zFXuJUUPTtNYhHWOjQ806YaRPcDFzJ+5D5Z0E9Wt1MW6XPLzQ
 tbYg==
X-Forwarded-Encrypted: i=1;
 AL+hErEaZ4Jl5aXKqlkeUgY+l247l1gvdQEdU7y3Yzse1lN2XfOfhdNjE+HT5AEfV31hJBERz32GWYcMpFc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFnaXjEZqwxugVL80ALUmIp8VsjUjhECJ7y0bJAoSrJ2qo2ABrG
 KtDi6mRTGwnPRVx1wO6NEIcDaNxQoyhjgkMAqnfJPTs8ZDmzhgBXRf2tmVaa4CKMTbkzdgbUdFM
 mitpR9DHTTJ9hOnzKEDZld6lEGNrsBp6fjvh6RceytJdfCCiddV6bV+QydS8qvzIdQhtGzGY=
X-Gm-Gg: AZFdTZc5K8kgIzraRMWeykC5Bdb1//ofUJar1LbcCR+tP/vkmT39TXgbUS56NRyVVlf
 jiGZBOfSUuGnpBV4bw+HCCYt+ScqRu3vKgUm6Mdd1/pxs0p7rphKQVlygOAohA4K2rRwfbAW84p
 5UxUyId0YB5G6liw5nSSmaSUFzdKzCZsNfQz4bbnSBuXlUeMcvXUlbiJil6CqPzY0d4yGV9mBKZ
 +3PFpq+uXwsqP1KoXQAn+mdKIvTm0yBoKitKakaZhQ5PhaH1qaDlwMEKiNG6qFt6WhYBXARXji6
 i8ymn87oCC69XAeanKM9jjlTLD/5CG2DWGkpGEPYJwbw6HVHdyhiC1E+dLfk+/lsoVWEJrrnvRM
 zxHKMxoIb92uoe13WJ3znK2OWMowKx42Niw3Fhk7Yj34MIalepJtUT+m4W2XMPgyaynwPag/ssK
 MJ6Ytytw==
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id
 af79cd13be357-94f0f9eb959mr260513285a.2.1797506037274; 
 Thu, 17 Dec 2026 03:13:57 -0800 (PST)
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id
 af79cd13be357-94f0f9eb959mr260506185a.2.1797506036767; 
 Thu, 17 Dec 2026 03:13:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8064d8c37sm2757644a12.33.2026.12.17.03.13.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 03:13:55 -0800 (PST)
Message-ID: <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:13:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/5] arm64: dts: qcom: nord: Add GPU and GMU nodes
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23c3f5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=GS9hGxBgXBVpQNT4ZgUA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: c992BJBF7ce2AQtA19AF1TALoDnXKHy_
X-Proofpoint-GUID: c992BJBF7ce2AQtA19AF1TALoDnXKHy_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX+92ZU0X7rK1W
 cvhaQYDPUhu5e7ub7qrHVRlJPb2cfRP4/pCl0Dnxb5QrNmpKJRYG41KzkdR6gALIahZQvk5GgG4
 IOvPFFj/KCyyb2YFDNaE/5WA/CZM26FTPZ75BDGdqFwowT53VjHA88UdxOL8OrI4shA5VvjyyPU
 5mfYBP5KjvSi3AcakktHk1hSKgqUnwZ93qZwbbFFELG/F7+Z2gKo4hfE1LUU9gq8ZI0FWDIAYBW
 puvfRmth4MJQSEiR6j2KCAokI2dp7HaGbnhz14ZNe3vpkJNpEKX+unp6hHtu3rChp7U1/r8k5+Y
 necMOV340QPF5fzAQnjQiReqO/a8WCDAgN/KcPN1d0LTuycCVBNFvJskBx8qlSXImy/QG7nuRDK
 ziyXol76PpneoIeyA0dSZjZuAERGDVUKISxOrg7jYS/9LvId57qR3KZDy62Hu5RPO7hFDHb9r1i
 aiX0d5QhEHLEw4/uWDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX/gdeDWGnGQBm
 YtMka8DI5eN5Ajw9MQpqrOOd8lAWyqx+FsY/OUjrVXsqrXr+/9++ykBgi7aKcKLm19671E4Q9n3
 ESmy3aFz8yjEhQK1yzIflLEED7+VIUM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170044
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

On 11/18/26 12:00 AM, Akhil P Oommen wrote:
> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
> 
> Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
> the A7xx Gen3 family, along with its Graphics Management Unit (GMU).
> 
> Add the GPU and GMU nodes together with their OPP tables. The GPU sits
> behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
> clocked and powered from GPUCC.

[...]


> +&gpu_0 {
> +	operating-points-v2 = <&gpu_opp_table_0>;
> +
> +	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "gfx-mem";
> +
> +	gpu_opp_table_0: opp-table {
> +		compatible = "operating-points-v2-adreno",
> +			     "operating-points-v2";
> +
> +		opp-468000000 {
> +			opp-hz = /bits/ 64 <468000000>;
> +			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
> +			opp-peak-kBps = <781250>;
> +		};

No speedbins?

Konrad
