Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDE5606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIYcA6N2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GWVTSUWZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB72210E15B;
	Tue, 15 Dec 2026 09:02:58 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7839810E115
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:02:47 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF5Y61w4029741
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:02:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=; b=SIYcA6N2oi1kdiIW
 CaSIsW5w+GooEGrNZ9mDbz9Ey5A1FJbeVt/t+TEVXZsp5q5sIS23QA/evb2/AhX2
 g/c7sKGq+vwF5l5vyIN+D+XOOC7USRqC9uQ9MqbRg+3KstOtJC34cqdOrt8Ib84I
 +vl7F4iaPjnDro+gcwqcUyEY0gC36xcm/Ld1vteuaOZPjgrtcT6eXjMe4z3Fa/Vq
 nGI2CAJor1ne7y2mwbRUm3QjXQ9V39igFrntslp3Lz/jdhHf/mkkrUVE8RjnOefr
 H3Y1iglYmFoA5K5WYcs5zjf/o5qZzH5h8Lj/BFIbUlrfBwzRUNHP8XGeKcghlcez
 Ez065g==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08t3n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:02:46 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-73a1cf1638fso10760137.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797325366; x=1797930166;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=;
 b=GWVTSUWZvybmiqdUhX4No2pjJlWJdQHpjqTEOZkDXkQHqCIMbGATai/XeBTLSIIsvw
 S2Mx/5CQgGd6j49bb6PpNVCWa+ogK6CPiJW+WRIBJ37+nTMEhPzRufHua9M50/p2ZyM+
 J0yEwuR/LOnJ3DmdGtKDze0qQVzSiHZTkcLcjElJcM9BP7Cshz+KT/lOv8mshrFdQtPW
 Of1clIMEajgtbdVPaXGWt+j4I9DkZmlkd7GVaNmeUCI4EW1BRT+ZMlHcIoavswsouXim
 Kw7RPs6E+Ygc91Smp+rinuHjzUQDIHiwlGb60vFbU9vHbvWp1KqZ4YYNK4fPrdcyb+KW
 HFOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797325366; x=1797930166;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=;
 b=Uvalxhi/cVzyIUtXjawbuvgKarTQDB3GB6ja5ruFq1DU+gAx/pky70Mt4Fb2XqjHi9
 Z5gY8WLjec4O7dRmV35bPyAKWDDi5hDSuFVHfWZAAyif9M6vM64VWoOv1yKwihTko06B
 PqevdDOf7SffvaXTU2rldToSeZKAIlKcRgEYZ7uLMUX3SDN15JidEVQkKLn/aKuGVBLt
 KJAe2fsVjqdkwaWJsbcTo3rzARBjgwMrQb0wYjF6t3x5n+zyK/FN6qnzavCrglClUS/u
 2Et8yNoxPmx8bhXczeZ2OmF58BFFVT2drfV/i5JdKHCjBAXF/WqFntqtoKoThUsr85Ed
 RN+A==
X-Forwarded-Encrypted: i=1;
 AL+hErEK9NpGbxAGUrT+askbKh92fOiEwPwwG8BA7SWlS3C8rsWJkBI6f3cFmnXRIkPXMKO79hPojuEw1cc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG9MtSombvXwy3vp5OifmpPCJh1QQM2/daWIez2si7yuFo1Lc6R
 DpPXi1bPq06jHCwHQuoD6LpwkjV6WLabnS2RhXUE/LohVUYQfvPNZiKZfNaQ3pNc5KPclEn2CYK
 0nDdrvH8IULd2ZCV5DvSj3/8zj/gNbbFJUfV6gcDRLidU15Cc7YbLcVE2IBtNSzlIQ4MRlwI=
