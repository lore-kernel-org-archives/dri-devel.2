Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1AE606A332
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J31iz1hI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=df7dcxGy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 525D711206B;
	Tue, 15 Dec 2026 15:42:52 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFFB911206B
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:42:40 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFF6D62175516
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=J31iz1hItGzccXpO
 oF27UsPerLzqS6I6S2KgqifM3Yd96IRdeG1VoN35XKt32fEjidzUAfjR4tJRpEsf
 r9/FyYA+CZ5tkC1uoLIEIZQCsuK1fl0MpL51xz0PSDhvSkZOtrLecvtEJpWhGZT/
 J3pfJPRStNgO5mLIUQ6ak6TV/BMoxKGIJTgPWithUzfx+VuROrg006ckaYQhydSJ
 WZ2dITu23kZF4IdDT6IAdXAadMn7Ckr2bKCqnpiFZzX/uiqBiLqD0uMGP3C4NNLC
 l5bI0ilTPoyq3K7bL9jXvc/OsWghCumC9ZRERlt1kL/H7yxfQn9R6aiOGqCNOMsi
 EY999w==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8r5fn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:42:39 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7db02f5350aso16038137.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797349359; x=1797954159;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
 b=df7dcxGygHghmbfiC4U8927GNtMGEoFBj8gjYRPavSGg+d+HnsmY+fHnMPD7vAliiQ
 tobagKHWMccdVy2JVe3venqmKDPKpBGGfbmXI/gPS69KJBsL40zLlyOF8FaU+HeiunAT
 3dVNY4Jbg8SMeJv0bZEfRFDX7SvEYWNT17JZ9IcxAQWUwQwMRGUnRcm5uVhpT4YxSPjY
 asaXli3ghpvPXJ05FKYhN2YPTwMyqSPowbhIJQELTzN9YXnRQOct29WJ9B6+DAlu0/lP
 CzAgaCMGtqoo7+v/OsEWR9yjIKgJAjnQj15hUUnnnmIOaN5GoiCT8ExsjanQ33UU3833
 MdfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349359; x=1797954159;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
 b=vXtqnW1brqSKO52TSTUwBknVqGGXGF0sIzwT8CuF2t3wV8uoOUz2kKOkmzZrKLshx/
 cN6ZZp76TchOCxIrNnFRSfrETV3CmfNRjcSlM+lYYQPLqK0GUb3bEh4zCJqyEjBbe2jb
 IuOEawPDlvletSpwlbmLnpPaLFMS9MRY6SusFnWZ72goTvXfTl639cCCKyd5QCtWren1
 OCJBAYs9lVYDsbNO7Dnbv28utFhW3+BNuB53s8jKn8BGOZNlQ8ovJMafqS4/OnLpiOym
 /0DmPZ0OxeVUoTDuT6cxhuSk0q72UNPXCheIM0KAFPkKaR/QMcaLDxs9XPYtmCqDPS8E
 8gEA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZnfkUAAeKAnZqLQjmdhKBBfdXHKIVEIUWthW0UtJ39pkxQzQALEeoKuAZkFYSH6sIME6RYSwBCs8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE8E2ed5AVW1AeAySIVHlo+3NnfPWw4+6/cQYPFaZX3xk91HAoi
 4szwtAegcWtI5mNfpvjG2+bIVZ6jpbhfipXGDeuweBSx56ZcuOqtGFMOsPjhO/94C2KtsPsUNnA
 bdccPcS+vi/H4BamyF/FV1VFgXq7uOi7eTgyZioRiVDtMU1nfGCKOqnGLfETfDxC8Cefkhz3otm
 O9l2I=
X-Gm-Gg: AZFdTZctAyhjn9Ln8EyIWz+5dHTbNKf3RQya7QTcgvI/Kk+K4TT9VC8mKVNZSdXr0vk
 Q1dcwzEITScW59jG7Ii4g5VOP9TxFLqJk2u5uiq+bMiGNDAG2V2JlPR88mOVJIvim2waYRndBE+
 h9Zcowbyo6KTsl2WQ6stFV7kAWurPRpdWj2mnsStH+CNYsVLY/jThuiA64/0cUIMBYlqgkBEApv
 Azz52jKDFrT8tUH7abWsZuY29lAt5kj39Jafi6a12vFWzJoHKrBfLVZl2hf9JqZiIOkM2xy0ZJm
 SMgsmK18akjIAPuXWIVErPEd4OXHbmjqJaxfwxogwPPVr8Jvpw81kEYspIGwIoUKJN5Mnm1cUKw
 aKAEIhpSvhsmDn93B3no+1zLk77BOa3RoDYEqYRImnZpzDiwg8kosRDX6Oha0r5itXXfxAx4=
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id
 ada2fe7eead31-7dbbf31d6famr1102419137.3.1797349359049; 
 Tue, 15 Dec 2026 07:42:39 -0800 (PST)
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id
 ada2fe7eead31-7dbbf31d6famr1102364137.3.1797349358136; 
 Tue, 15 Dec 2026 07:42:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805650e85sm794696a12.6.2026.12.15.07.42.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:42:37 -0800 (PST)
Message-ID: <33c75507-a34c-445e-ac41-5159305151cb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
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
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b215fef cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: 4h4UZGJAmPOP85QliR3no25pPWx9r-pm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX+dDnvcgQhLCD
 C5pdqPfVuP3B+LtUcaYccA0MqIEg1+i96qOSPUgO24mPNceb8rI1J6kJH6X08EsHrTv+7ibBmsH
 64E05AWyRERlHzdRMUFrUx0EuntNbNQ=
X-Proofpoint-ORIG-GUID: 4h4UZGJAmPOP85QliR3no25pPWx9r-pm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX5ND9YgWR2lLl
 KQzgbzEFTOO4H7Am4+rTXNINDKdwYS3iy+zVAw0oFbfTe9rYrmj/K964xSBISzZqMqc5VEOBm1T
 XoUZmHd7wuyB02cNW7ZKA/2RmqFoWUYsNM3Kkc/8dZomFydZ3AfmalDB+y5bTt3f/t6FnkB073a
 oYCXgmXwY6SBse75K5uQSw8dGE9PPSIyUNXSPqKUu1Q1ZlNLitn7tLsa/wDk5JANO1x3vXrm6Xj
 mbivV/hNK4smbjONx1ybFacx+BoL492h1dMrI5kJ38fgN2axUUYwvacI+2rP6MwVDFugJCZU3ZB
 w+PHTJFg6wobQo+UUkgsncgfHpjfYgOLN16xN1YDppW5fPdkfNd5mZzC85iuw2e5KJBV8pCapwf
 wxmr9DQK9b0ns0EosRlr0rse0C6oD4WmYi3xL3K76hO3fC4ZvEHPb2Wt2swfbDYac3RY+eLPqnr
 Pg3ZBAdHVbHFfNo7AcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062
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
