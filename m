Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77995606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RMAqTH5A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brNuFnEw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0B2111234F;
	Thu,  3 Dec 2026 09:25:37 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E02A10E555
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 09:25:26 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B36kbG91388697
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 09:25:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NpE89BCFasAITBqL2KiV+rct8SXaMoxjSlcqCGKD0cY=; b=RMAqTH5AQRarHRur
 zINVIMvL4Dlf/TeJ6uKHx8WY3N2J9v/hdCQo86xRSMQbsrs09MKDew6yYBtcSt+W
 n4+eJI4tgkwrrl+xrAZli+4Funk44h4Rxgw1q0IfXlt7pVcvNsm+Jh7JkMQ+rVR0
 nLyfj7FQ934Q3AOrotq8DbjvL440ZxGfbIp0SmO9ib13O8DmzCWatVEsUfuinRi7
 64Q0L24Cjil+dRhT0IyTIR81SoWor/3DizQEKSo6t7IIuw/8x81RnenCzdmX8993
 qq7i5Wf9d8trBhq1kWG6UsLlnY2iK7faapNxiv6T/x0Lj+mhv5ahyz5rXCuSj1D7
 lHcXuA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28me3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 09:25:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b41e8c1ac0so7663497a91.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 01:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796289925; x=1796894725;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NpE89BCFasAITBqL2KiV+rct8SXaMoxjSlcqCGKD0cY=;
 b=brNuFnEw7u/UUhz1fBZPnCwf9J6tqMBHQr2s0jDnvh2S6Hc9zWIQuEdbJJ2JSnWf2a
 1W8RDVbIcGrIuvucPwkMvlxb8WJFnLFxUejcPT+IRQI1lzucQl/jcejhaYOjon9tvscp
 lF8hzvl2Ebli7bFaGS7CAEZnSrlc8CgImVHBWQn4hliUXGnQPR0ZDcP88MPda3/y6n5F
 317UQiRq9XEO10stfzOSEQL3Gq1DYRYepLG+645CI4svRtvE+dRiebEBu6IS/QdANJRe
 5m4GK3O7wxkSsTJAwJz+Naphev/NMiyaDXmgcfMvor9SyYFEEBUZbrIUSB98TlUn0qoo
 Etkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796289925; x=1796894725;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NpE89BCFasAITBqL2KiV+rct8SXaMoxjSlcqCGKD0cY=;
 b=DgF3SH6NrVsoFZ1pUbyX6VT2fnX5eI5QC/ZNJJu7LzPtHfXTvIm+9ljUuoivfap/d2
 d5jCZc9xOWHhoTuC8ayASzr3HnEXv2I5bGYNvAaq81kbZ6ZeODf6Qw8qwRiej+hUWlwf
 tha/bxlXvldHHO6+soC1N7NW552msT224pxRx2Ehobqwot+oBf0IzcsvYIcpqpYyWRPL
 E3tLA5uVpWeYwadLp4QGl7kJ9hHKEqgPOaewhuxssd7QYCDfmIcAWjzs3mKgoj9qLb8j
 wjei45YgvVLNthmA9VVB2GZ15YKTqAsjZyGwDMZQ1qtNX3HbmWzf4cfVvirq2Kw5oAqP
 70mA==
X-Forwarded-Encrypted: i=1;
 AL+hErHoyVvzldiVuGheE3VdqNCNvXHKu56qUSZ4I0F/J6sLPSEZOR6M4fOSfQZXB0Ltjbxl/WU50nGQ2Hw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8qSTu2ERSjjNMyOT4bA9VnPWL0GFV3tzqT/WkNCKuk0qFMlto1
 5NSEaTnihxGoGmAivyRK/kCg/h0RZY+Kxsjnqq6wBfsxBStFXvw8q16MTZmN3CUsqacAqmn1U5n
 EmoATRvS+y+rHIxXT88Z6e2GPLiPKqXI2D4eS+7PjR1qSGsAH6u2ix4JEAo80sQV+YAHriek=
X-Gm-Gg: AZFdTZekHIx+q2fOWo2o9E36B4a1lP1bgNJAshjiraYpsLkMpjObZupDaNsIQpQfDA7
 euLY3clDGkfFB6EnXXBhVoMaVrhdJ/owMzygiTWAjskx3YdLjzRkVm06cRTaWGapJCtMszvaH64
 momdjHhcf9zbhioCBRJsQGjEcqztSAYuBKmOK74+bRR8zQFW2Z9mCo/06lpVAJJd/8zwM1e2/Rb
 QOiFMbobIh56ZfNGP9UVLgsGOa8S3/vGL+8AIXbTwDsSNEDTvekSqE+Hgy2DlmF3rru3w7w7hg5
 D+dGVChGaT0rZZbZRVcZTVo6QW/zrSXsWeG6MXICE7lbLRfdAZPXBvyIzc1/ZZkiJDax2Yoc/1n
 izOXnB3qqtwnTWP6Jf5UpodG7wdmSySRGJNjr97YrgY6qS7NIzIZv+lWjCqFXvauUtKBfuplITT
 A=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3b41c9758d8mr46360377a91.49.1796289924616; 
 Thu, 03 Dec 2026 01:25:24 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3b41c9758d8mr46360366a91.49.1796289924158; 
 Thu, 03 Dec 2026 01:25:24 -0800 (PST)