X-Gm-Gg: AZFdTZd6UNLd88KgwmWnGjT71wJNTyBe/xOsaXvlSTpZoGfi3UY0w0sOUuEDHqC7xGu
 fQK+LIOGLydoUUjhwQPNoTg5xkXkCP/Kvm4SXxr+Pbu5XcSKEyAYrrRtVchNRJANoaCxmsiomLW
 OMLFqqigz8kTcF4HS7QNdmuaHlzWmG4opR3vhrid6DBmkjSLx3h9q1D0p4C7njHYglZiIkl9FI5
 HOYOwfCrowNS5whiqxiLNKjD9xBQnHiejKCZY53L1MKa7mRXkVXb1Co/krNCmJw2bZRBrmTgEM9
 7klOvpo8U3cuCcz+BsHhzJ17/EII1/9D2u5UremXp7TSxXsVtMhWMw/y8kbENe/gcqNhZsSwQ3p
 1pzqfUY/dSbHUBl+07fj0ZBd26rURIS2KHij5xOLAIW0swMrwGPzi/r80e+hhNlq1C850JvA=
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id
 71dfb90a1353d-5f1a17904e1mr456603e0c.4.1797325365951; 
 Tue, 15 Dec 2026 01:02:45 -0800 (PST)
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id
 71dfb90a1353d-5f1a17904e1mr456588e0c.4.1797325365479; 
 Tue, 15 Dec 2026 01:02:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56577f89aasm34644966b.18.2026.12.15.01.02.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:02:44 -0800 (PST)
Message-ID: <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:02:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/msm/a6xx: Create preemption counter record
To: Connor Abbott <cwabbott0@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sharat Masetty <smasetty@codeaurora.org>,
 Antonino Maniscalco <antomani103@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX0iEJaSiW8sH+
 6HFdIr6eQYg+3ls/426aUI+wznASH5js2XmpHvytp4MOCfhZozmHg99vJbnJsK4aqW1eRNNseep
 dV0aSOWjiUO7aX4o4OYG4NaxfiipkEZKhvjaeYeK1DhbuQ28YWnMwqi9cV4TYPK/pM8hUxLqBnP
 OWdSGQRPa4u9qquG+5aHxdXEfxyU5EXSJHe7fxwIby8ukk6eYjrAOcOvzb4JtdfbF20d5+g/LBG
 nRjPuGWIwxs7sXTITF8tAyRFyApVC9rpG/Gdw8MlX0a0dMsp6vVM2b2bh+pJ0XjH7MMOGPXGIYt
 oCj1gEKCEqOT00AMZ3sts+tFOSC/Xln9h1m2eGJJ/oWaRCE5jw4cGUnMqFmwZMm+BtYiLAxrtJf
 y0KlIDqmVFs1el2ZhW/12yHzB+fVWz2Fzu23fckH9Erz+yEAka9Uywa17yS9rGYHI4aj1bKv7Y/
 PLm7OUw1XifjO4yu8+A==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210236 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=nxc2Yfz6bPE9dFclU54A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX/xC5liqGm0GX
 rsZWwjlnE4OGC1qJxbLm+URqCM86W5unQJkXgHwe1OH7fECv66H7/KkcdGmqyDVDi4IkNBM7HcI
 yiSvR4Y9w3z5QbeZMYwAIpQWeWN6Ejc=
X-Proofpoint-ORIG-GUID: LgsRSPgTFNIYqlQR6J24w0dXfth8m66u
X-Proofpoint-GUID: LgsRSPgTFNIYqlQR6J24w0dXfth8m66u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150035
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

On 12/10/26 3:58 PM, Connor Abbott wrote:
> When we initially brought up preemption, we thought we could skip this
> because we disabled save/restore of performance counters. However it
> turns out that the counter record is also used to save/restore
> RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Create
> the extra preemption record and set its address in CP_SET_PSEUDO_REG.
> This fixes save/restore of RBBM_PIPESTAT_* on preemption.
> 
> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> ---

[...]

>  	ptr = msm_gem_kernel_new(gpu->dev,
> -		PREEMPT_RECORD_SIZE(adreno_gpu),
> +		PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE,

can/should this be a separate buffer?

Konrad
