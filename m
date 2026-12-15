Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC59606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYuZIYXm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hByfkd5A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 128AE112060;
	Tue, 15 Dec 2026 15:26:21 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AAFD112046
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:26:09 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1tXE3493827
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=lYuZIYXm9bGTCUL2
 lCTMbMFgPFDfv+rBxtvp5lOsSC8arSgFru2iqa98ZO275Nd+zy093A1aXttenzm0
 EuzhTSBOIMZh0hqrBJIU5ALAirHC2JSXqsQOOWyLCHKStZT6sgHcrZd+962+lgPE
 rgCQVOCpgxgU4zoScQqTh/T2rUnaYrO6ktgL5+3is009Ws1itQUkQZtpEoQCOgrs
 kbj1kFqYr2ZPesVi9Ml3MK8Wq/QHIWZ/vAXK/w8A9uvp094PUW141MG2363u7jcw
 nVI0kJETjDJ2FgPvWWH31yhUIk5yTGrbMaGyn/dwY3wXMcbGBO298A/cL6Vzla2/
 v1KOLQ==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com
 [209.85.210.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab50t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:26:08 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id
 46e09a7af769-8643fa203e8so36042a34.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797348368; x=1797953168;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
 b=hByfkd5A8JatUxY55J/fu5C91NqN+KCFB4M77Zr4WaJR/T94bfTXjLBvjVrdb1pIpo
 /YUvuH9Y0Uufrr7vJN8YA0IvGTy+fdDjIswGBSEttOSKfNVhn6fKt3kDT2GDr4vU3s7k
 RSru6Om37+LEBwX5XuU7AzWMvulkEqclsACyEkxOjzBwqFhWKQBCFNjkBrMYQG72EnDN
 VJZJvwVef84tjhioYi3GksFU4NyCrR8GmAzYMntslIqopK/7HwnjNuYkCP/vOZ96wZDC
 tjpIVAqhRHso3FOYyVg6NKkGkoHyU+07gzCwCwEiy02QrEQ6ovpb4NkPN4o3ix02K6tq
 E8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348368; x=1797953168;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
 b=RQOJ7XI7cyd4Ub+xRtfWTWdorQGtay0b/XGJEO5zm3t02MNx14YfT91KDgAkySSUQQ
 fKcsS//bv7gImrfOeTgg0TIrso68ggssSy0z69lXuDAgq0nt0s4ib/7R/ic4TrJ3SHT+
 qGthl+HLl1jp8azvGlU4S/Sp2p8FuV6MUsby73xVw0z9vcOu3OAviqJjcTQKTOT0jVv3
 J05MvfE4yda+SLFKNCHloAPfZwhAXOPQYjF1rfqYm6VOBk8TUCB66X65lZm8JN/jFFf0
 dwISl1zvxNSCMu3HDxEC13yLt7Qq0jlzqEEwJgGb9/P/zPMa2SVnYVNA9twzKV++qLwY
 67jw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/7EY6clqx9Omtg6YHgXVc+uUtEQ9NVeaf+DE6ZF1mMFg+wBnolXZEMRHyKBSLnWIX/rpsMuQtTTU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEpMPW+RV5X+134WAPzWkQmaiPJBQ4i5NM3JPlkcryJeSt4WPwK
 IN6f0vXr03n21ebIC4wtzg+j64q7obtVHXtEH+1HQ0wkbDhjh4l+kPsUDUSGHWjZQY+YTsGB1DR
 Std8M5K+5ouKK3ja9/pZJCYtGvP8WinOPhvkMjDHgvADHk5Ubq+xMfRz5zvuMegUo4D9Q5IMKZJ
 SimAE=
X-Gm-Gg: AZFdTZcLY+T1kMLv/uGMe+Axb+kqlMFqpjb2pxOQBlnm1Dtrh/812pdiEF79t0n1HVA
 4gE0ZBSwmgj4+BFwy8IzsaNXExrh2OZWNn7hvUx3fLCLMKnHSkEuPM3TCpZY56yQsFnjF4s23eM
 MoS8ECjmuAJD9RP7HwT+QprP7mfEYmxAQwGXAxJ7oz2+dRSx+SHtxmCA0Ivbz0kHVtvASQcY3UO
 PdTStL/3c4YtGGLEcMN5T6UWK+rwTE2v0YTk+5iTSws/Ir1yjZMBNG9Q8XbcTpkVdnzMwTATscc
 mbMeomsZwMfqkKsje3ab826/C3Z5CYSdM8AT3pYDe1ngcJWnNlmPa0rgMo2vy0lO6LKDLorB4KX
 xBtyE4I/QrBE3oxft4UrFlVUXMbkhOYX5Ssx1J4Fd9OCtZbN71Ih4qiDQ
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id
 46e09a7af769-8657412ce6fmr3681159a34.2.1797348368116; 
 Tue, 15 Dec 2026 07:26:08 -0800 (PST)
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id
 46e09a7af769-8657412ce6fmr3681086a34.2.1797348367550; 
 Tue, 15 Dec 2026 07:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578d477fsm72529466b.72.2026.12.15.07.26.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:26:06 -0800 (PST)
Message-ID: <6a648dee-560b-4a37-b45b-8fdb6351f562@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:26:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/17] arm64: dts: qcom: hawi: Add GPU cooling
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
 Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX0j0oDRy8WmiN
 9NXiIywaJ1BkOl0pydEYz+H7PmXujRTePG3VvMOjk1wMd29t9ch41pyyU9jIXQZPgdGr7O4EEOV
 LmnZgORF2NmghgqaEpT1/0UQ1bz+k/Y=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215c10 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: CTpQZf-eA7HXAmHjWw2a9mfpjfbUIy4O
X-Proofpoint-GUID: CTpQZf-eA7HXAmHjWw2a9mfpjfbUIy4O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX1g1juczt8JgT
 DB6g+IjqLD18xSvUUtlzwQn6LC11wFNMRRpacyXjGWinjailW1pn67cANkSzKLxvbs1660a+bJB
 YbJirNfBPLMLcCukrILU/lKfkQZTQfK8MGoFqKSmPa71Z7TNyWODtN1T4vSTl0Edt+llv+ETlBv
 fsGbGTg++IkAqWgV2zmfKN+s4esGw5DWU3duiT57K98gZq3ky8VG+Y1AvFlFzyj7mLvuf1XhImD
 Ehvug5yCk3T57Sv0jAvqZp4zaow0iwI4Vr45xG0ZHWGjyISZ75F3nObVJ0qHRjkgFaoh1nHCoeC
 qYdTAs7Npp/T95/0jaFgn8NWFmILbFr5asSbiqlVS2kRti7pJ6pHNNn8E6tm2N9IRcZmL0UtRqm
 P/WR1zK69KsJCp9DO+r6eNxSgyMcckUeBqzfzsgeGdD16nfbKnj2dwm1lIkydtvh7vvzPHoC4os
 L409xprEQN9M8g94QSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061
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

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
