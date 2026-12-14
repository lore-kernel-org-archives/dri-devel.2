Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2601606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0J8wn3L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HBIWo1hk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AB0C10F731;
	Mon, 14 Dec 2026 15:16:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1247710F71A
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:16:38 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDjuCg962910
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=; b=H0J8wn3LMu+sMUJw
 VYi5z4/NFb9RZPCXOpG7AXB+HZRm8juasGD71o7R2qTa3NBSWD3qw9F+1JyGzLc3
 o85mXlTTlXwfYh3row0+HOCgJsybSEHzZCfvl7o9s7deetT8WKLxmUfkCII/yPFw
 zg76WugUQGydz95kj6Y1TKMSGI8KYpF86m0t+EexTc+1OWxSdMiDoy9lE2pszeRE
 pKv5NLWmnA+OhAIbW49QNC1GCaaJZiU5Scopb+GLR6frCQsVskDnExKB1g/bJXbE
 D+QthhF99uvV8VtwkxfZ6jCtMWxlJNxc9hhRV3Mh7s2CO5dehx9m6bj8sTY5zuSJ
 veS4WQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsju60-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:16:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94b17eb5792so14731785a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797261396; x=1797866196;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=;
 b=HBIWo1hkDBJZY9EB2nTNfyWjXj9kILwq7GLuTah7XnOBFUYfaV+xx9vnmdPqoWNH9n
 Y7vA1Pm/A1LK0atoJyR1IPTN7sxc9LSHr9sS1qyYux2bIdafQJqsREN6mZsYk8Dggudc
 r/owl/HUbgQliVWV+5XO47IMFsaoi9ZS4uDRyvP9ePGJ4SDWp14eDalTqQS3HBP7MIar
 fIWU+3pU22MTCQX5TNk6F7PwJ56pICfEPXk32JJIqF4kBfxfbHVtJ0EmUzMSfOWW6aV4
 RpTWtg6O9BTV79m74GxhJ6b8g46iATmMyChsddwJ7nVrcDkF9Pwa1UzQiVGesMBcI5PZ
 Zh5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261396; x=1797866196;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=;
 b=K+IhclWonyCG3GoElwBg7tgm8/JfjZgAlhgMLKF31ZgShLmhPRxIxDW0/HquGWeDiL
 KIzDaG+qsG6N1F505Dsho6gZjPvwVe+Daxccw2BYXDOLOFP7bHX2XID77kGSJbu9iIPa
 8Sh2XC4zCSwefIOQeBDI/9kHGnaw/RQJbgvvPHmzjwFn/v/ATmno9APfouJLV2TzfyWJ
 8rLXA4CHyw/Ud9TB+/+K3+IdGlA4WmdkVNnYkb2drGZ4J7ZTOdDJQGwu0uV7h0UuedkI
 8EQ3IyQP7rYEueMiMryz6au+zQ3ptYPk5VOstbYtbalOaDPRQIiZwiQBBlNbMKK+t2Ex
 he5A==
X-Forwarded-Encrypted: i=1;
 AL+hErFZdpZsGj7Yypit6BHCHviwgrD0UE+a9Ywu/PBs+iEM6D/2pCyMo8V0uUBqvZKX5ba5g82rH+5qShk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8SbbwHsF7cjTC3FJGLcc0/N/aTCZaYEpFce3f5F1C6wc86hNDu
 GmU5W033HJLsAQFI4qC9WycCWImHoUQwuAUomvnYDzH9+T+LxNt6xmV0d+4wpmasQdUIkQm1jRh
 kgW5vraQtW6hziXS7jZR7+3cLy8s1c1S955kkuHn9D8tcf5P8c47eqTCF2JEfxawJw6+sRjs=
X-Gm-Gg: AZFdTZdI713WwdqkZhw3JpppeZLd6Q07d1j45tGTS3HBcdRnDgD5EWLd9cLTQDzURxq
 tVw3pKBbVwqTTOrQlAUy8igdNINTzBL6jSTllQ95HZTZvCjW86d651O8UWcJTBmgAEqw34Ypw98
 YLzuZyo4AKGP1KvY9KzetarS+MzsxEURndcfPW51LsTu7HoKyLYpmzyfq/9mHKnluainiUBApoW
 7B8evmOJVSH0TVnNPzZQ0BLahd9YIuaZA4dDV6IRjhbeVF6sFVR1BO9WSTYRkxxT0TA4kvWMoXS
 /JaSUn+uARdWHugMdhnfhyLAl6X5A9P+7eItBGksfrIIBRAJeO20D9sKjq3GvvuSBrS9RzUEDUf
 7Lv/VzSD6iqDNhd44g3WX4x9zW0Da9paDKI/DzndwUho+IY46+9HeC1I1/ahzHhYnW3Ea110=
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id
 af79cd13be357-94aef31e3b8mr2492020785a.3.1797261396307; 
 Mon, 14 Dec 2026 07:16:36 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id
 af79cd13be357-94aef31e3b8mr2492014085a.3.1797261395725; 
 Mon, 14 Dec 2026 07:16:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40acba17dsm2188493a12.3.2026.12.14.07.16.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 07:16:34 -0800 (PST)
Message-ID: <d1c91a14-8894-4059-acd5-388387b934a8@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:16:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] arm64: dts: qcom: mahua: Fix GPU OPP table
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jie Zhang <jie.zhang@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX2tk2NCbigPSf
 EslONoFbcMLivInkwI6BlqbNYtapWdmx+Y/HARpX1+x7weybImo7tHNMRx2aP5tja9o1uwfub4v
 hfyjaw6dov8AAAQxpLk88nt+ci9+sso=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX6bxCsxP1QmDW
 M9OICDY+5aA3owed+N9MdJBhD04ROXzZqZfiUHauYwLyB65k6gcFkLo7dZmTAlPaiWDAOk74TFl
 Pw3zvGS/V/XY/cKM7qtgxgNff8eYVGIHY7j9hwRRihQVR93sLVarVk3qduicidDPCVoToRDRfdd
 wAEIUWw4QXpFGKCK8ma+Bxs4e91QQfAVNqLpv3/q2HOgQ+xEjQR3YqYe8FDh8TDsQLPP6LYUC1z
 cS/St21THZPuPIe3ECPXxfuZ0THVjEfjYCuN1RcQqtiGxyHhiGN+S47PU841US5ozp9cl24iMXj
 WWHbE56hFdHs9wi8kUWmHDqGkvU3EUk14luIvg+GGrYuFSjvVjJgQrj02cQl+CAfFc3Z98/KSBp
 7SdtY9QIQHb/pApC2wag0tZs74VDQ6bkRnzNLaV5MWxBiPSR74RkYEdcn7lfU9FJDd/Lk3UT87z
 Sc4yPW+3CcP9j6v7BLQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200855 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=RZV5228b_HvHySDvC2kA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: Wx-p-IIF0YjOkeEEoNM9zMmgYWGYFsVa
X-Proofpoint-GUID: Wx-p-IIF0YjOkeEEoNM9zMmgYWGYFsVa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060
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

On 12/14/26 3:37 PM, Akhil P Oommen wrote:
> Mahua inherits the Glymur GPU OPP table, but its bandwidth and ACD
> settings differ. Replace the inherited table with a Mahua GPU OPP
> table to fix both.
> 
> Fixes: dbd5d59091f2 ("arm64: dts: qcom: mahua: Support GPU and GMU")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
