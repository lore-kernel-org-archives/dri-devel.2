Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3E4606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhPMNAyd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HfG/8nSB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70E0B1120A1;
	Tue, 15 Dec 2026 16:01:59 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28D2B112084
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:01:47 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1poI469212
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:01:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=; b=OhPMNAydN+M94RrV
 EZnhRf5huNc4zj0m/ZpWILV0IOXDTrzmcATAgtgmGckD2aKmtX9MQYXXSEvbto1i
 FhDI2dBy5ANtZVarDSundevgPfKg3Vv4SdnblE8Vb+glr6o9xgSgFLc2whMLIeOG
 qWp04bbfzq5athxMinbBnEHr3+fbuarK/qaS0naruGzFuuIDtCmpBuwrVVRN+lq7
 eqxIMLl4deT7eNvqaitYWp/J85wm34sQRxe+uGnYRVoZtpdldYZbiGDmzu3PlgXv
 jeGTVejhTg///nqIVB5Po4mMnd8wP7Yu1ZPqc7SAy+dLD8uX07Rb1CkBSn0HXU7s
 dj0j2g==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt960-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:01:44 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-866122fe706so95132a34.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797350504; x=1797955304;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=;
 b=HfG/8nSBf8Ligk4rMoU/g0qap/ZD11qMUGowwZ6/p2keGDWSGZl92tLwgcDl2KMrLa
 CROy424OK854PkCkErmHXx5pwFaMDPab4ocf9rNBc3fr8/yhGc7+2Nv79qu4+Gc4xo8o
 vK1iAFHm+S1vxDPlyaqbMW62EkmKi/UG3UcWwcs3W88ND2IByCjPsedNja8ODoTklJFV
 Tz+NE8zT+cqdReEqu0MX8EfP3nGXHDSO51dNfpuQp1cMNXvvuovstgipjKAIH+Ev3tQv
 HxaEcOEpwZAWIV0duxE9OgVSEKoVmMZIjeYP+VTTafNiFW3voXb8tBhBcnK3fHzcXzFC
 QnpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350504; x=1797955304;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=;
 b=Ax/LInCZXZYqk5R6wNoNFOqao1euq6xJWfzPVstDi/SkDocg6ldTGh5z3T/KL5ynoT
 VIAHRA0xdMkqfaTMEVHBm+C8L5JNtmWEeRLRDt0oqHHFVP3Hiv/yMJ6+iAk5IUcplfKq
 eRYfn0vWqqjww/cwerHoQglBLzEZ/zaiJm1gaeumnLtVk7dmCQeJEVQ2/N3TYetCy/sn
 RAuzCq72IAJzRG5kVROhFTQwMDkQoFpJExkvnctDMqW0qV1rZCmdKbjSDmPlq0Drabdv
 fnuUUttHwnjSll+GKgK3GZeD/mMbuaEiQ+YoiYjtIQWj4mrRHHJDqSgYdSGnQvI/qflt
 s7iw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/NwBX5XU89gP87VIA45cg4hCZqJWG9laO7FnNxhrV2qwwR8Rfj+g3EBC7hDY8G4k1qmtjmaDTlk4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE+OQ53W3nWDJaWpfKcV2H9t1EudRjPkjfz7SE9lDpV9J6qED1x
 xWtAA94ye//2QNJg7yGWkoizNSWRAzIA8g6EGFCTDCeLc6HFfwSovz0iVi4FjDy04UQNLSMSx7I
 rhZ53KFpaRG29OmNl7t8e3p4X9x8UM6reawRPYvJooUwm8S4UwxynPwh4K8vRGQn6SUXHK70=
X-Gm-Gg: AZFdTZeFA0IFl1sljw4ehrXHzgcHSFyX4QgxvOM+Q87TuGYFswB1oN3/SnbHhWAbSzL
 YD/O9ggduIolSeDC4JMs9fjUoXiC6gAVZXlum+eH+6Q6NDYBCYHaMMpwBMW1HJGT4IRnk5BLYl5
 JJkdEUwLkRj/lQD3GgDV2QXrgR0i69AeTJF754BRjG7jtDI8q6qxV9Gqe42UdZPwsAqEeYqQuNi
 HlFlWZN71fZi3+0UOhsuR0roZxZlatBkI4ZQ7jsZTJNsX65lit0H9VCGg5BzRh9VCRyz+/deeEA
 pqy48sf8+5XkvyZ8B2MLa+HZqNQu6CpiEzWniKj0EHlF2saDOYurZQ6vHocjBKxpdpTWGsM84SH
 UES/agH4B/jalNuWuPVddr5rhIBNmybKFJR96dvQp4b8YBdv/wf8SgQ841jGCwxSZ0zE47Dg=
