Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6260606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ginf9f+C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KEdt5hz1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05A7D10E0C3;
	Fri, 18 Dec 2026 12:09:35 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCC1310E0C3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:09:23 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBg3Rh1084196
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=; b=Ginf9f+C7+VFYqSq
 8fqvpk5YRJF8NRQTzCGsQbkvCi3VlxlT5HA/Koa5FebquiKxvEfICHNsq2B0FR4o
 NUmDG3Ss8c0cHBv+lYflv/YIQ1EVQH+MyJQthnThl2UKACVIB/zc/K2SKWBRGGdj
 0CGEcZmYChftSyUvNwB7T1sZzmbGAkx7Sn6FjYrlxgUqHXw38R+O8NXCrzqvhx7f
 iniHDlof+wcIzexbknag3y47Nqm22vpRzA7dibOTKM9iBPS4n7fZqdbAz85S5KAO
 W9CgLJMPLQaXFQbO7n4Fp74P+aHFm1PRLn4xvs6VvRSMi+d14W8aTh1tYsDLimCA
 snu3Ew==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbm1p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:09:22 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7d2b1f60da7so89776137.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797595762; x=1798200562;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=;
 b=KEdt5hz1Cnvgmc/p0IvHiPsJ2hQrMGuokkjboS8/qG2PhCbb0vvWxfpNDT5lY9k58U
 c4Cr6wE8N1pzyyoVbVR5wSMmat0JmLms8H8VgbJhihD0Jy+i3UKa17GRgS43WthSi/gM
 a8QZNwCjxSoDNVC1N4VBZgKAkyTkMfg3qPkvOO20/1FBDgY1jSE49+Sv1wdZ8zxrTV+E
 b6lkoV7hnJN/V+iEeaenObC3Xqi4YHAqr5Aj+gUankYbzrjiLJSPwUhjawY2aTNS20Y/
 0ohtrEINI6IE10d4NiTb4kBBylXKMjgQDcqHFDLssG3wT5hlwi6buE1NyklWqPDQ8imx
 f3aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797595762; x=1798200562;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=;
 b=pz18PIg28efGqOz9IGyEwMdKjcZG7l0omU8PGZoeFHTHU9DbtnyizsmUqegL8qjZZF
 yc7apuj6Wx1DbZEeEiwUBzAuyHksgcCyvmWMWnWquQty34JME/n9VDOya0whjiUNJ6Me
 reZDIt1HXLckhDjRwKNh1uuqMKraC4aj/UUXzNgXWcx0dwC/aw3dcTfGRok1Scevz/Vk
 pXCvt9H3RaOwo2vSkRVNKtQVPiow0qjCGW7xCOXnJKHaXW0uTnr4CTGhkIDfzpPNpvGA
 9dzXevZTO+98ObW4XIi2Hqdps/Zaxsul2HCFq7XoYPO4DHURgIOiQc7fauDmF9fdeLVa
 GjQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHw5GgeE7vy9ZOA9JiqrrMOzaxUn/fGesmY7ewDSs+62JUNMQdpR18D3PqXuzc2IQUhscUfBH2D8dU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF7aGeUC97oIAj5noDyA4c4FlRZGrILnca5+zeImpDMe+P4/KjK
 Ua7rqn8G/gc4Hq3Ls2MYn9/1RHtEn2T9YIqgYbEHziECF8W9g2z0SPwqx374TwguZgvYBkPFj0w
 hNDYXN8S0cO8xfBHNnZ9d0QH2ks7DQOzla1nJ7J4qeHbi+NtgQz7oX8uQ5qjS4oc5uWaJICU=
X-Gm-Gg: AZFdTZfBtLbb57LP6bwl7xtzhSJrOpGmN4ujj13LiXgkPFpRSEiXUYBfmX4ClmjR/JL
 yF4Av2IzQUMmDb1l8ogg8cKydf16Ddb2+wqvoT6WNDUWlagla9mdTr/bFEJnsNMwAa828CCLW+6
 K8krMgTkjte5vpyVgpeGFDvN4KbwsB5GXzpKf/dUlH4p/ArmvuanysMNt8to66kwH8b+6fEVaqs
 2MTqgqfl5guJXP1i1A3wn6+c9dc+gxw+xjaJMj2FRgNXVmCV3PGprg6IOpxH824zEN3oWk1h0tG
 NmdY2q+6fAkk1ElhIUtEpbpo/iB4zfAmGpJDKqB5IFN+4SVpXwl6Hh9zHuldQkGFvI19MmDaVtG
 dm+lZcP8q0DGN3D+5HzgJ1GfBmoNKCQsmETxdf9tEYXIcMPlQzmRn5qP2CHPqj/Hym4o9LiCGQU
 U7h2s59g==
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id
 ada2fe7eead31-7dd7e229552mr459946137.3.1797595762173; 
 Fri, 18 Dec 2026 04:09:22 -0800 (PST)
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id
 ada2fe7eead31-7dd7e229552mr459924137.3.1797595761620; 
 Fri, 18 Dec 2026 04:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cb1fc01302sm1743773a12.2.2026.12.18.04.09.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 04:09:20 -0800 (PST)