Received: from [10.64.69.173] ([114.94.8.21]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c78769b4sm3453437a91.10.2026.12.03.01.25.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 01:25:23 -0800 (PST)
Message-ID: <89b1c1fb-0d2b-48d8-b6cd-0b736f40829a@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 17:25:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/29] drm/msm/dp: Add MST support for MSM chipsets
To: Joonhoe Kim <26rote@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
 <20261119115405.162-1-26rote@gmail.com>
Content-Language: en-US
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
In-Reply-To: <20261119115405.162-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNyBTYWx0ZWRfX/EF//u/ZhINq
 BYcSJ8q8hyRXeeagXgeDj6XM8XFvzd0w3BBDr0BaOeZiyKCRjIb50zsRFJr964t+YoADnXJ/YW7
 EjbWewPDOeRhr5B9uW/ReDkH3iwvEQhxgCPGE2xPGHpx6D1HOFiscbuCWWz6JOkuFU2UHxl+oAz
 0jM8gxatyewqWAiyVC3plaepfYw/WGNX8f+JkEjam9qtN/xJbcBVOnG20zcek+bSMorZpT6hy7K
 RVdcA4z6YCB7V1iwt8ErxK/6QtuwALcApovegbRNMgamx2tsBHFRf2EdXecEjq0enmNaVUavi4y
 RU7Z8dpfuYH9t6yD5iHEM4/ddeJcuwilERNtEy61fyOvRosdcTCKHer1eQZaT0iwLgETxuhiqoP
 l32fanAStA/m/wnELfLOWkOmV7MtVSnuHAxlPUBO6RvcTt1vx47nIkSiNlXiPmcPFgitCiC8lZW
 Rt8qcqsprNAJ9V3dvDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNyBTYWx0ZWRfX4vDCqkHJVF3w
 eegVLJE+dZcdCPZG+88K+2tn8PM3gAlqw/WCicIa9Db6tEM1tA60untUjfPz/K92v83Zas2QvAp
 KUhwidCuHJ/QjTi36fmn2XAoNsMX8xc=
X-Proofpoint-ORIG-GUID: uJ7sQZCQmiYjQ1JQFkvDzmscgqOFCRn4
X-Proofpoint-GUID: uJ7sQZCQmiYjQ1JQFkvDzmscgqOFCRn4
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b113585 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=tjF9TaR5AAAA:20 a=9gQGNQpYfaYpqJksAOYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030037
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/19/2026 7:54 PM, Joonhoe Kim wrote:
> On Thu, 19 Nov 2026, Yongxing Mou wrote:
>> Add support for Multi-stream transport for MSM chipsets that allow
>> a single instance of DP controller to send multiple streams.
> 
> Hi Yongxing,
> 
> On v7 I reported that s2idle hangs on resume with MST active, and you
> said I could send the fix. I will not have time to follow it up as a
> separate patch, so here it is for you to take into the series if it is
> useful.
> 
> The series never calls drm_dp_mst_topology_mgr_suspend() or
> drm_dp_mst_topology_mgr_resume(). While MST is active the link is kept
> up after the last stream is disabled, so system suspend powers the
> controller down with link_ready still set; on resume the first stream
> enable skips link training, and the payload table write hangs retrying
> AUX over a link that is down.
> 
> The fix suspends the topology manager and takes the link down before the
> controller is suspended, and on resume initializes the PHY again and
> resumes the topology manager (turning MST off with a hotplug event if
> the branch device is gone). The version on top of v7 of this series is
> here:
> 
> https://github.com/joonhoekim/tb323fu-linux/blob/0e73bc96d65386bee31cc003f2e76a2e9623f631/kernel/patches/0202-drm-msm-dp-suspend-and-resume-the-MST-topology-acros.patch
> 
> With it, a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with two displays on
> an MST hub resumed from s2idle 3 times out of 3. On v9,
> msm_dp_display_unprepare() should move into the patch's
> msm_dp_mst_suspend() and run under mst_lock, as
> msm_dp_mst_stream_post_disable() holds that lock when it calls it. If
> post_disable starts taking the link down after the last stream
> (Sashiko's comment on 18/29), only the topology manager suspend/resume
> part is still needed. Feel free to take it under your own name or keep
> my authorship.
> 
> Thanks,
> Joonhoe Kim
Hi Joonhoe,

Thanks a lot for your test and the patch. I can confirm it fixes the 
s2idle resume hang with MST active, and I will include it in v10. And 
will keep you as the author with your Signed-off-by.

Compared with v7, which your patch is based on, v10 changes when
msm_dp_display_unprepare() is called: the post_disable of the last MST
stream on the topology now calls it, so the link is already down by the
time the DP device suspends. The suspend path therefore no longer needs
to call msm_dp_display_unprepare() and only suspends/resumes the
topology manager, handling the PHY around it.

Once v10 is out, any further comments or testing on your side would be
very welcome.

Thanks,
Yongxing