X-Received: by 2002:a05:6820:4d54:b0:71a:e6d2:1e80 with SMTP id
 006d021491bc7-71dfa11e16emr2495509eaf.2.1797350504135; 
 Tue, 15 Dec 2026 08:01:44 -0800 (PST)
X-Received: by 2002:a05:6820:4d54:b0:71a:e6d2:1e80 with SMTP id
 006d021491bc7-71dfa11e16emr2495437eaf.2.1797350503320; 
 Tue, 15 Dec 2026 08:01:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8064d8d15sm831191a12.34.2026.12.15.08.01.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 08:01:42 -0800 (PST)
Message-ID: <589d8791-4e48-4299-a9ad-0f16d7b5c867@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:01:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/msm/a6xx: Create preemption counter record
To: Connor Abbott <cwabbott0@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sharat Masetty <smasetty@codeaurora.org>,
 Antonino Maniscalco <antomani103@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
 <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
 <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: cB2nLAHxNoMv45izSLeY08aw6EEh9-Mt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfXz9j2M6obVK9V
 jO3ZvD6mIm21RaX5o9uZt8dVcwdWhCJfyGrep4IJVEUa3mdV1dxtm8a++9OcpMm5ZOgJPFx0aXq
 cKhthpxCZW6Qh79lYHKZBgT/SZU8seg=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b216468 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=kiGxK6nOR8XbVlsaaRQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX4pYfjNNjZinb
 QItQlXtv7Ou2oU8q5lfGBmasE7rtOuEQRHDwnV7JqQ8FLGs6yZ+lW1zfYJSlKsv2AkAPOWN8Lu0
 KE1lejiERHU+i3016U0djIvHi0RxMBZ41EzZcCNmj/SnZhYHb2CxJbQ+uqbS60kJ/NhNoREGxAa
 i1YDPk+2E5/yXKV42xXxTbFiODfYGpXOrcTNHaWNHaJbK48NYttJJxSahkzRis09iGZeYGBIftn
 a3GArDiolqkhp6gytmOM2W00X81mW5SOU3oYVl+mLLWvtqr0DqGEihlnKttyt1L6Yy/iECIkVAF
 VxI0oR4tpWMj+W5r/NInmIFaCcRbXdi8wxR5IUoY8o93I1wYjewvCuaGDc0rD5uJtGWG67FVhQN
 LI3dcfNZtFKsv3tRr9Fb+xr5+iZE+OO4lwZZnTWHSZRQ8okiFGCq+AeKc22Mx4dqkiJMl3R1kNL
 QjMA/8IRBut800LEEPA==
X-Proofpoint-ORIG-GUID: cB2nLAHxNoMv45izSLeY08aw6EEh9-Mt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150063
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

On 12/15/26 4:52 PM, Connor Abbott wrote:
> On Tue, Dec 15, 2026 at 4:02 AM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 12/10/26 3:58 PM, Connor Abbott wrote:
>>> When we initially brought up preemption, we thought we could skip this
>>> because we disabled save/restore of performance counters. However it
>>> turns out that the counter record is also used to save/restore
>>> RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Create
>>> the extra preemption record and set its address in CP_SET_PSEUDO_REG.
>>> This fixes save/restore of RBBM_PIPESTAT_* on preemption.
>>>
>>> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
>>> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
>>> ---
>>
>> [...]
>>
>>>       ptr = msm_gem_kernel_new(gpu->dev,
>>> -             PREEMPT_RECORD_SIZE(adreno_gpu),
>>> +             PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE,
>>
>> can/should this be a separate buffer?
>>
>> Konrad
> 
> It could, but I don't see why. We have to create and destroy it at the
> same time, and it needs the same flags, so it would be more code for
> no benefit.

Non-trivial sizes bring about non-trivial bugs.. Hopefully LLMs can
watch our hands there.

I don't _really_ mind either way

Konrad