Message-ID: <7c2131b3-7ed3-4acc-a142-084a84a8edaf@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:09:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on Adreno
 620
To: Ishu Brar <patches@brar.si>, Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
 <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
 <010601a284851ca0-db3cfd26-a476-4d3a-a8df-717ff9a36d19-000000@ap-northeast-1.amazonses.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <010601a284851ca0-db3cfd26-a476-4d3a-a8df-717ff9a36d19-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX8HlE6AaWvs7k
 mpIdjJWD52cT+Pbksq4NuXeFDddI67RghVcBWsiRYVeNhaIkJn+rhpYuR7LtFRC4wztbQkQFhC3
 vU2gI6fmf/9+OgcID2Cy5vwx+zJvoQ0K/+wE7Mn9zhcqroutHNySOxTSz5azCfcAUb62Mndtjl/
 orG7jTRQZ4vzrJoEDpu9TEgGID7HbKtqkMTJeZMc/7ldh4dpyIvnzaPTYOfHyBbQkTCJyCBr2Ol
 RZKelW8hUgG8VGJ1KE5ErA9MMk/34Eide87jx4CQKDYoqqSqlEqp+FlE66Kppvv1g63RVpMKhAf
 xfmiCDfIZg/m7md5xLAhaGrSPSxzWUN+VStV5Ow6WFoF9zatSRcoUCBCxXVzbIMylZnpvjUCzY6
 sHcweT6TU/Y6zSS+AKxMfNUghnTI3TH7fCdLMnB9aE39VxsxJiGzDw2L9I41YisDac4dAtI61d6
 goyCiP5Kdzn3fl0Ihhg==
X-Proofpoint-ORIG-GUID: lK6Ws8zcjZcyH_5Bz5PMvPYROVpkveFI
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b252272 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=j2lA4qITCwEF9Sj9PmoA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX4DDlhPwazKfx
 I8MerglOMUeebvEYEZ2xTNgbfXNFr847VN8UiPz+mIXDEVMQPz+z6itTMpG8t5GbbuUUCRSsiW+
 6uVfdnzVjGLkUNR6QfHoONzfs4QC7KY=
X-Proofpoint-GUID: lK6Ws8zcjZcyH_5Bz5PMvPYROVpkveFI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180048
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

On 12/17/26 4:00 PM, Ishu Brar wrote:
> On Thu, 17 Dec 2026 10:28:22 +0100, Konrad Dybcio wrote:
>> On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
>>> From: Ishu Brar <patches@brar.si>
>>>
>>> Unlike the rest of the A650 family, the A620 does not get its PDC set up
>>> by AOP (the downstream devicetree has no pdc_in_aop for it). Without the
>>> sequence, the RSC never acks the second power-up ("Unable to power on
>>> the GPU RSC") and the device hangs.
>>>
>>> Program the sequence from the driver on A620. Like the downstream kgsl
>>> driver, also program the VRM command when cmd-db has a vrm.soc
>>> resource. Add adreno_is_a620() for the selection.
>>>
>>> Signed-off-by: Ishu Brar <patches@brar.si>
>>> ---
>>
>> The Sashiko comment claiming this write end up being inert on the
>> RPMH side is intriguing..
>>
>> For a quick test, if you drop this commit, do you observe any
>> change in behavior?
>>
>> Konrad
> 
> 
> Tested both on next-20261215.
> 
> With this commit dropped, first GPU power-up works, second one fails:
> 
>   adreno_gmu 3d6a000.gmu: [drm:a6xx_gmu_resume] *ERROR* Unable to power on the GPU RSC
> 
> and phone hangs after it, so sequence itself is needed.
> 
> Sashiko comment is only about VRM command, and I think it's right.
> Enable mask stays 7, so 4th command is never sent. kgsl does same, it
> writes cmd3 for vrm.soc but leaves PDC_GPU_TCS1/3_CMD_ENABLE_BANK at 7,
> I copied it as is. v1 of this patch had no VRM command at all and GPU
> worked same.
> 
> I also tried mask 0xf when vrm.soc is there (0x43400 on this phone), 
> I can see any difference, GPU power cycles and system suspend/resume work
> same as with 7.
> 
> Should i drop VRM command, or keep it with mask fixed?

I think we should keep it, with the fix.
Akhil, any concerns?

Konrad
